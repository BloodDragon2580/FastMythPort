local myName, me = ...
local L = me.L
local ADDON_NAME, core = ...
core.ui = core.ui or {}
core.ui.MainUI = {}

local MainUI = core.ui.MainUI
local mainWindow, availableTab, unobtainedTab
local buttonsPool = core.ui.Frames.ButtonsPool()
local titlesPool = core.ui.Frames.TitlesPool()

local BTN_SPACING = 10
local SECTION_MARGIN = 20

local function buildSection(parent, section, portals, isDisabled)
    if (type(portals) ~= 'table' or #portals == 0) then
        return
    end

    local title = titlesPool.get(parent)
    title:SetPoint('TOPLEFT', parent, 'TOPLEFT', BTN_SPACING, -BTN_SPACING - parent.margin)
    title:SetText(section)

    local row = 0
    local column = 0
    for i = 1, #portals do
        if (column >= 7) then
            column = 0
            row = row + 1
        end

        local btn = core.ui.Buttons.CreatePortalSlot(parent, portals[i], isDisabled)
        btn.favorite = true
        btn:SetPoint('TOPLEFT', title, 'TOPLEFT', (core.ui.Buttons.SIZE + BTN_SPACING) * column,
                     -SECTION_MARGIN - (core.ui.Buttons.SIZE + BTN_SPACING) * row)
        column = column + 1
    end

    parent.margin = parent.margin + BTN_SPACING + SECTION_MARGIN + (core.ui.Buttons.SIZE + 2.5) * (row + 1)
end

local function isUsablePortal(portal, faction)
    return not portal.faction or portal.faction == faction
end

local function isObtainedPortal(portal)
    if (IsPlayerSpell(portal.id)) then
        return true
    end

    if (portal.alternateIds) then
        for _, spellId in ipairs(portal.alternateIds) do
            if (IsPlayerSpell(spellId)) then
                return true
            end
        end
    end

    return false
end

local function checkPortal(portal, obtainedPortals, unobtainedPortals)
    if (isObtainedPortal(portal)) then
        table.insert(obtainedPortals, portal)
    elseif (not portal.unobtainable) then
        table.insert(unobtainedPortals, portal)
    end
end

local function build(available, unobtained)
    local faction = UnitFactionGroup('player')

    for i = 1, #core.sourceOrder do
        local section = core.sourceOrder[i]
        local portals = core.FastMythPort[section] or {}
        local obtainedPortals = {}
        local unobtainedPortals = {}

        for j = 1, #portals do
            if (isUsablePortal(portals[j], faction)) then
                checkPortal(portals[j], obtainedPortals, unobtainedPortals)
            end
        end

        buildSection(available, section, obtainedPortals)
        buildSection(unobtained, section, unobtainedPortals, true)
    end

    available:SetSize(308, available.margin + BTN_SPACING)
    unobtained:SetSize(308, unobtained.margin + BTN_SPACING)
end

local function CreateMenu()
    local frame = CreateFrame('Frame', 'FastMythPort', UIParent, 'UIPanelDialogTemplate')
    frame:SetSize(340, 400)
    frame:SetPoint(core.db.position.point, nil, core.db.position.relativePoint, core.db.position.xOfs,
                   core.db.position.yOfs)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:RegisterForDrag('LeftButton')
    frame:SetScript('OnDragStart', frame.StartMoving)
    frame:SetScript('OnDragStop', frame.StopMovingOrSizing)
    frame:HookScript('OnDragStop', function(self)
        local point, _, relativePoint, xOfs, yOfs = self:GetPoint()
        core.db.position.point = point
        core.db.position.relativePoint = relativePoint
        core.db.position.xOfs = xOfs
        core.db.position.yOfs = yOfs
    end)

    frame.Title:ClearAllPoints()
    frame.Title:SetPoint('LEFT', FastMythPortTitleBG, 'LEFT', 10, 1)
    frame.Title:SetText(L["|cffd6266cFastMythPort|r"])

    local refreshBtn = CreateFrame('Button', nil, frame, 'GameMenuButtonTemplate')
    refreshBtn:SetSize(120, 20)
    refreshBtn:SetPoint('RIGHT', FastMythPortTitleBG, 'RIGHT', -15, 1)
    refreshBtn:SetText(L["refresh"])
    refreshBtn:SetNormalFontObject('GameFontNormalLarge')
    refreshBtn:SetHighlightFontObject('GameFontHighlightLarge')
    refreshBtn:SetScript('OnClick', MainUI.Refresh)

    frame.ScrollFrame = core.ui.Scrolls.SetupScrollFrame(frame, FastMythPortDialogBG)

    availableTab, unobtainedTab = core.ui.Tabs.SetTabs(frame, 2, L["Available"], L["Unobtained"])
    availableTab.ButtonsPool = buttonsPool
    unobtainedTab.ButtonsPool = buttonsPool
    build(availableTab, unobtainedTab)
    tinsert(UISpecialFrames, frame:GetName())

    frame:Hide()
    return frame
end

function MainUI:Toggle()
    mainWindow = mainWindow or CreateMenu()
    mainWindow:SetShown(not mainWindow:IsShown())
end

function MainUI:Refresh()
    if (core.Config.debug) then core:Print('Refreshing portal collection...') end
    buttonsPool.recycle()
    titlesPool.recycle()

    availableTab.margin = 0
    unobtainedTab.margin = 0

    build(availableTab, unobtainedTab)
    core.ui.Favorites:Refresh()
end
