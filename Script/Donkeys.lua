-- =============================================================================
-- Donkeys.lua  -  RLRM Horse Breeds Pack
-- The pack's donkeys (HorseBreedsData.donkeys) are HORSE subTypes that can't be ridden: they have no ridden horse
-- (Animal:getRidableFilename() is nil, so no ride prompt and the hired worker's riding task passes them over) and
-- no riding need (ridingThreshold 0: RLRM doesn't grade their fitness). RLRM still shows a horse's fitness and
-- daily riding and counts both in its sale price, so for a donkey:
--   * the info panel, the HUD box, the dealer's list and RLRM 1.5's details pane show its cleanliness only (no
--     fitness, no daily riding)
--   * its sale price counts its health and cleanliness only, so a healthy, clean donkey sells for its full price
--     (a horse: 0.3 + 0.5 health + 0.3 riding + 0.2 fitness - 0.2 dirt; a donkey: 0.5 + 0.5 health - 0.2 dirt).
--     RLRM 1.5 calls getHorseSellPrice for a horse's care value (AnimalHorse.addValueInputs), RLRM 1.4 for its
--     sale price: the one hook serves both.
-- RLRM's own horses and every other animal are left alone.
--
-- Hooks RLRM's AnimalHorse functions in its mod environment (FS25_RealisticLivestockRM.AnimalHorse), installed just
-- before the vehicle types are finalized, as Script/RidingAge.lua is (RLRM is sourced after this pack). RLRM builds
-- its per-type hook table on first use, capturing these functions then; if it was already built, its HORSE entry is
-- patched too.
-- =============================================================================

HorseBreedsDonkeys = {
    installed = false,
}

--- True for one of the pack's donkeys.
function HorseBreedsDonkeys.isDonkey(animal)
    if animal == nil or animal.getSubType == nil then return false end
    local subType = animal:getSubType()
    return subType ~= nil and HorseBreedsData.donkeys[subType.name] ~= nil
end


-- `infos` without the rows from `first` on that `drop` says to leave out
local function removeRows(infos, first, drop)
    for i = #infos, first, -1 do
        if drop(infos[i]) then table.remove(infos, i) end
    end
end


function HorseBreedsDonkeys.install()
    if HorseBreedsDonkeys.installed then return end
    HorseBreedsDonkeys.installed = true

    local rlrm = FS25_RealisticLivestockRM
    local AnimalHorse = rlrm ~= nil and rlrm.AnimalHorse or nil
    if AnimalHorse == nil or AnimalHorse.addHorseInfos == nil or AnimalHorse.showHorseHudInfo == nil
        or AnimalHorse.addDealerInfos == nil or AnimalHorse.getHorseSellPrice == nil or AnimalHorse.getDirtFactor == nil then
        Logging.warning("[HorseBreedsRLRM] Donkeys: RLRM's horse functions not found, donkeys show riding and fitness")
        return
    end
    local isDonkey = HorseBreedsDonkeys.isDonkey

    local addHorseInfos = AnimalHorse.addHorseInfos
    local function addInfos(animal, infos, ...)
        local first = #infos + 1
        local result = addHorseInfos(animal, infos, ...)
        if isDonkey(animal) then
            removeRows(infos, first, function(row)
                return row ~= nil and (row == animal.infoFitness or row == animal.infoRiding)
            end)
        end
        return result
    end
    AnimalHorse.addHorseInfos = addInfos

    local showHorseHudInfo = AnimalHorse.showHorseHudInfo
    local function showHudInfo(animal, box, ...)
        if not isDonkey(animal) then return showHorseHudInfo(animal, box, ...) end
        if Platform.gameplay.needHorseCleaning then
            box:addLine(g_i18n:getText("statistic_cleanliness"), string.format("%d%%", 100 - (animal.dirt or 0)))
        end
    end
    AnimalHorse.showHorseHudInfo = showHudInfo

    local addHorseDealerInfos = AnimalHorse.addDealerInfos
    local function addDealerInfos(animal, infos, ...)
        local first = #infos + 1
        local result = addHorseDealerInfos(animal, infos, ...)
        if isDonkey(animal) then
            local fitness, riding = g_i18n:getText("ui_horseFitness"), g_i18n:getText("ui_horseDailyRiding")
            removeRows(infos, first, function(row)
                return row ~= nil and (row.title == fitness or row.title == riding)
            end)
        end
        return result
    end
    AnimalHorse.addDealerInfos = addDealerInfos

    -- RLRM 1.5's details pane: the horse rows are Cleanliness (condition), Daily riding and Fitness (production)
    local addHorsePaneRows = AnimalHorse.addPaneRows
    local addPaneRows = nil
    if addHorsePaneRows ~= nil then
        addPaneRows = function(animal, condition, production, ...)
            local first = #production + 1
            local result = addHorsePaneRows(animal, condition, production, ...)
            if isDonkey(animal) then
                -- the horse's Production rows are Daily riding and Fitness only: a donkey keeps none of them
                removeRows(production, first, function() return true end)
            end
            return result
        end
        AnimalHorse.addPaneRows = addPaneRows
    end

    local getHorseSellPrice = AnimalHorse.getHorseSellPrice
    local function getSellPrice(animal, sellPrice, meatFactor, weightFactor, ...)
        if not isDonkey(animal) then return getHorseSellPrice(animal, sellPrice, meatFactor, weightFactor, ...) end
        local factor = 0.5 + 0.5 * animal:getHealthFactor() - 0.2 * AnimalHorse.getDirtFactor(animal)
        return math.max(sellPrice * meatFactor * weightFactor * factor, sellPrice * 0.05)
    end
    AnimalHorse.getHorseSellPrice = getSellPrice

    local modules = rlrm.RLAnimalTypeModules
    local horse = modules ~= nil and modules.entries ~= nil and modules.entries.HORSE or nil
    if horse ~= nil then
        horse.addInfos = addInfos
        horse.showHudInfo = showHudInfo
        horse.addDealerInfos = addDealerInfos
        if horse.getSellPrice ~= nil then horse.getSellPrice = getSellPrice end  -- RLRM 1.4's price hook
        if addPaneRows ~= nil then horse.addPaneRows = addPaneRows end
    end

    print("[HorseBreedsRLRM] Donkeys: installed (no riding or fitness for donkeys)")
end

local finalizeTypes = TypeManager.finalizeTypes
function TypeManager.finalizeTypes(self, ...)
    if self.typeName == "vehicle" then
        HorseBreedsDonkeys.install()
    end
    return finalizeTypes(self, ...)
end
