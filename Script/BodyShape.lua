-- =============================================================================
-- BodyShape.lua  -  RLRM Horse Breeds Pack
-- Each breed's build (a Shire broad and heavy-boned, a Thoroughbred narrow and fine), each horse's own
-- variation of it, and a stallion's neck.
--
-- Every model of the pack (grown and young, every size) carries its build as fields in spare vertex channels
-- (blender/horse_fields.py), and its materials use the pack's shaders: shaders/horseBuildShader.xml (the base
-- game's horse shader with the build added) and shaders/horseTackShader.xml (the saddle and the reins). The
-- shader moves each vertex by its fields before the engine skins it, so a horse moves with the base game's
-- animation, in its own build. This script sets two shader parameters on every shape of a horse:
--   hbBuild   (w, d, b, q) - 1        HorseBreedsData.body: five factors per breed - w width, d depth (the
--   hbBuild2  (n - 1, stallion, 0, 0) barrel, about the back line), b bone (the lower legs), q quarters, n neck -
--             each moved per horse by up to body.vary either way (a hash of its RLRM identity, farmId + uniqueId,
--             as for its hair); a young horse shows part of it (body.age: half at birth, all from two years)
--   stallion  HorseBreedsData.male, 0..1: the breed's crest x the age's (half at 2 years, all from 6) x 0.2 for
--             a gelding (RLRM's animal.isCastrated): a deeper neck with its top raised, rounder jowls
-- All 0 (the shaders' default) is the base game's horse. The mane, the feathers, the saddle and the bridle carry
-- fields of their own, so they stay on the body. The horse's white markings and coat pattern (Script/Markings.lua)
-- are part of its look and go the same way.
--
-- (0.6.0 scaled extra joints instead; the engine ignores a joint's scale when it skins, so the joints only slid
-- the skin. 0.6.1 switched them off; 0.7.0 removed them.)
--
-- No state of its own: everything comes from the horse's RLRM data (breed, age, identity, gender, gelded), so
-- every player sees the same. Applied when RLRM builds a horse's visual (wraps VisualAnimal.load), to every
-- horse once a day (a young horse fills out, a colt grows a crest, and a horse may have been gelded - RLRM
-- sets the flag in several places), at once after gelding from the animal screen, and to the ridden horse
-- (Script/RideableCoat.lua: setCluster on the server, six bytes in the stream for clients, whose cluster has
-- no RLRM identity, then that identity for its markings).
--
-- For other mods:
--   HorseBreedsBody.getBuild(subTypeName, age, farmId, uniqueId)              {w=, d=, b=, q=, n=} or nil
--   HorseBreedsBody.getStallionAmount(subTypeName, gender, age, isCastrated)  0..1
--   HorseBreedsBody.show(node, look)                                          set a look on every shape under node
--   HorseBreedsBody.applyVisual(visualAnimal)                                 re-apply to an RLRM VisualAnimal
-- =============================================================================

HorseBreedsBody = {
    hooksInstalled = false,
    BUILD_PARAMETER = "hbBuild",    -- (w, d, b, q) - 1
    NECK_PARAMETER = "hbBuild2",    -- (n - 1, stallion amount, 0, 0)
}

local TAG = "[HorseBreedsRLRM] BodyShape:"
local body = HorseBreedsData.body
local male = HorseBreedsData.male

-- one byte per build factor in multiplayer: 0.7025 .. 1.3375 in steps of 0.0025 (0 = no build)
local BYTE_FROM, BYTE_STEP = 0.7, 0.0025


local function getBreed(subTypeName)
    return subTypeName ~= nil and HorseBreedsData.breedOf[subTypeName] or nil
end


--- A horse's build: its breed's factors, its own variation and its age's share; nil if not a pack breed.
function HorseBreedsBody.getBuild(subTypeName, age, farmId, uniqueId)
    local breedKey = getBreed(subTypeName)
    local breed = breedKey ~= nil and body.breeds[breedKey] or nil
    if breed == nil then return nil end

    local from, to = body.age[1], body.age[2]   -- {months, share}
    local months = age or to[1]
    local share
    if months <= from[1] then
        share = from[2]
    elseif months >= to[1] then
        share = to[2]
    else
        share = from[2] + (to[2] - from[2]) * (months - from[1]) / (to[1] - from[1])
    end

    local id = tostring(farmId or "") .. "/" .. tostring(uniqueId or "") .. "/build/"
    local build = {}
    for _, p in ipairs(body.params) do
        local r = (HorseBreedsHair.hash(id .. p) % 2001) / 1000 - 1   -- -1 .. 1
        build[p] = 1 + share * (breed[p] + r * body.vary[p] - 1)
    end
    return build
end


--- How much of a stallion's neck a horse shows, 0..1.
function HorseBreedsBody.getStallionAmount(subTypeName, gender, age, isCastrated)
    if gender ~= "male" or age == nil then return 0 end
    local breedKey = getBreed(subTypeName)
    local crest = breedKey ~= nil and male.crest[breedKey] or nil
    if crest == nil then return 0 end

    local from, to = male.age[1], male.age[2]   -- {months, amount}
    local byAge
    if age < from[1] then
        byAge = 0
    elseif age >= to[1] then
        byAge = to[2]
    else
        byAge = from[2] + (to[2] - from[2]) * (age - from[1]) / (to[1] - from[1])
    end

    local amount = crest * byAge
    if isCastrated then amount = amount * male.gelding end
    return math.clamp(amount, 0, 1)
end


local function subTypeName(animal)
    if animal.subType ~= nil then return animal.subType end
    local index = animal.subTypeIndex
    if index == nil and animal.getSubTypeIndex ~= nil then index = animal:getSubTypeIndex() end
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    local subType = index ~= nil and animalSystem ~= nil and animalSystem.subTypes ~= nil and animalSystem.subTypes[index] or nil
    return subType ~= nil and subType.name or nil
end


--- An RLRM animal's look (a husbandry animal, or the cluster of a ridden horse on the server):
--- { build = {w=, ...} or nil, stallion = 0..1, marks = Script/Markings.lua's or nil }.
function HorseBreedsBody.getAnimalLook(animal)
    if animal == nil then return { stallion = 0 } end
    local age = animal.age
    if age == nil and animal.getAge ~= nil then age = animal:getAge() end
    local name = subTypeName(animal)
    return {
        build = HorseBreedsBody.getBuild(name, age, animal.farmId, animal.uniqueId),
        stallion = HorseBreedsBody.getStallionAmount(name, animal.gender, age, animal.isCastrated == true),
        marks = HorseBreedsMarks.getAnimalMarks(animal),
    }
end


local function lookKey(look)
    local parts = { string.format("%.4f", look.stallion or 0) }
    if look.build ~= nil then
        for _, p in ipairs(body.params) do parts[#parts + 1] = string.format("%.4f", look.build[p]) end
    end
    parts[#parts + 1] = HorseBreedsMarks.key(look.marks)
    return table.concat(parts, " ")
end


--- The shader values for `look`: w, d, b, q, n (each factor - 1; 0 without a build) and the stallion amount.
function HorseBreedsBody.getShaderValues(look)
    local s = look ~= nil and look.stallion or 0
    local f = look ~= nil and look.build or nil
    if f == nil then return 0, 0, 0, 0, 0, s end
    return f.w - 1, f.d - 1, f.b - 1, f.q - 1, f.n - 1, s
end


-- every shape under `node` on the pack's shaders (the base game's horses have none: nothing happens)
local function setShapes(node, w, d, b, q, n, s)
    if getHasClassId(node, ClassIds.SHAPE) and getHasShaderParameter(node, HorseBreedsBody.BUILD_PARAMETER) then
        setShaderParameter(node, HorseBreedsBody.BUILD_PARAMETER, w, d, b, q, false)
        setShaderParameter(node, HorseBreedsBody.NECK_PARAMETER, n, s, 0, 0, false)
    end
    for i = 0, getNumOfChildren(node) - 1 do
        setShapes(getChildAt(node, i), w, d, b, q, n, s)
    end
end


--- Show `look` on every shape under `node` (per shape, not shared with other horses): its build, a stallion's
--- neck and its markings.
function HorseBreedsBody.show(node, look)
    if node == nil or node == 0 or not entityExists(node) then return end
    setShapes(node, HorseBreedsBody.getShaderValues(look))
    HorseBreedsMarks.show(node, look ~= nil and look.marks or nil)
end


--- Apply the animal's look to its RLRM VisualAnimal.
function HorseBreedsBody.applyVisual(visualAnimal)
    if visualAnimal == nil or visualAnimal.nodes == nil or visualAnimal.animal == nil then return end

    local root = visualAnimal.nodes.root
    if root == nil or root == 0 or not entityExists(root) then return end

    local look = HorseBreedsBody.getAnimalLook(visualAnimal.animal)
    local key = lookKey(look)
    if visualAnimal.hbBodyKey == key and visualAnimal.hbBodyRoot == root then return end   -- the daily sweep: nothing changed
    visualAnimal.hbBodyKey, visualAnimal.hbBodyRoot = key, root
    HorseBreedsBody.show(root, look)
end


--- The ridden horse: show `look`, or, when nil, its cluster's own (server only), on its meshes (the shapes are
--- under the rideable's mesh node, geo, as for the base game's coat).
function HorseBreedsBody.applyRideable(rideable, look)
    local spec = rideable.spec_rideable
    if spec == nil then return end
    local root = spec.meshNode or rideable.rootNode
    if root == nil or root == 0 then return end

    if look == nil then
        if not rideable.isServer then return end
        look = HorseBreedsBody.getAnimalLook(spec.cluster)
    end

    spec.hbBodyLook = look
    HorseBreedsBody.show(root, look)
end


--- Server -> client: the ridden horse's look - a stallion's neck in 1/255 steps, then one byte per build
--- factor (all 0: no build), then its identity for its markings (Script/Markings.lua).
function HorseBreedsBody.writeRideableStream(rideable, streamId)
    local spec = rideable.spec_rideable
    local look = spec ~= nil and spec.hbBodyLook or nil
    if look == nil and spec ~= nil and rideable.isServer then
        look = HorseBreedsBody.getAnimalLook(spec.cluster)
    end
    look = look or { stallion = 0 }

    streamWriteUInt8(streamId, math.clamp(math.floor((look.stallion or 0) * 255 + 0.5), 0, 255))
    for _, p in ipairs(body.params) do
        local byte = 0
        if look.build ~= nil then
            byte = math.clamp(math.floor((look.build[p] - BYTE_FROM) / BYTE_STEP + 0.5), 1, 255)
        end
        streamWriteUInt8(streamId, byte)
    end
    HorseBreedsMarks.writeIdentity(spec ~= nil and spec.cluster or nil, streamId)
end


function HorseBreedsBody.readRideableStream(rideable, streamId)
    local look = { stallion = streamReadUInt8(streamId) / 255 }
    local build, complete = {}, true
    for _, p in ipairs(body.params) do   -- every byte is read, build or not
        local byte = streamReadUInt8(streamId)
        if byte == 0 then complete = false end
        build[p] = BYTE_FROM + byte * BYTE_STEP
    end
    if complete then look.build = build end
    local spec = rideable.spec_rideable
    look.marks = HorseBreedsMarks.readIdentity(spec ~= nil and spec.cluster or nil, streamId)
    if look.stallion > 0 or look.build ~= nil or look.marks ~= nil then HorseBreedsBody.applyRideable(rideable, look) end
end


local warned = false
local function apply(visualAnimal)
    local ok, err = pcall(HorseBreedsBody.applyVisual, visualAnimal)
    if not ok and not warned then
        warned = true
        print(string.format("%s %s", TAG, tostring(err)))
    end
end


-- every visual of every horse husbandry with a cluster system
local function applyAll()
    local husbandrySystem = g_currentMission ~= nil and g_currentMission.husbandrySystem or nil
    if husbandrySystem == nil then return end

    for _, placeable in ipairs(husbandrySystem.placeables) do
        local clusterSystem = placeable.getClusterSystem ~= nil and placeable:getClusterSystem() or nil
        local isHorses = placeable.getAnimalTypeIndex ~= nil and placeable:getAnimalTypeIndex() == AnimalType.HORSE

        if clusterSystem ~= nil and isHorses and clusterSystem.animals ~= nil then
            for _, animal in ipairs(clusterSystem.animals) do
                if animal.visualAnimal ~= nil then apply(animal.visualAnimal) end
            end
        end
    end
end


function HorseBreedsBody:onDayChanged()
    applyAll()
end


-- ---------------------------------------------------------------------------
-- Hooks
-- ---------------------------------------------------------------------------

function HorseBreedsBody:installHooks()
    if self.hooksInstalled then return true end

    local rlrm = FS25_RealisticLivestockRM
    if rlrm == nil or rlrm.VisualAnimal == nil or rlrm.VisualAnimal.load == nil then return false end

    local loadVisual = rlrm.VisualAnimal.load
    rlrm.VisualAnimal.load = function(visualAnimal, ...)
        local result = loadVisual(visualAnimal, ...)
        apply(visualAnimal)
        return result
    end

    -- gelding from the animal screen: show it at once (the herdsman's is picked up the next day)
    local service = rlrm.RLAnimalInfoService
    if service ~= nil and service.castrateAnimal ~= nil then
        local castrate = service.castrateAnimal
        service.castrateAnimal = function(animal, ...)
            local result = castrate(animal, ...)
            if animal ~= nil and animal.visualAnimal ~= nil then apply(animal.visualAnimal) end
            return result
        end
    end
    -- and on clients, when the server's gelding arrives
    local event = rlrm.AnimalCastrateEvent
    if event ~= nil and event.run ~= nil then
        local run = event.run
        event.run = function(...)
            local result = run(...)
            applyAll()
            return result
        end
    end

    self.hooksInstalled = true
    print(TAG .. " installed")
    return true
end


function HorseBreedsBody:loadMap(_)
    g_messageCenter:subscribe(MessageType.DAY_CHANGED, self.onDayChanged, self)

    if self.hooksInstalled then return end

    if self:installHooks() then
        print(TAG .. " hooks installed late (loadMap)")
        applyAll()
    else
        print(TAG .. " FS25_RealisticLivestockRM not found - paddock horses keep the base game's build")
    end
end


function HorseBreedsBody:deleteMap()
    g_messageCenter:unsubscribeAll(self)
end


-- RLRM is sourced after this pack (mods load by name): install once every mod is in, before the vehicle
-- types are finalized - the same moment Script/HairStyles.lua and Script/RideableCoat.lua use.
local finalizeTypes = TypeManager.finalizeTypes
function TypeManager.finalizeTypes(self, ...)
    if self.typeName == "vehicle" then
        HorseBreedsBody:installHooks()
    end
    return finalizeTypes(self, ...)
end

addModEventListener(HorseBreedsBody)
