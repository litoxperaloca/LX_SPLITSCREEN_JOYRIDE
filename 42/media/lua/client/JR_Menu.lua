-- LX_SPLITSCREEN_JOYRIDE: lee el ORIGINAL de Joyride instalado
-- (media/lua/client/JR_Menu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_joyride_split.py: no editar a mano.
require "LXJR_Core"
require "LXJR_Wheel"

return LXJR.LoadPatched("media/lua/client/JR_Menu.lua", {
    {
        id = "ayuda_de_botones",
        count = 1,
        find = [=[
        player:setJoypadIgnoreAimUntilCentered(true)
    end
end
]=],
        repl = [=[
        player:setJoypadIgnoreAimUntilCentered(true)
        LXJR.wheelOpened(player, menu)
    end
end
]=],
    },
    {
        id = "un_solo_lugar_va_directo",
        count = 1,
        find = [=[
    local rider = JR.Client.get(player)
    show(player, function(menu)
        if not rider then
]=],
        repl = [=[
    local rider = JR.Client.get(player)
    local only = not rider and LXJR.onlyPlace(player)
    if only then return Menu.go(player, only) end
    show(player, function(menu)
        if not rider then
]=],
    },
    {
        id = "volver_al_menu_del_auto",
        group = "directa",
        count = 1,
        find = [=[
            menu:addSlice(getText("IGUI_Joyride_JumpOff"), getTexture("media/ui/vehicles/vehicle_exit.png"), Menu.jump, player)
        end
]=],
        repl = [=[
            menu:addSlice(getText("IGUI_Joyride_JumpOff"), getTexture("media/ui/vehicles/vehicle_exit.png"), Menu.jump, player)
        end
        LXJR.addVehicleSlice(player, menu)
]=],
    },
    {
        id = "rueda_directa_afuera",
        group = "directa",
        count = 1,
        find = [=[
    Menu.vanillaShow(player)
    if paused or not player:getVehicle() then return end
]=],
        repl = [=[
    if not paused and LXJR.rideWheel(player) then return end
    Menu.vanillaShow(player)
    if paused or not player:getVehicle() then return end
]=],
    },
})
