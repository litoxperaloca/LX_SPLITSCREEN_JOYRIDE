--[[
    LX_SPLITSCREEN_JOYRIDE - la rueda de Joyride con mando, cada una en la mitad de su jugador.

    Igual que los submenus de gestos del juego: la primera rueda se abre manteniendo la cruceta arriba y se elige al
    soltarla; en las siguientes se elige apretando y soltando la cruceta otra vez, y B cierra.
]]
require "LXJR_Core"
require "ISUI/ISUIElement"
require "ISUI/ISRadialMenu"

local function hasPad(num) return JoypadState.players[num + 1] ~= nil end

-- =====================================================================
-- Ayuda de botones debajo de la rueda
-- =====================================================================

local PAD, GAP = 8, 6

local function drawHint(self)
    if not self.menu:isReallyVisible() or self.menu.slices ~= self.slices then
        self:removeFromUIManager()
        return
    end
    self:drawRect(0, 0, self.width, self.height, 0.75, 0.1, 0.1, 0.1)
    for i, line in ipairs(self.lines) do
        self:drawTextCentre(line, self.width / 2, PAD / 2 + (i - 1) * self.lineHeight, 0.9, 0.9, 0.9, 1, UIFont.Small)
    end
end

-- En una sola linea si entra en la mitad del jugador; si no, una indicacion por linea.
local function layout(num)
    local parts = { getText("UI_LXJR_hint_choose"), getText("UI_LXJR_hint_accept"), getText("UI_LXJR_hint_close") }
    local whole = table.concat(parts, "     ")
    local manager, most = getTextManager(), getPlayerScreenWidth(num) - 2 * PAD
    local width = manager:MeasureStringX(UIFont.Small, whole) + 2 * PAD
    if width <= most then return { whole }, width end
    width = 0
    for _, part in ipairs(parts) do width = math.max(width, manager:MeasureStringX(UIFont.Small, part) + 2 * PAD) end
    return parts, math.min(width, most)
end

local hints = {}
local function showHint(num, menu)
    if hints[num] then hints[num]:removeFromUIManager() end
    local lines, width = layout(num)
    local lineHeight = getTextManager():getFontHeight(UIFont.Small)
    local height = #lines * lineHeight + PAD
    local left, top = getPlayerScreenLeft(num), getPlayerScreenTop(num)
    local y = math.min(menu:getY() + menu:getHeight() + GAP, top + getPlayerScreenHeight(num) - height)
    local hint = ISUIElement:new(left + (getPlayerScreenWidth(num) - width) / 2, y, width, height)
    hint.menu, hint.slices, hint.lines, hint.lineHeight = menu, menu.slices, lines, lineHeight
    hint.prerender = drawHint
    hint:initialise()
    hint:addToUIManager()
    hints[num] = hint
end

-- =====================================================================
-- Abrir y cerrar
-- =====================================================================

-- La rueda es una sola por jugador y la usan todos los menus: es la nuestra mientras tenga las mismas porciones.
local opened = {}

function LXJR.wheelOpened(player, menu)
    local num = player:getPlayerNum()
    opened[num] = menu.slices
    showHint(num, menu)
end

-- Termino el viaje (se cayo, murio, volvio adentro): una rueda que quedo abierta le sacaba el mando de las manos.
function LXJR.closeWheel(player)
    local num = player:getPlayerNum()
    local slices = opened[num]
    opened[num] = nil
    if not slices or not hasPad(num) then return end
    local menu = getPlayerRadialMenu(num)
    if menu.slices ~= slices or not menu:isReallyVisible() then return end
    menu:undisplay()
    if getJoypadFocus(num) == menu then setJoypadFocus(num, nil) end
end

-- =====================================================================
-- Menos ruedas
-- =====================================================================

local asked = {}   -- jugador que pidio el menu del auto desde afuera

-- Estando afuera, la cruceta abre directo la rueda de Joyride: cambiar de pose llevaba tres ruedas.
function LXJR.rideWheel(player)
    local num = player:getPlayerNum()
    if asked[num] or not hasPad(num) or not player:getVehicle() or not Joyride.Client.get(player) then return false end
    if getPlayerRadialMenu(num):isReallyVisible() then return false end
    Joyride.Menu.open(player)
    return true
end

local function vehicleWheel(player)
    local num = player:getPlayerNum()
    asked[num] = true
    local ok, err = pcall(ISVehicleMenu.showRadialMenu, player)
    asked[num] = nil
    if not ok then error(err) end
    -- Recien abierta todavia no cuenta como visible: se mira quien tiene el mando.
    local menu = getPlayerRadialMenu(num)
    if getJoypadFocus(num) == menu then LXJR.wheelOpened(player, menu) end
end

function LXJR.addVehicleSlice(player, menu)
    if not hasPad(player:getPlayerNum()) then return end
    menu:addSlice(getText("UI_LXJR_vehicle"), getTexture("media/ui/vehicles/vehicle_repair.png"), vehicleWheel, player)
end

-- Con un solo lugar posible (el conductor, un helicoptero, o el servidor no deja salir) no hace falta otra rueda.
-- Sin ventana tampoco: Joyride avisa sobre el personaje.
function LXJR.onlyPlace(player)
    if not hasPad(player:getPlayerNum()) then return nil end
    local JR, vehicle = Joyride, player:getVehicle()
    local seat = vehicle:getSeat(player)
    if not JR.windowState(vehicle, seat) then return "lean" end
    local only, count = nil, 0
    for _, place in ipairs(JR.PLACES) do
        if JR.placeAllowed(vehicle, seat, place) then only, count = place, count + 1 end
    end
    return count == 1 and only or nil
end
