local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

local MARKER = "grove:moonDeflect:hit"

local function clear(server, battle, unit)
    local bonuses = unit:getBonuses({type = "GENERAL_DAMAGE_REDUCTION"}):filter(function(b)
        return b:getStacking() == MARKER
    end)
    if bonuses:size() > 0 then
        server:removeUnitBonuses(battle, unit, bonuses)
    end
end

function Script:onBeforeAttacked(server, battle, unit, other, payload)
    clear(server, battle, unit)
    if not unit:isAlive() or not other or not other:isAlive() then return end
    if not self:ownEntry(unit, payload) then return end
    local reduction = math.min(60, math.max(0, self.val or 0))
    if reduction == 0 or not server:rollAbility(battle, unit, 25) then return end
    server:addUnitBonus(battle, unit, {
        type = "GENERAL_DAMAGE_REDUCTION",
        subtype = "damageTypeAll",
        val = reduction,
        stacking = MARKER,
        hidden = true,
        duration = ENUM.BonusDuration.untilBeingAttacked,
        sourceType = ENUM.BonusSource.creatureAbility,
        sourceID = unit:getCreature():getJsonKey(),
        valueType = ENUM.BonusValueType.additiveValue
    }, true)
end

-- Also clear after interrupted attacks, e.g. if another trigger kills the attacker.
function Script:onActionFinished(server, battle, unit)
    clear(server, battle, unit)
end

return Script
