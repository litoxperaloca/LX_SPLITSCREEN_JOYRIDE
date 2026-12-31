-- LX_SPLITSCREEN_JOYRIDE: lee el ORIGINAL de Joyride instalado
-- (media/lua/shared/JR_Shared.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_joyride_split.py: no editar a mano.
require "LXJR_Core"

return LXJR.LoadPatched("media/lua/shared/JR_Shared.lua", {
    {
        id = "aeronaves_solo_asomarse",
        count = 1,
        find = [=[
    if place == "lean" then return true end
]=],
        repl = [=[
    if place == "lean" then return true end
    if LXJR.isAircraft(vehicle) then return false end
]=],
    },
    {
        id = "aeronaves_sin_subirse_desde_el_piso",
        count = 1,
        find = [=[
    return script ~= nil and JR.option("AllowOutside", true) and JR.allSeats(script)]=],
        repl = [=[
    return script ~= nil and not LXJR.isAircraft(vehicle) and JR.option("AllowOutside", true) and JR.allSeats(script)]=],
    },
})
