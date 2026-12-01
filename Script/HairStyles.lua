-- =============================================================================
-- HairStyles.lua  -  RLRM Horse Breeds Pack
-- Each horse's mane, forelock, tail and feathers, in the paddock and ridden.
--
-- The breed models (blender/horse_hair.py, then blender/horse_sizes.py) carry every hair style as its own
-- shape, once per LOD (HorseBreedsData.hair.styles: hbManeNatural, hbManePulled, hbTailSport,
-- hbFeathersHeavy, ...); a model shows the natural mane, normal forelock and natural tail until this script
-- picks the horse's own. Each breed lists the styles its horses are born with, with weights
-- (HorseBreedsData.hair.breeds); the forelock goes with the mane (hair.forelockFor: plaits and a hogged mane
-- have none).
--
-- The state: none of our own. The pick is a hash of the horse's RLRM identity (animal.farmId + uniqueId),
-- so a horse keeps its styles for life, nothing is saved, and every player sees the same: RLRM streams
-- the identity of husbandry animals to clients. A ridden horse's cluster reaches clients without it, so
-- the server sends the style indices with the rideable (Script/RideableCoat.lua's stream).
--
-- Applied when RLRM builds an animal's visual (wraps VisualAnimal.load) and, for the ridden horse, from
-- Script/RideableCoat.lua (Rideable.setCluster / stream). The hooks go in just before the vehicle types
-- are finalized (RLRM is sourced by then; this pack's name sorts before it), loadMap retries otherwise
-- and sweeps the visuals that already exist.
--
-- For other mods:
--   HorseBreedsHair.getStyles(subTypeName, farmId, uniqueId)  {mane=, forelock=, tail=, feathers=} indices
--                                                              into HorseBreedsData.hair.styles, or nil
--   HorseBreedsHair.styleNames(styles)                         the same as style names
--   HorseBreedsHair.applyVisual(visualAnimal)                  re-apply to an RLRM VisualAnimal
-- =============================================================================

HorseBreedsHair = {
    hooksInstalled = false,
}

local TAG = "[HorseBreedsRLRM] HairStyles:"
local data = HorseBreedsData.hair

-- part -> style name -> index; every node name this script switches
local STYLE_INDEX, WANTED = {}, {}
for _, part in ipairs(data.parts) do
    STYLE_INDEX[part] = {}
    for i, style in ipairs(data.styles[part]) do
        STYLE_INDEX[part][style.name] = i
        if style.node then WANTED[style.node] = true end
    end
end
for _, name in ipairs(data.always) do WANTED[name] = true end


local M = 2147483647   -- 2^31 - 1: every step below stays an exact integer in a double (< 2^53)

-- (a * b) % M for a, b < M, exactly: b in 16-bit halves.
local function mulmod(a, b)
    local high, low = math.floor(b / 65536), b % 65536
    return ((a * high) % M * 65536 + a * low) % M
end

-- A number from a string, the same on every machine.
local function hash(text)
    local h = 7
    for i = 1, #text do
        h = (h * 31 + string.byte(text, i)) % M
    end
    -- mix (squaring: not linear), so neighbouring ids - a herd's are usually in a row - don't pick alike
    for _ = 1, 4 do
        h = mulmod((mulmod(h, h) + 1013904223) % M, 48271)
    end
    return h
end
HorseBreedsHair.hash = hash   -- also picks each horse's own build (Script/BodyShape.lua)


-- One style from { {name, weight}, ... } (weights add up to 1), chosen by `key`.
local function pick(weights, key)
    local r = (hash(key) % 1000000) / 1000000
    local sum = 0
    for _, entry in ipairs(weights) do
        sum = sum + entry[2]
        if r < sum then return entry[1] end
    end
    return weights[#weights][1]
end


--- The hair a horse of this subType and identity has: style indices per part, or nil (not a pack breed).
function HorseBreedsHair.getStyles(subTypeName, farmId, uniqueId)
    local breedKey = subTypeName ~= nil and HorseBreedsData.breedOf[subTypeName] or nil
    local breed = breedKey ~= nil and data.breeds[breedKey] or nil
    if breed == nil then return nil end

    local id = tostring(farmId or "") .. "/" .. tostring(uniqueId or "") .. "/"
    local mane = pick(breed.mane, id .. "mane")
    return {
        mane = STYLE_INDEX.mane[mane],
        forelock = STYLE_INDEX.forelock[data.forelockFor[mane]],
        tail = STYLE_INDEX.tail[pick(breed.tail, id .. "tail")],
        feathers = STYLE_INDEX.feathers[pick(breed.feathers, id .. "feathers")],
    }
end


--- Style indices as names, e.g. { mane = "pulled", forelock = "normal", tail = "sport", feathers = "none" }.
function HorseBreedsHair.styleNames(styles)
    local names = {}
    for _, part in ipairs(data.parts) do
        local style = styles ~= nil and data.styles[part][styles[part] or 0] or nil
        names[part] = style ~= nil and style.name or nil
    end
    return names
end


local function subTypeName(animal)
    if animal.subType ~= nil then return animal.subType end
    local index = animal.subTypeIndex
    if index == nil and animal.getSubTypeIndex ~= nil then index = animal:getSubTypeIndex() end
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    local subType = index ~= nil and animalSystem ~= nil and animalSystem.subTypes ~= nil and animalSystem.subTypes[index] or nil
    return subType ~= nil and subType.name or nil
end


--- The styles of an RLRM animal (a husbandry animal, or the cluster of a ridden horse on the server).
function HorseBreedsHair.getAnimalStyles(animal)
    if animal == nil then return nil end
    return HorseBreedsHair.getStyles(subTypeName(animal), animal.farmId, animal.uniqueId)
end


-- The hair nodes under `node`, by name: every instance (one per LOD).
local function collect(node, found)
    local name = getName(node)
    if WANTED[name] then
        local list = found[name]
        if list == nil then
            list = {}
            found[name] = list
        end
        table.insert(list, node)
    end
    for i = 0, getNumOfChildren(node) - 1 do
        collect(getChildAt(node, i), found)
    end
end


--- The hair nodes of a model root, cached on `owner` (a VisualAnimal or a rideable's spec). Empty for a
--- model without the pack's hair (the base game's horses).
function HorseBreedsHair.getNodes(owner, root)
    local cache = owner.hbHairNodes
    if cache == nil or cache.root ~= root then
        cache = { root = root, nodes = {} }
        collect(root, cache.nodes)
        owner.hbHairNodes = cache
    end
    return cache.nodes
end


--- Show `styles` on the hair nodes `nodes` (from getNodes), hide the other styles.
function HorseBreedsHair.show(nodes, styles)
    if next(nodes) == nil or styles == nil then return end

    local visible = {}
    for _, name in ipairs(data.always) do visible[name] = true end
    for _, part in ipairs(data.parts) do
        local style = data.styles[part][styles[part] or 0]
        if style ~= nil and style.node then visible[style.node] = true end
    end
    for name, list in pairs(nodes) do
        local show = visible[name] == true
        for _, node in ipairs(list) do setVisibility(node, show) end
    end
end


--- Apply the animal's hair to its RLRM VisualAnimal (its engine node subtree). Only the pack's breeds.
function HorseBreedsHair.applyVisual(visualAnimal)
    if visualAnimal == nil or visualAnimal.nodes == nil or visualAnimal.animal == nil then return end

    local root = visualAnimal.nodes.root
    if root == nil or root == 0 then return end

    local styles = HorseBreedsHair.getAnimalStyles(visualAnimal.animal)
    if styles == nil then return end

    HorseBreedsHair.show(HorseBreedsHair.getNodes(visualAnimal, root), styles)
end


--- The ridden horse: show `styles` (style indices), or, when nil, the cluster's own (server only: a client's
--- cluster has no identity, its styles come with the stream).
function HorseBreedsHair.applyRideable(rideable, styles)
    local spec = rideable.spec_rideable
    if spec == nil or spec.meshNode == nil then return end

    if styles == nil then
        if not rideable.isServer then return end
        styles = HorseBreedsHair.getAnimalStyles(spec.cluster)
    end
    if styles == nil then return end

    spec.hbHairStyles = styles
    HorseBreedsHair.show(HorseBreedsHair.getNodes(spec, spec.meshNode), styles)
end


--- Server -> client: the ridden horse's style indices, one byte per part (0 = leave the model as it is).
function HorseBreedsHair.writeRideableStream(rideable, streamId)
    local spec = rideable.spec_rideable
    local styles = spec ~= nil and spec.hbHairStyles or nil
    if styles == nil and spec ~= nil and rideable.isServer then
        styles = HorseBreedsHair.getAnimalStyles(spec.cluster)
    end
    for _, part in ipairs(data.parts) do
        streamWriteUInt8(streamId, styles ~= nil and math.clamp(styles[part] or 0, 0, 255) or 0)
    end
end


function HorseBreedsHair.readRideableStream(rideable, streamId)
    local styles, any = {}, false
    for _, part in ipairs(data.parts) do
        local index = streamReadUInt8(streamId)
        if index > 0 then
            styles[part] = index
            any = true
        end
    end
    if any then HorseBreedsHair.applyRideable(rideable, styles) end
end


local warned = false
local function apply(visualAnimal)
    local ok, err = pcall(HorseBreedsHair.applyVisual, visualAnimal)
    if not ok and not warned then
        warned = true
        print(string.format("%s %s", TAG, tostring(err)))
    end
end


-- fn(animal) for every animal of every horse husbandry with a cluster system
local function forEachHorse(fn)
    local husbandrySystem = g_currentMission ~= nil and g_currentMission.husbandrySystem or nil
    if husbandrySystem == nil then return end

    for _, placeable in ipairs(husbandrySystem.placeables) do
        local clusterSystem = placeable.getClusterSystem ~= nil and placeable:getClusterSystem() or nil
        local isHorses = placeable.getAnimalTypeIndex ~= nil and placeable:getAnimalTypeIndex() == AnimalType.HORSE

        if clusterSystem ~= nil and isHorses and clusterSystem.animals ~= nil then
            for _, animal in ipairs(clusterSystem.animals) do fn(animal) end
        end
    end
end


-- ---------------------------------------------------------------------------
-- Hooks
-- ---------------------------------------------------------------------------

function HorseBreedsHair:installHooks()
    if self.hooksInstalled then return true end

    local rlrm = FS25_RealisticLivestockRM
    if rlrm == nil or rlrm.VisualAnimal == nil or rlrm.VisualAnimal.load == nil then return false end

    local loadVisual = rlrm.VisualAnimal.load
    rlrm.VisualAnimal.load = function(visualAnimal, ...)
        local result = loadVisual(visualAnimal, ...)
        apply(visualAnimal)
        return result
    end

    self.hooksInstalled = true
    print(TAG .. " installed")
    return true
end


function HorseBreedsHair:loadMap(_)
    if self.hooksInstalled then return end

    if self:installHooks() then
        print(TAG .. " hooks installed late (loadMap)")
        forEachHorse(function(animal)
            if animal.visualAnimal ~= nil then apply(animal.visualAnimal) end
        end)
    else
        print(TAG .. " FS25_RealisticLivestockRM not found - paddock horses keep the default hair")
    end
end


-- RLRM is sourced after this pack (mods load by name): install once every mod is in, before the vehicle
-- types are finalized - the same moment Script/RideableCoat.lua uses.
local finalizeTypes = TypeManager.finalizeTypes
function TypeManager.finalizeTypes(self, ...)
    if self.typeName == "vehicle" then
        HorseBreedsHair:installHooks()
    end
    return finalizeTypes(self, ...)
end

addModEventListener(HorseBreedsHair)
