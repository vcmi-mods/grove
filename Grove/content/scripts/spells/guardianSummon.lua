local Base = require("spells/summon")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

-- The town bonus can still be present on a visiting hero fighting outside the walls.
function Script:applicableGeneral(mechanics, problem)
    local town = mechanics:getBattle():getDefendedTown()
    if not town or town:getFaction():getJsonKey() ~= "grove:grove"
        or mechanics:getCasterSide() ~= ENUM.BattleSide.defender
        or not mechanics:getHeroCaster() then
        problem:addGeneric(mechanics)
        return false
    end
    local hasGrail = false
    for _, building in ipairs(town:getBuildings()) do
        if building:getBuildingType() == "grail" then
            hasGrail = true
            break
        end
    end
    if not hasGrail then
        problem:addGeneric(mechanics)
        return false
    end
    return Base.applicableGeneral(self, mechanics, problem)
end

-- The original ERM uses hero Spell Power, not spell-damage modifiers.
function Script:summonedEffectValue(mechanics)
    return mechanics:getEffectPower()
end

return Script
