--[[
    LX_SPLITSCREEN_JOYRIDE - cuando trabaja Joyride y que recalcula.

    El original se engancha a cuatro eventos por cuadro al cargar y, despues del primer viaje, no descansa mas. Aca
    esos ganchos se ponen cuando alguien sale del auto y se sacan cuando ya no queda nada que cuidar.
]]
require "LXJR_Core"

LXJR.ALLOWED_MS = 500    -- cada cuanto se revisa si el lugar sigue permitido (opcion del servidor, lona de la caja)
LXJR.WINDOW_MS = 200     -- cada cuanto se mira si cerraron la ventana; el original espera medio segundo antes de actuar
LXJR.MOTION_MS = 45      -- cada cuanto se mide la fuerza: a 30 fps, un cuadro si y uno no
LXJR.GRIP_STEP_MS = 100  -- un tiron de la PC no puede gastar mas agarre que esto de una sola vez

-- =====================================================================
-- Despierto y en reposo
-- =====================================================================

local START_MS, RETRY_MS = 5000, 1000
local hooks, awake, awakeUntil = {}, false, 0

function LXJR.hook(event, fn) hooks[#hooks + 1] = { event = event, fn = fn } end

function LXJR.isAwake() return awake end

function LXJR.wake()
    awakeUntil = getTimestampMs() + START_MS
    if awake or #hooks == 0 then return end
    awake = true
    for _, h in ipairs(hooks) do Events[h.event].Add(h.fn) end
end

-- Alguien quedo en un asiento escondido sin estar viajando (una partida guardada arriba del techo): el original lo
-- acomoda adentro en uno o dos segundos, pero para eso tiene que seguir despierto.
local function anyStranded()
    for i = 0, getNumActivePlayers() - 1 do
        local player = getSpecificPlayer(i)
        local vehicle = player and player:getVehicle()
        if vehicle and vehicle:getScript() and Joyride.isTwin(vehicle, vehicle:getSeat(player)) then return true end
    end
    return false
end

-- Lo llama el original cuando no queda nadie afuera ni nada por deshacer. En red siempre puede llegar otro jugador.
function LXJR.rest()
    if not awake or isClient() then return end
    local now = getTimestampMs()
    if now < awakeUntil then return end
    if anyStranded() then
        awakeUntil = now + RETRY_MS
        return
    end
    awake = false
    for _, h in ipairs(hooks) do Events[h.event].Remove(h.fn) end
end

function LXJR.whenOnline(fn)
    Events.OnGameStart.Add(function() if isClient() then Events.OnTick.Add(fn) end end)
end

Events.OnGameStart.Add(LXJR.wake)
Events.OnCreatePlayer.Add(LXJR.wake)

-- true cada ms milisegundos, y la primera vez.
function LXJR.due(rider, key, ms)
    local now = getTimestampMs()
    if rider[key] and now < rider[key] then return false end
    rider[key] = now + ms
    return true
end

-- =====================================================================
-- Que asientos se dibujan
-- =====================================================================

-- El juego decide por modelo de auto y por asiento si se ve a quien va sentado. El original prendia todos los asientos
-- del modelo para siempre y despues escondia a los jugadores uno por uno; a un NPC sentado no lo escondia nadie. Los
-- asientos de afuera ya nacen visibles (parche de JR_Seats); de los de adentro se prende solo el que usa alguien
-- asomado, y se apaga cuando nadie mas lo usa.
local scripts = {}

local function setShown(script, seat, on)
    local name = script:getName()
    script:Load(name, "vehicle " .. name .. " { passenger " .. script:getPassenger(seat):getId()
        .. " { showPassenger = " .. tostring(on) .. ", } }")
end

-- shown: tipo de auto -> { [asiento] = false }, lo que mira el original para esconder a los pasajeros comunes.
function LXJR.showSeat(shown, vehicle, seat)
    if vehicle:showPassenger(seat) then return end
    local script = vehicle:getScript()
    local name = script:getFullName()
    scripts[name] = script
    shown[name] = shown[name] or {}
    shown[name][seat] = false
    setShown(script, seat, true)
end

local function inUse(posed, name, seat)
    for _, p in pairs(posed) do
        if p.name == name and p.seat == seat then return true end
    end
    return false
end

function LXJR.releaseSeats(client)
    local free = nil
    for name, seats in pairs(client.shown) do
        for seat in pairs(seats) do
            if scripts[name] and not inUse(client.posed, name, seat) then
                free = free or {}
                free[#free + 1] = { name = name, seat = seat }
            end
        end
    end
    if not free then return end
    for _, f in ipairs(free) do
        client.shown[f.name][f.seat] = nil
        setShown(scripts[f.name], f.seat, false)
    end
    for _, f in ipairs(free) do
        local seats, left = client.shown[f.name], false
        for _ in pairs(seats or {}) do left = true end
        if seats and not left then client.shown[f.name] = nil end
    end
end

-- =====================================================================
-- Stick derecho
-- =====================================================================

-- En un vehiculo, para el juego apuntar con mando es mover el stick derecho, haya o no un arma en la mano. Al que va
-- afuera eso le cortaba el baile o la pose, y al conductor asomado lo hacia desaparecer. Sin arma se ignora el stick,
-- salvo con RB, que es como se corre la camara.
function LXJR.keepPose(player)
    local pad = player:getJoypadBind()
    if pad == -1 or isJoypadRBPressed(pad) then return end
    local item = player:getPrimaryHandItem()
    if item and instanceof(item, "HandWeapon") then return end
    player:setJoypadIgnoreAimUntilCentered(true)
end
