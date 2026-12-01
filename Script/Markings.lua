-- =============================================================================
-- Markings.lua  -  RLRM Horse Breeds Pack
-- Each horse's white markings and coat pattern: a star, a stripe or a blaze, white socks or stockings (white
-- feathers with them), a piebald Irish Cob, a roan Clydesdale, a spotted or blanketed Quarter Horse, a flaxen
-- mane and tail on a chestnut.
--
-- The pack's shader draws them (blender/horse_marks.py, shaders/horseBuildShader.xml) from each point's place
-- on the horse in its bind pose, so they need no textures of their own and every horse can have its own. This
-- script picks a horse's and sets five shader parameters on every shape of it (per shape, not shared):
--   hbFace     star radius, stripe half width, stripe end, snip radius - in face lengths (0 = none)
--   hbLegs     how high each leg is white (front left, front right, hind left, hind right), in fetlock heights
--   hbPattern  type (1 leopard, 2 blanket, 3 roan), seed, amount, spot size
--   hbTint     the coat's coloured parts recoloured (rgb, amount): a piebald from the pinto
--   hbHair     the hair's own coat tile (u, v offset, on) and the shape's kind (0 the body, 1 the mane, forelock
--              and tail, 2 the feathers: only the feathers take the legs' white)
-- All 0 (the shader's default) is the plain coat.
--
-- The pick comes from the breed's weights (HorseBreedsData.marks.breeds), by a hash of the horse's RLRM
-- identity (farmId + uniqueId, as for its hair and build), and from its coat (RLRM's animal.variation): a
-- pattern only comes on the coats it suits (a roan on a bay, not on a grey). A horse has a white tendency of
-- its own that its face and legs share, so a horse with a blaze tends to have white legs as well. For life,
-- nothing saved, the same for every player. Shown with the horse's build (Script/BodyShape.lua's look); the
-- ridden horse's identity goes to clients in its stream (Script/RideableCoat.lua), whose cluster has none.
--
-- For other mods:
--   HorseBreedsMarks.getMarks(subTypeName, coat, farmId, uniqueId)  {face=, legs=, pattern=, tint=, hair=, names=}
--                                                                    or nil (not a pack breed)
--   HorseBreedsMarks.getAnimalMarks(animal)                         the same for an RLRM animal
--   HorseBreedsMarks.getCoat(animal)                                its coat ("BAY", "PINTO", ...) or nil
--   HorseBreedsMarks.show(node, marks)                              set marks on every shape under node
-- =============================================================================

HorseBreedsMarks = {}

local data = HorseBreedsData.marks
local hash = HorseBreedsHair.hash
local NONE = { 0, 0, 0, 0 }

-- 0 .. 1 from a key
local function uniform(key)
    return (hash(key) % 1000000) / 1000000
end

local function between(range, key)
    if range == nil then return 0 end
    return range[1] + (range[2] - range[1]) * uniform(key)
end

-- 0 .. 1, part the horse's white tendency `s` and part its own: the mix of two even picks, made even again
local function withTendency(s, key)
    local m = data.mix
    local x = (1 - m) * uniform(key) + m * s
    -- the sum of two even picks (weights a <= b) is even in the middle and falls off linearly at both ends
    local a, b = math.min(m, 1 - m), math.max(m, 1 - m)
    if a <= 0 then return x end
    if x < a then
        return x * x / (2 * a * b)
    elseif x > b then
        return 1 - (1 - x) * (1 - x) / (2 * a * b)
    end
    return (x - a / 2) / b
end

-- the first name whose summed weight passes r, from { {name, weight}, ... } (in order: the least white first)
local function pickOrdered(weights, r)
    local sum = 0
    for _, entry in ipairs(weights) do
        sum = sum + entry[2]
        if r < sum then return entry[1] end
    end
    return weights[#weights][1]
end


--- A horse's markings: its breed's, picked by its identity and its coat; nil if not a pack breed.
function HorseBreedsMarks.getMarks(subTypeName, coat, farmId, uniqueId)
    local breedKey = subTypeName ~= nil and HorseBreedsData.breedOf[subTypeName] or nil
    local breed = breedKey ~= nil and data.breeds[breedKey] or nil
    if breed == nil then return nil end

    local id = tostring(farmId or "") .. "/" .. tostring(uniqueId or "") .. "/marks/"
    local s = uniform(id .. "white")
    local names = { legs = {} }

    -- the face
    names.face = pickOrdered(breed.face, withTendency(s, id .. "face"))
    local kind = data.face[names.face]
    local face = NONE
    if kind then
        face = { between(kind.star, id .. "star"), between(kind.stripe, id .. "stripe"),
                 between(kind["end"], id .. "end"), between(kind.snip, id .. "snip") }
    end

    -- the legs
    local legs = {}
    for i, leg in ipairs(data.legs) do
        local r = withTendency(s, id .. leg)
        if i <= 2 then r = r ^ data.front end
        local name = pickOrdered(breed.legs, r)
        local height = data.legHeight[name] or 0
        names.legs[i] = name
        legs[i] = height > 0 and height * (1 + data.legVary * (2 * uniform(id .. leg .. "/height") - 1)) or 0
    end

    -- a pattern, of those that come on its coat
    local pattern, tint = NONE, NONE
    if coat ~= nil then
        local r, sum = uniform(id .. "pattern"), 0
        for _, entry in ipairs(breed.patterns) do
            if entry.coats[coat] then
                sum = sum + entry.chance
                if r < sum then
                    names.pattern = entry.name
                    break
                end
            end
        end
    end
    local def = names.pattern ~= nil and data.patterns[names.pattern] or nil
    if def ~= nil then
        if def.type ~= nil then
            pattern = { def.type, uniform(id .. "seed"), between(def.amount, id .. "amount"), between(def.cell, id .. "cell") }
        end
        if def.tint ~= nil then
            tint = { def.tint[1], def.tint[2], def.tint[3], 1 }
        end
    end

    -- a flaxen mane and tail
    local hair
    local flaxen = breed.flaxen
    if coat ~= nil and flaxen ~= nil and flaxen.coats[coat] and uniform(id .. "flaxen") < flaxen.chance then
        names.flaxen = true
        for i, name in ipairs(data.coats) do
            if name == data.flaxenTile then
                hair = { ((i - 1) % data.tilesU) / data.tilesU, math.floor((i - 1) / data.tilesU) / data.tilesV }
            end
        end
    end

    return { face = face, legs = legs, pattern = pattern, tint = tint, hair = hair, names = names }
end


local function subTypeName(animal)
    if animal.subType ~= nil then return animal.subType end
    local index = animal.subTypeIndex
    if index == nil and animal.getSubTypeIndex ~= nil then index = animal:getSubTypeIndex() end
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    local subType = index ~= nil and animalSystem ~= nil and animalSystem.subTypes ~= nil and animalSystem.subTypes[index] or nil
    return subType ~= nil and subType.name or nil
end


--- The coat an RLRM animal is shown in (a husbandry animal, or a ridden horse's cluster): the atlas tile of its
--- variation (RLRM's animal.variation, its place in its visual's list), as the base game's rideable reads it.
function HorseBreedsMarks.getCoat(animal)
    if animal == nil then return nil end
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil or animalSystem.getVisualByAge == nil then return nil end

    local index = animal.subTypeIndex
    if index == nil and animal.getSubTypeIndex ~= nil then index = animal:getSubTypeIndex() end
    local age = animal.age
    if age == nil and animal.getAge ~= nil then age = animal:getAge() end
    if index == nil or age == nil then return nil end

    local visual = animalSystem:getVisualByAge(index, age)
    local variations = visual ~= nil and visual.visualAnimal ~= nil and visual.visualAnimal.variations or nil
    if variations == nil or #variations == 0 then return nil end

    local i = animal.variation
    if i == nil or i < 1 or i > #variations then i = 1 end   -- as RLRM: no variation shows the first
    local variation = variations[i]
    if variation == nil or variation.tileUIndex == nil or variation.tileVIndex == nil then return nil end
    return data.coats[variation.tileVIndex * data.tilesU + variation.tileUIndex + 1]
end


--- The markings of an RLRM animal (a husbandry animal, or the cluster of a ridden horse on the server).
function HorseBreedsMarks.getAnimalMarks(animal)
    if animal == nil then return nil end
    return HorseBreedsMarks.getMarks(subTypeName(animal), HorseBreedsMarks.getCoat(animal), animal.farmId, animal.uniqueId)
end


--- A text that changes when the markings do (for Script/BodyShape.lua's look key).
function HorseBreedsMarks.key(marks)
    if marks == nil then return "-" end
    local parts = {}
    for _, values in ipairs({ marks.face, marks.legs, marks.pattern, marks.tint, marks.hair or { -1, -1 } }) do
        for _, v in ipairs(values) do parts[#parts + 1] = string.format("%.4f", v) end
    end
    return table.concat(parts, " ")
end


-- every shape under `node` on the pack's shader (the base game's horses have none: nothing happens)
local function setShapes(node, marks)
    if getHasClassId(node, ClassIds.SHAPE) and getHasShaderParameter(node, "hbFace") then
        local f, l, p, t = NONE, NONE, NONE, NONE
        if marks ~= nil then f, l, p, t = marks.face, marks.legs, marks.pattern, marks.tint end
        setShaderParameter(node, "hbFace", f[1], f[2], f[3], f[4], false)
        setShaderParameter(node, "hbLegs", l[1], l[2], l[3], l[4], false)
        setShaderParameter(node, "hbPattern", p[1], p[2], p[3], p[4], false)
        setShaderParameter(node, "hbTint", t[1], t[2], t[3], t[4], false)

        local kind = data.hairKinds[getName(node)] or 0
        local hair = kind > 0 and marks ~= nil and marks.hair or nil
        if hair ~= nil then
            setShaderParameter(node, "hbHair", hair[1], hair[2], 1, kind, false)
        else
            setShaderParameter(node, "hbHair", 0, 0, 0, kind, false)
        end
    end
    for i = 0, getNumOfChildren(node) - 1 do
        setShapes(getChildAt(node, i), marks)
    end
end


--- Show `marks` (nil: none) on every shape under `node`.
function HorseBreedsMarks.show(node, marks)
    if node == nil or node == 0 or not entityExists(node) then return end
    setShapes(node, marks)
end


--- Server -> client, for the ridden horse: its identity (the client's cluster has none), after its coat.
function HorseBreedsMarks.writeIdentity(cluster, streamId)
    local farmId = cluster ~= nil and cluster.farmId or nil
    local uniqueId = cluster ~= nil and cluster.uniqueId or nil
    streamWriteString(streamId, farmId ~= nil and tostring(farmId) or "")
    streamWriteString(streamId, uniqueId ~= nil and tostring(uniqueId) or "")
end


--- The ridden horse's markings from its identity in the stream (Script/RideableCoat.lua has set its coat).
function HorseBreedsMarks.readIdentity(cluster, streamId)
    local farmId = streamReadString(streamId)
    local uniqueId = streamReadString(streamId)
    if cluster == nil then return nil end
    return HorseBreedsMarks.getMarks(subTypeName(cluster), HorseBreedsMarks.getCoat(cluster),
        farmId ~= "" and farmId or nil, uniqueId ~= "" and uniqueId or nil)
end
