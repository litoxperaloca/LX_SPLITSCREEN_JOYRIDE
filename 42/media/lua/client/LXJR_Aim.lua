--[[
    LX_SPLITSCREEN_JOYRIDE - hacia donde se puede acertar viajando afuera.

    Para el juego, quien va en un vehiculo tira por su ventanilla: a todo blanco que no este de ese costado le pone 0 de
    acierto (CombatManager.calculateHitChanceData). Desde el techo eso anulaba los tiros hacia adelante, hacia atras y
    hacia el otro lado, aunque la bala saliera.

    Ese limite son dos valores para todo el juego, no uno por persona. Aca se abren solo para la cuenta de quien va en el
    techo o en la caja: el juego avisa quien tira justo antes de hacerla. Adentro, en la ventana y en el capo no cambia nada.
]]
require "LXJR_Ride"

LXJR.BED_FRONT = 22.5   -- grados a cada lado del frente del auto que, desde la caja, tapa la cabina

local LIMITS = { "DRIVEBY_DOT_MAXIMUM_ANGLE", "DRIVEBY_DOT_OPTIMAL_ANGLE" }
local OPEN = 1          -- el maximo: ningun angulo queda afuera ni resta acierto
local saved = nil       -- los valores del juego mientras estan abiertos

local function setOpen(on)
    if on == (saved ~= nil) then return end
    local config = getCombatConfig()
    if on then
        saved = {}
        for i, name in ipairs(LIMITS) do
            local key = CombatConfigKey[name]
            local value = config:get(key)
            -- Ya abierto sin haberlo abierto nosotros: quedo asi de una partida anterior que se corto de golpe.
            if value >= OPEN then value = key:getDefaultValue() end
            saved[i] = value
            config:set(key, OPEN)
        end
    else
        for i, name in ipairs(LIMITS) do config:set(CombatConfigKey[name], saved[i]) end
        saved = nil
    end
end

-- Por personaje y no por numero de jugador: un NPC puede tener el mismo numero que quien va en el techo.
local function isFree(player)
    local client = Joyride.Client
    local rider = client.posed[player] and client.get(player)
    if not rider then return false end
    if rider.place == "roof" then return true end
    if rider.place ~= "bed" then return false end
    -- 0 = el frente del auto. Si ya solto el stick cuando sale el tiro, vale hacia donde apuntaba.
    local d = rider.d or rider.lastD
    return d ~= nil and d > LXJR.BED_FRONT and d < 360 - LXJR.BED_FRONT
end

-- Otra version del juego puede no tener estos valores: entonces queda todo como antes.
local function supported()
    if not getCombatConfig or not CombatConfigKey then return false end
    for _, name in ipairs(LIMITS) do if not CombatConfigKey[name] then return false end end
    return true
end

if supported() then
    LXJR.hook("OnWeaponSwingHitPoint", function(owner) setOpen(isFree(owner)) end)
    -- Entre tiro y tiro, el juego usa la misma cuenta para la mira del jugador 1.
    LXJR.hook("OnTick", function()
        local first = getSpecificPlayer(0)
        setOpen(first ~= nil and first:isAiming() and isFree(first))
    end)
    Events.OnPostSave.Add(function() setOpen(false) end) -- al salir de la partida
else
    print("[LX_SPLITSCREEN_JOYRIDE] esta version del juego no deja cambiar el angulo de tiro desde un vehiculo")
end
