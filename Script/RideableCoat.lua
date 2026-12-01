-- =============================================================================
-- RideableCoat.lua  -  RLRM Horse Breeds Pack
-- A ridden horse wears the same coat and hair as it does in the paddock.
--
-- Each breed's horses are born in one of a few coats (models/horse/animals.xml, its size's slot + the breed's
-- <textureIndexes> in animals.xml), and RLRM keeps the coat each horse got (animal.variation: saved,
-- and synced to clients with the husbandry animals). But the base game's Rideable.setCluster always shows
-- the visual's FIRST variation, so a grey Irish Draught would turn into the breed's first coat as soon as
-- you ride it. Here:
--   * Rideable.setCluster: after the base, set the atlas tile of the horse's own variation
--   * Rideable.onWriteStream / onReadStream: one extra byte, the variation, so MP clients show it too
--     (the rideable's cluster reaches clients in the base horse-cluster layout, which has no variation)
-- A breed with one coat (or any base-game horse) has a single variation and is left to the base game.
-- The hair (Script/HairStyles.lua) goes the same way: setCluster shows the horse's styles on the server,
-- and four more bytes after the variation (mane, forelock, tail, feathers) carry them to clients, whose
-- cluster has no RLRM identity to pick them from. The horse's build and a stallion's neck (Script/BodyShape.lua)
-- go the same way: six more bytes; then the horse's identity (two strings), from which a client picks its white
-- markings and coat pattern (Script/Markings.lua) as the server does.
--
-- Installed just before the vehicle types are finalized (TypeManager.finalizeTypes, the way Giants' own
-- Precision Farming adds to vehicle types): every mod is sourced by then - this pack's name sorts before
-- RLRM's, and RLRM replaces Rideable.onWriteStream when it is sourced - and the types have not yet copied
-- Rideable.setCluster into their function tables.
-- =============================================================================

HorseBreedsRideableCoat = {
    installed = false,
}

--- The texture variations a horse's visual offers (the breed's coats), or nil.
local function getVariations(cluster)
    if cluster == nil or cluster.getSubTypeIndex == nil or cluster.getAge == nil then return nil end
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil then return nil end

    local visual = animalSystem:getVisualByAge(cluster:getSubTypeIndex(), cluster:getAge())
    if visual == nil or visual.visualAnimal == nil then return nil end

    return visual.visualAnimal.variations
end

--- Show the rideable's horse in its own coat (its RLRM variation), if its breed has more than one.
function HorseBreedsRideableCoat.apply(rideable)
    local spec = rideable.spec_rideable
    if spec == nil or spec.meshNode == nil or spec.cluster == nil then return end

    local variations = getVariations(spec.cluster)
    if variations == nil or #variations <= 1 then return end

    local index = spec.cluster.variation
    if index == nil or index < 1 or index > #variations then return end

    local variation = variations[index]
    I3DUtil.setShaderParameterRec(spec.meshNode, "atlasInvSizeAndOffsetUV", nil, nil,
        variation.tileUIndex / variation.numTilesU, variation.tileVIndex / variation.numTilesV)
end

--- Server -> client: the horse's variation after the base stream (0 = none).
function HorseBreedsRideableCoat.onWriteStream(rideable, streamId, connection)
    local spec = rideable.spec_rideable
    local variation = 0
    if spec ~= nil and spec.cluster ~= nil and spec.cluster.variation ~= nil then
        variation = math.clamp(math.floor(spec.cluster.variation), 0, 255)
    end
    streamWriteUInt8(streamId, variation)
    HorseBreedsHair.writeRideableStream(rideable, streamId)
    HorseBreedsBody.writeRideableStream(rideable, streamId)
end

function HorseBreedsRideableCoat.onReadStream(rideable, streamId, connection)
    local variation = streamReadUInt8(streamId)
    local spec = rideable.spec_rideable
    if variation > 0 and spec ~= nil and spec.cluster ~= nil then
        spec.cluster.variation = variation
        HorseBreedsRideableCoat.apply(rideable)
    end
    HorseBreedsHair.readRideableStream(rideable, streamId)
    HorseBreedsBody.readRideableStream(rideable, streamId)
end

--- After Rideable.setCluster: the horse's coat, and (on the server) its hair, build and a stallion's neck.
function HorseBreedsRideableCoat.onSetCluster(rideable, ...)
    HorseBreedsRideableCoat.apply(rideable)
    HorseBreedsHair.applyRideable(rideable)
    HorseBreedsBody.applyRideable(rideable)
end

function HorseBreedsRideableCoat.install()
    if HorseBreedsRideableCoat.installed then return end
    HorseBreedsRideableCoat.installed = true

    if Rideable == nil or Rideable.setCluster == nil then
        Logging.warning("[HorseBreedsRLRM] RideableCoat: Rideable not found, ridden horses keep the base coat")
        return
    end

    Rideable.setCluster = Utils.appendedFunction(Rideable.setCluster, HorseBreedsRideableCoat.onSetCluster)
    Rideable.onWriteStream = Utils.appendedFunction(Rideable.onWriteStream, HorseBreedsRideableCoat.onWriteStream)
    Rideable.onReadStream = Utils.appendedFunction(Rideable.onReadStream, HorseBreedsRideableCoat.onReadStream)
    print("[HorseBreedsRLRM] RideableCoat: installed")
end

local finalizeTypes = TypeManager.finalizeTypes
function TypeManager.finalizeTypes(self, ...)
    if self.typeName == "vehicle" then
        HorseBreedsRideableCoat.install()
    end
    return finalizeTypes(self, ...)
end
