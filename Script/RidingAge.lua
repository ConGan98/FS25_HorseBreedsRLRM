-- =============================================================================
-- RidingAge.lua  -  RLRM Horse Breeds Pack
-- The pack's horses can be ridden from HorseBreedsData.minRidingAge months (2 years); the base game and
-- RLRM let a horse be ridden from the day it is born.
--
-- A younger pack horse:
--   * gets no "ride" prompt in the paddock, is passed over by the hired worker's riding task and cannot
--     be unloaded from a trailer as a free horse - all of these ask Animal:getRidableFilename(), which
--     answers nil for it (as for an animal that has no ridden horse at all)
--   * is not graded on riding each day: it cannot be ridden, so it does not lose fitness for that. Its
--     fitness stays where it is; RLRM's other daily changes (riding reset, dirt) still happen.
-- RLRM's own horses and every other animal are left alone.
--
-- Hooks RLRM's functions in its mod environment (FS25_RealisticLivestockRM.Animal.getRidableFilename and
-- .AnimalHorse.processRidingUpdate, the HORSE type's onDayChanged hook). Installed just before the vehicle
-- types are finalized, like RideableCoat.lua: this pack's name sorts before RLRM's, so RLRM is not yet
-- sourced when this file is. RLRM builds its per-type hook table on first use, capturing
-- processRidingUpdate then; if it was already built, its HORSE entry is patched too.
-- =============================================================================

HorseBreedsRidingAge = {
    installed = false,
}

--- True for a pack horse younger than the riding age.
function HorseBreedsRidingAge.isTooYoung(animal)
    if animal == nil or animal.getSubType == nil or animal.getAge == nil then return false end
    local subType = animal:getSubType()
    if subType == nil or HorseBreedsData.subTypes[subType.name] == nil then return false end
    local age = animal:getAge()
    return age ~= nil and age < HorseBreedsData.minRidingAge
end

function HorseBreedsRidingAge.install()
    if HorseBreedsRidingAge.installed then return end
    HorseBreedsRidingAge.installed = true

    local rlrm = FS25_RealisticLivestockRM
    local Animal = rlrm ~= nil and rlrm.Animal or nil
    local AnimalHorse = rlrm ~= nil and rlrm.AnimalHorse or nil
    if Animal == nil or Animal.getRidableFilename == nil or AnimalHorse == nil
        or AnimalHorse.processRidingUpdate == nil or AnimalHorse.resetRiding == nil or AnimalHorse.changeDirt == nil then
        Logging.warning("[HorseBreedsRLRM] RidingAge: RLRM's horse functions not found, horses can be ridden at any age")
        return
    end
    local isTooYoung = HorseBreedsRidingAge.isTooYoung

    local getRidableFilename = Animal.getRidableFilename
    Animal.getRidableFilename = function(animal, ...)
        if isTooYoung(animal) then return nil end
        return getRidableFilename(animal, ...)
    end

    -- same steps as RLRM's processRidingUpdate, without the fitness grade
    local processRidingUpdate = AnimalHorse.processRidingUpdate
    local function processRidingUpdateByAge(animal, ...)
        if isTooYoung(animal) then
            AnimalHorse.resetRiding(animal)
            AnimalHorse.changeDirt(animal, 10)
            return
        end
        return processRidingUpdate(animal, ...)
    end
    AnimalHorse.processRidingUpdate = processRidingUpdateByAge

    local modules = rlrm.RLAnimalTypeModules
    if modules ~= nil and modules.entries ~= nil and modules.entries.HORSE ~= nil then
        modules.entries.HORSE.onDayChanged = processRidingUpdateByAge
    end

    print(string.format("[HorseBreedsRLRM] RidingAge: installed (pack horses ridden from %d months)",
        HorseBreedsData.minRidingAge))
end

local finalizeTypes = TypeManager.finalizeTypes
function TypeManager.finalizeTypes(self, ...)
    if self.typeName == "vehicle" then
        HorseBreedsRidingAge.install()
    end
    return finalizeTypes(self, ...)
end
