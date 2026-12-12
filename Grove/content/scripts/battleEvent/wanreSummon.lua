local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

-- Only the original living army stack with the lowest slot invokes the hero bonus.
local function eligible(unit, side)
    local slot = unit:getSlot()
    return unit:getSide() == side and unit:isAlive()
        and not unit:isAddedInBattle() and slot >= 0 and slot < 7
end

function Script:onBattleStart(server, battle, unit)
    local side = unit:getSide()
    if not eligible(unit, side) then return end
    for _, other in ipairs(battle:getUnitsIf(function(u) return eligible(u, side) end)) do
        if other:getSlot() < unit:getSlot() then return end
    end
    local creature = LIBRARY:getCreatureByName("grove:treebeard")
    if not creature then error("Missing Grove Treebeard") end
    -- Historical ERA hexes: 38 (attacker) and 46 (defender).
    local x = side == ENUM.BattleSide.attacker and 4 or 12
    local preferred
    local hexes = battle:getAllPossibleHexes()
    for i = 1, hexes:size() do
        local hex = hexes:at(i)
        if hex:getX() == x and hex:getY() == 2 then
            preferred = hex
            break
        end
    end
    local position = battle:getAvailableHex(creature, side, preferred)
    if not position:isAvailable() or not battle:isAccessibleForNewUnit(position, creature, side) then return end
    local count = self.val
    if count <= 0 then return end
    -- Two equiprobable outcomes, not a stack-based activation chance.
    if server:rngInt(0, 1) == 1 then
        count = count + math.floor(count / 3)
    end
    server:addUnit(battle, {count = count, type = creature, side = side,
        position = position, summoned = true})
    server:refreshBattleUnits(battle)
end

return Script
