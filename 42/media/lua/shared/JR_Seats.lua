-- LX_SPLITSCREEN_JOYRIDE: lee el ORIGINAL de Joyride instalado
-- (media/lua/shared/JR_Seats.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_joyride_split.py: no editar a mano.
require "LXJR_Core"

return LXJR.LoadPatched("media/lua/shared/JR_Seats.lua", {
    {
        id = "asientos_de_afuera_visibles",
        group = "visibles",
        count = 1,
        find = [=[
{ hasRoof = true,"
]=],
        repl = [=[
{ hasRoof = true, showPassenger = true,"
]=],
    },
    {
        id = "asientos_de_la_caja_visibles",
        group = "visibles",
        count = 1,
        find = [=[
{ hasRoof = false,"
]=],
        repl = [=[
{ hasRoof = false, showPassenger = true,"
]=],
    },
})
