env.info("=== CSG FORMATION START (Repeating) ===")

local CarrierName = "CVN-73 USS George Washington"

local function ApplyFormation()
    local Carrier = GROUP:FindByName(CarrierName)
    if not Carrier then
        env.info("CSG: Carrier not found yet")
        return
    end

    local escorts = {
        {name = "DDG Astern",     x = -1852, y = 0},
        {name = "DDG Starboard",  x = 0,     y = 3704},
        {name = "DDG Port",       x = 0,     y = -3704},
        {name = "CG Ahead",       x = 1852,  y = 0},
        {name = "Replenishment",  x = -9260, y = 0}
    }

    for _, e in ipairs(escorts) do
        local g = GROUP:FindByName(e.name)
        if g then
            g:TaskEscort(Carrier, e.x, e.y, 0)
            env.info("CSG: Escort set on " .. e.name)
        else
            env.info("CSG: Group not found -> " .. e.name)
        end
    end
end

-- Run once after a short delay, then repeat every 30 seconds
SCHEDULER:New(nil, ApplyFormation, {}, 5, 30)

env.info("=== CSG FORMATION SCRIPT LOADED ===")
