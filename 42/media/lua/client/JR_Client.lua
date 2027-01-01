-- LX_SPLITSCREEN_JOYRIDE: lee el ORIGINAL de Joyride instalado
-- (media/lua/client/JR_Client.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_joyride_split.py: no editar a mano.
require "LXJR_Core"
require "LXJR_Ride"
require "LXJR_Wheel"
require "LXJR_Aim"

return LXJR.LoadPatched("media/lua/client/JR_Client.lua", {
    {
        id = "cerrar_la_rueda_al_terminar",
        count = 1,
        find = [=[
local function forget(player)
]=],
        repl = [=[
local function forget(player)
    LXJR.closeWheel(player)
]=],
    },
    {
        id = "mostrar_solo_el_asiento_usado",
        group = "asientos",
        count = 1,
        find = [=[
local function showSeats(vehicle)
    local script = vehicle:getScript()
    local name = script:getFullName()
    if Client.shown[name] then return end
    local original, body = {}, ""
    for seat = 0, JR.allSeats(script) - 1 do
        original[seat] = vehicle:showPassenger(seat)
        body = body .. " passenger " .. script:getPassenger(seat):getId() .. " { showPassenger = true, }"
    end
    Client.shown[name] = original
    script:Load(script:getName(), "vehicle " .. script:getName() .. " {" .. body .. " }")
end
]=],
        repl = [=[
local function showSeats(vehicle, seat) LXJR.showSeat(Client.shown, vehicle, seat) end
]=],
    },
    {
        id = "preparar_una_vez_por_viaje",
        group = "asientos",
        count = 1,
        find = [=[
    JR.linkTwins(vehicle)
    showSeats(vehicle)
    local seat = rider.seat
]=],
        repl = [=[
    local seat, script = rider.seat, vehicle:getScript()
]=],
    },
    {
        id = "preparar_al_sentarse",
        group = "asientos",
        count = 1,
        find = [=[
    if not posed or posed.vehicle ~= vehicle or posed.seat ~= seat then
        posed = { vehicle = vehicle, seat = seat }
        Client.posed[player] = posed
    end
]=],
        repl = [=[
    if not posed or posed.vehicle ~= vehicle or posed.seat ~= seat or posed.script ~= script then
        posed = { vehicle = vehicle, seat = seat, script = script, name = script:getFullName() }
        Client.posed[player] = posed
        JR.linkTwins(vehicle)
        showSeats(vehicle, seat)
    end
]=],
    },
    {
        id = "medidas_del_auto_una_vez",
        group = "asientos",
        count = 1,
        find = [=[
    local x, y, z = JR.target(vehicle, seat, spot, rider.pose)
    if not x then return end

    local posed = Client.posed[player]
]=],
        repl = [=[
    local posed = Client.posed[player]
]=],
    },
    {
        id = "medidas_guardadas",
        group = "asientos",
        count = 1,
        find = [=[
    local anim = JR.animName(rider.place, rider.pose, JR.side(vehicle, seat), driver, weapon, direction)
]=],
        repl = [=[
    if posed.spot ~= spot or posed.pose ~= rider.pose then
        posed.spot, posed.pose, posed.side = spot, rider.pose, JR.side(vehicle, seat)
        posed.x, posed.y, posed.z = JR.target(vehicle, seat, spot, rider.pose)
        posed.named = nil
    end
    if not posed.x then return end
    local x, y, z = posed.x, posed.y, posed.z
    if not posed.named or posed.place ~= rider.place or posed.weapon ~= weapon or posed.direction ~= direction then
        posed.place, posed.weapon, posed.direction = rider.place, weapon, direction
        posed.named = JR.animName(rider.place, rider.pose, posed.side, driver, weapon, direction)
    end
    local anim = posed.named
]=],
    },
    {
        id = "lugar_permitido_cada_tanto",
        count = 1,
        find = [=[
    return seat == rider.seat and JR.placeAllowed(vehicle, seat, rider.place)
]=],
        repl = [=[
    if seat ~= rider.seat then return false end
    return not LXJR.due(rider, "allowedAt", LXJR.ALLOWED_MS) or JR.placeAllowed(vehicle, seat, rider.place)
]=],
    },
    {
        id = "ventana_cada_tanto",
        count = 1,
        find = [=[
    if rider.place ~= "lean" and rider.place ~= "sill" then return false end
]=],
        repl = [=[
    if rider.place ~= "lean" and rider.place ~= "sill" then return false end
    if not LXJR.due(rider, "windowAt", LXJR.WINDOW_MS) then return false end
]=],
    },
    {
        id = "punteria_solo_en_red",
        count = 1,
        find = [=[
    if rider.unsent and now - (rider.sentAt or 0) >= AIM_MS then
]=],
        repl = [=[
    if rider.unsent and isClient() and now - (rider.sentAt or 0) >= AIM_MS then
]=],
    },
    {
        id = "recordar_hacia_donde_apuntaba",
        count = 1,
        find = [=[
    rider.w, rider.d = w, d
]=],
        repl = [=[
    rider.w, rider.d, rider.lastD = w, d, d or rider.lastD
]=],
    },
    {
        id = "gatillo_primero_lo_barato",
        count = 1,
        find = [=[
    if not JR.freesSeat(rider.place) or JR.windowState(vehicle, rider.seat) == "open" then return end
    if not player:isAiming() or not player:isAttackButtonDown() then return end
]=],
        repl = [=[
    if not JR.freesSeat(rider.place) or not player:isAiming() or not player:isAttackButtonDown() then return end
    if JR.windowState(vehicle, rider.seat) == "open" then return end
]=],
    },
    {
        id = "stick_sin_arma_no_apunta",
        count = 1,
        find = [=[
    local rider = Client.posed[player] and player:isLocalPlayer() and Client.get(player)
]=],
        repl = [=[
    local rider = Client.posed[player] and player:isLocalPlayer() and Client.get(player)
    if rider then LXJR.keepPose(player) end
]=],
    },
    {
        id = "agarre_por_paso",
        count = 1,
        find = [=[
    local dt = (now - motion.last) / 1000
]=],
        repl = [=[
    if before == nil and now - motion.last < LXJR.MOTION_MS and now ~= motion.last then return end
    local dt = math.min(now - motion.last, LXJR.GRIP_STEP_MS) / 1000
]=],
    },
    {
        id = "ganchos_a_pedido",
        group = "reposo",
        count = 1,
        find = [=[
Events.OnPlayerUpdate.Add(beforeUpdate)
Events.OnWeaponSwingHitPoint.Add(beforeHit)
Events.OnTickEvenPaused.Add(holdAgain)
]=],
        repl = [=[
LXJR.hook("OnPlayerUpdate", beforeUpdate)
LXJR.hook("OnWeaponSwingHitPoint", beforeHit)
LXJR.hook("OnTickEvenPaused", holdAgain)
]=],
    },
    {
        id = "tick_a_pedido",
        group = "reposo",
        count = 1,
        find = [=[
Events.OnTick.Add(Client.onTick)
]=],
        repl = [=[
LXJR.hook("OnTick", Client.onTick)
LXJR.wake()
]=],
    },
    {
        id = "despertar_al_viajar",
        group = "reposo",
        count = 1,
        find = [=[
local function sendState(player, rider, mounted)
    if rider then
]=],
        repl = [=[
local function sendState(player, rider, mounted)
    if rider then
        LXJR.wake()
]=],
    },
    {
        id = "reposo",
        group = "reposo",
        count = 1,
        find = [=[
    for _ in pairs(Client.shown) do return false end
    return true
end
]=],
        repl = [=[
    for _ in pairs(Client.hidden) do return false end
    LXJR.releaseSeats(Client)
    for _ in pairs(Client.shown) do return false end
    LXJR.rest()
    return true
end
]=],
    },
    {
        id = "soltar_asientos",
        needs = "asientos",
        count = 1,
        find = [=[
    -- Players who disconnected.
]=],
        repl = [=[
    LXJR.releaseSeats(Client)
    -- Players who disconnected.
]=],
    },
    {
        id = "sincronizar_solo_en_red",
        count = 1,
        find = [=[
Events.OnTick.Add(function()
    if not syncAt then return end
]=],
        repl = [=[
LXJR.whenOnline(function()
    if not syncAt then return end
]=],
    },
})
