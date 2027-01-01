--[[
    LX_SPLITSCREEN_JOYRIDE - nucleo (global LXJR)

    Los archivos de este mod que viven en la MISMA ruta que uno de Joyride (JR_*.lua) leen el ORIGINAL instalado,
    le aplican reemplazos literales verificados y lo ejecutan en memoria (LXJR_Patch). Nada del autor se
    redistribuye ni se pisa en disco.

    Aca va lo que usan cliente y servidor. LXJR_Ride (cliente) decide cuando trabaja el mod y que se dibuja;
    LXJR_Wheel (cliente), la rueda con mando; LXJR_Aim (cliente), hacia donde se puede acertar desde afuera.
]]

LXJR = LXJR or {}

require("LXJR_Patch").install(LXJR, require("LXJR_Target"), "LoadPatched")

-- Helicopteros: el original dejaba subirse al techo o al capo y saltar en pleno vuelo, porque su rueda no pasa por
-- la salida normal, que es la que cuidan esos mods. Asomarse por la ventana se puede igual: de ahi no se cae nadie.
local aircraft = {}   -- nombre del script -> true / false

function LXJR.isAircraft(vehicle)
    local name = vehicle:getScriptName()
    if aircraft[name] == nil then
        aircraft[name] = string.find(string.lower(name), "heli", 1, true) ~= nil
        for _, fleet in pairs({ UH60BH, AH64AP, MH6LB, EC135, OH58KW }) do -- Heli Pack: uno por aparato
            if fleet.SCRIPT == name then aircraft[name] = true end
        end
    end
    return aircraft[name]
end
