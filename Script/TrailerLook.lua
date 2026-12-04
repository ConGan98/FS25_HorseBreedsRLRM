-- =============================================================================
-- TrailerLook.lua  -  RLRM Horse Breeds Pack
-- A horse in a livestock trailer looks as it does in the paddock: its own coat, hair, build, a stallion's neck
-- and its white markings.
--
-- The base game shows a trailer horse as its visual's still model (filenamePosed), always in the visual's FIRST
-- coat. The pack's slots name the paddock model itself as their filenamePosed (models/horse/animals.xml), so a
-- trailer horse is on the pack's shader and carries every hair style. Here:
--   * LivestockTrailer.updateAnimals: first point the pack's visuals at their model files (RLRM sends the trailer
--     to the mod's root, see MODEL_DIR) and note which animal goes in each slot (the base fills the slots in the
--     same order: the trailer's clusters, then each cluster's animals - RLRM's are one horse each)
--   * LivestockTrailer.onAnimalLoaded: after the base, stand the model in the base game's trailer pose
--     (HorseBreedsData.trailer: one frame of its idle clip, held), then show the horse's coat (its RLRM
--     variation), its hair (Script/HairStyles.lua) and its look (Script/BodyShape.lua: build, a stallion's neck,
--     markings)
-- A donkey (HorseBreedsData.donkeys: its own models, not on the pack's shader) is posed and shown in its own coat
-- only (it has none of the horses' hair styles, builds or markings).
-- Only the pack's models (the shapes on its shader) and donkeys; other animals are left to the base game. No state of its own:
-- RLRM keeps a trailer's horses with their identity on every machine, so every player sees the same.
--
-- Installed when sourced: the vehicle types copy LivestockTrailer's functions when they are finalized, after
-- every mod is sourced, and RLRM replaces neither of these two.
--
-- For other mods:
--   HorseBreedsTrailer.pose(node)                         stand a model (its root) in the trailer pose; false if it can't
--   HorseBreedsTrailer.show(node, animal, visual, owner)  a pack model: pose it and show an RLRM animal's coat, hair and
--                                                         look (visual: the animal's visual by age; owner: a table
--                                                         that keeps the hair node cache)
-- =============================================================================

HorseBreedsTrailer = {}

local TAG = "[HorseBreedsRLRM] TrailerLook:"
local POSE = HorseBreedsData.trailer

-- RLRM reads models/horse/animals.xml with the mod's root as the base of its relative paths, so a pack visual's
-- filenamePosed is ".../FS25_HorseBreedsRLRM/horseStandard.i3d", a file that isn't there (the game reads the same
-- config for the paddocks itself, next to the file, so only the trailer is sent to the wrong place).
local MOD_DIR = g_currentModDirectory
local function normalise(path) return string.lower((string.gsub(path, "\\", "/"))) end
local PACK_DIR = type(MOD_DIR) == "string" and normalise(MOD_DIR) or nil
local MODEL_DIR = type(MOD_DIR) == "string" and MOD_DIR .. "models/horse/" or nil
local modelFiles = {}   -- a filenamePosed -> the file in models/horse it means, or false


-- `name` under `node`, down to `depth` levels
local function findNode(node, name, depth)
    if getName(node) == name then return node end
    if depth > 0 then
        for i = 0, getNumOfChildren(node) - 1 do
            local found = findNode(getChildAt(node, i), name, depth - 1)
            if found ~= nil then return found end
        end
    end
    return nil
end


-- a pack model: a shape on the pack's shader (Script/BodyShape.lua's parameter)
local function isPackModel(node)
    if getHasClassId(node, ClassIds.SHAPE) and getHasShaderParameter(node, HorseBreedsBody.BUILD_PARAMETER) then
        return true
    end
    for i = 0, getNumOfChildren(node) - 1 do
        if isPackModel(getChildAt(node, i)) then return true end
    end
    return false
end


--- Stand a model in the base game's trailer pose: its clip at the frame the base trailer horse shows, held.
function HorseBreedsTrailer.pose(node)
    if node == nil or node == 0 or not entityExists(node) then return false end
    local root = findNode(node, POSE.rootNode, 4)
    local cs = root ~= nil and getAnimCharacterSet(root) or 0
    if cs == nil or cs == 0 then return false end
    local clip = getAnimClipIndex(cs, POSE.clip)
    if clip == nil or clip < 0 then return false end

    clearAnimTrackClip(cs, 0)
    assignAnimTrackClip(cs, 0, clip)
    setAnimTrackLoopState(cs, 0, false)
    setAnimTrackSpeedScale(cs, 0, 0)   -- held: the frame doesn't run on
    enableAnimTrack(cs, 0)
    setAnimTrackTime(cs, 0, POSE.time, true)
    return true
end


--- The horse's own coat (its RLRM variation, as Script/RideableCoat.lua shows it ridden), on every shape.
local function showCoat(node, variations, animal)
    local i = animal.variation
    local v = variations ~= nil and i ~= nil and variations[i] or nil
    if v == nil or v.numTilesU == nil or v.numTilesV == nil then return end
    I3DUtil.setShaderParameterRec(node, "atlasInvSizeAndOffsetUV", 1 / v.numTilesU, 1 / v.numTilesV,
        v.tileUIndex / v.numTilesU, v.tileVIndex / v.numTilesV)
end


-- one of the pack's donkeys
local function isDonkey(animal)
    if animal == nil or animal.getSubType == nil or HorseBreedsData.donkeys == nil then return false end
    local subType = animal:getSubType()
    return subType ~= nil and HorseBreedsData.donkeys[subType.name] ~= nil
end


--- Pose `node` and show `animal`'s coat (from `visual`, its visual by age), hair and look on it (a donkey: its coat
--- only). `owner` keeps the hair node cache (a trailer slot).
function HorseBreedsTrailer.show(node, animal, visual, owner)
    local donkey = isDonkey(animal)
    if not donkey and not isPackModel(node) then return end
    HorseBreedsTrailer.pose(node)
    if animal == nil or visual == nil then return end

    -- the animal the slot was given must be the one this model was loaded for
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil or animal.getSubTypeIndex == nil or animal.getAge == nil then return end
    if animalSystem:getVisualByAge(animal:getSubTypeIndex(), animal:getAge()) ~= visual then return end

    showCoat(node, visual.visualAnimal ~= nil and visual.visualAnimal.variations or nil, animal)
    if donkey then return end
    local styles = HorseBreedsHair.getAnimalStyles(animal)
    if styles ~= nil then
        HorseBreedsHair.show(HorseBreedsHair.getNodes(owner or {}, node), styles)
    end
    HorseBreedsBody.show(node, HorseBreedsBody.getAnimalLook(animal))
end


--- The pack model file a filenamePosed means when it names a missing file in the mod's root (see MODEL_DIR); nil when
--- the file is there or isn't the pack's.
function HorseBreedsTrailer.modelFile(file)
    if type(file) ~= "string" or PACK_DIR == nil then return nil end
    local known = modelFiles[file]
    if known ~= nil then return known or nil end

    local found = false
    if string.sub(normalise(file), 1, #PACK_DIR) == PACK_DIR and not fileExists(file) then
        local inModels = MODEL_DIR .. string.sub(file, #PACK_DIR + 1)
        if fileExists(inModels) then found = inModels end
    end
    modelFiles[file] = found
    return found or nil
end


-- before the base updateAnimals: point the trailer's pack visuals at their model files (the base loads
-- visualAnimal.filenamePosed, asking for each animal's visual as below)
local function fixModelFiles(trailer)
    local spec = trailer.spec_livestockTrailer
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if spec == nil or spec.clusterSystem == nil or animalSystem == nil then return end
    for _, cluster in ipairs(spec.clusterSystem:getClusters()) do
        local visual = animalSystem:getVisualByAge(cluster:getSubTypeIndex(), cluster:getAge())
        local visualAnimal = visual ~= nil and visual.visualAnimal or nil
        local file = visualAnimal ~= nil and HorseBreedsTrailer.modelFile(visualAnimal.filenamePosed) or nil
        if file ~= nil then visualAnimal.filenamePosed = file end
    end
end


-- before the base updateAnimals: slot.hbAnimal = the animal it gets (the base's own order)
local function noteSlots(trailer)
    local spec = trailer.spec_livestockTrailer
    if spec == nil or spec.animalTypeIndexToPlaces == nil or spec.clusterSystem == nil then return end
    for _, place in pairs(spec.animalTypeIndexToPlaces) do
        for _, slot in ipairs(place.slots) do slot.hbAnimal = nil end
    end

    local animalType = trailer:getCurrentAnimalType()
    local place = animalType ~= nil and spec.animalTypeIndexToPlaces[animalType.typeIndex] or nil
    if place == nil then return end
    local i = 1
    for _, cluster in ipairs(spec.clusterSystem:getClusters()) do
        for _ = 1, cluster:getNumAnimals() do
            local slot = place.slots[i]
            if slot == nil then return end
            slot.hbAnimal = cluster
            i = i + 1
        end
    end
end


local warned = false
local function warn(err)
    if not warned then
        warned = true
        print(string.format("%s %s", TAG, tostring(err)))
    end
end


function HorseBreedsTrailer.onUpdateAnimals(trailer)
    local ok, err = pcall(fixModelFiles, trailer)
    if not ok then warn(err) end
    ok, err = pcall(noteSlots, trailer)
    if not ok then warn(err) end
end


function HorseBreedsTrailer.onAnimalLoaded(_, node, _, args)
    if node == nil or node == 0 or args == nil or args.slot == nil then return end
    local slot = args.slot
    if slot.loadedMesh ~= node then return end   -- the base didn't take it
    local ok, err = pcall(HorseBreedsTrailer.show, node, slot.hbAnimal, args.visual, slot)
    if not ok then warn(err) end
end


if LivestockTrailer ~= nil and LivestockTrailer.updateAnimals ~= nil and LivestockTrailer.onAnimalLoaded ~= nil then
    LivestockTrailer.updateAnimals = Utils.prependedFunction(LivestockTrailer.updateAnimals, HorseBreedsTrailer.onUpdateAnimals)
    LivestockTrailer.onAnimalLoaded = Utils.appendedFunction(LivestockTrailer.onAnimalLoaded, HorseBreedsTrailer.onAnimalLoaded)
    print(TAG .. " installed")
else
    print(TAG .. " LivestockTrailer not found - trailer horses keep the base game's look")
end
