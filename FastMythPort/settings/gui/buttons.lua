local myName, me = ...
local L = me.L
local ADDON_NAME, core = ...
local defaultBtnSize = 45
local btnScale = 0.85
core.ui = core.ui or {}
core.ui.Buttons = {SIZE = defaultBtnSize * btnScale}

local Buttons = core.ui.Buttons

local function resolveSpellId(portal)
    if (not portal.alternateIds) then
        return portal.id
    end

    if (IsPlayerSpell(portal.id)) then
        return portal.id
    end

    for _, spellId in ipairs(portal.alternateIds) do
        if (IsPlayerSpell(spellId)) then
            return spellId
        end
    end

    -- If none is learned, show the canonical/current spell.
    return portal.id
end

local function portalContainsId(portal, id)
    if (portal.id == id) then
        return true
    end

    if (portal.alternateIds) then
        for _, alternateId in ipairs(portal.alternateIds) do
            if (alternateId == id) then
                return true
            end
        end
    end

    return false
end

local function isSamePortal(a, b)
    return portalContainsId(a, b.id) or portalContainsId(b, a.id)
end

local function generateChatLinkHandler(self, button)
    if (core.Config.debug) then print(self:GetAttribute('spellid')) end

    if (button == 'RightButton' and IsShiftKeyDown()) then
        if (not self.Link) then
            self.Link = C_Spell.GetSpellLink(self:GetAttribute('spellid'))
        end

        if (self.Link) then
            ChatEdit_InsertLink(self.Link)
        end
    end
end

local function showDescriptionHandler(self)
    GameTooltip_SetDefaultAnchor(GameTooltip, self)
    GameTooltip:ClearLines()

    local spellId = self:GetAttribute('spellid')
    GameTooltip:SetSpellByID(spellId)

    local info = C_Spell.GetSpellCooldown(spellId) or {}
    self.cd:SetCooldown(info.startTime or 0, info.duration or 0)

    GameTooltip:ClearAllPoints()
    GameTooltip:SetPoint('BOTTOMLEFT', self, 'TOPRIGHT')

    if (self.favorite) then
        GameTooltip:AddLine(' ')
        GameTooltip:AddLine(L["Ctrl + Left Click to add/remove favorite"], 0.9, 0.9, 0.9)
    end

    GameTooltip:Show()
end

local function toggleFavoritesHandler(self, button)
    if (self.isDisabled or not self.favorite) then return end

    -- Favorites toggling only via Ctrl + Left Click (prevents accidental remove while teleporting).
    if (button == 'LeftButton' and IsControlKeyDown() and not IsShiftKeyDown() and not IsAltKeyDown()) then
        local index = nil
        for i, portal in ipairs(core.favoritesDB.collection) do
            if (isSamePortal(portal, self.portal)) then
                index = i
                break
            end
        end

        if (index) then
            table.remove(core.favoritesDB.collection, index)
            core.ui.Favorites:Refresh()
        elseif (#core.favoritesDB.collection < core.favoritesDB.slots) then
            table.insert(core.favoritesDB.collection, self.portal)
            core.ui.Favorites:Refresh()
        else
            core:Print(L["You can not have more than "] .. core.favoritesDB.slots .. L[" favorites!"])
        end
    end
end

local function CreatePortalSlot(parent, portal, isDisabled)
    local btn = parent.ButtonsPool.get()
    btn:SetParent(parent)
    btn:SetScale(btnScale)

    local activeSpellId = resolveSpellId(portal)
    btn:SetAttribute('spellid', activeSpellId)

    -- InsecureActionButtonTemplate still needs the secure action attributes.
    -- 13.6 accidentally removed type=spell while stripping item/toy support,
    -- which left the buttons visible but unable to cast their portal spells.
    local actionType = isDisabled and 'none' or 'spell'
    btn:SetAttribute('type', actionType)
    btn:SetAttribute('spell', activeSpellId)

    -- Normal left/right click teleports. Modifier clicks keep their UI functions:
    -- Ctrl+Left toggles favorites and Shift+Right inserts the spell link.
    btn:SetAttribute('type1', actionType)
    btn:SetAttribute('spell1', activeSpellId)
    btn:SetAttribute('type2', actionType)
    btn:SetAttribute('spell2', activeSpellId)
    btn:SetAttribute('ctrl-type1', 'none')
    btn:SetAttribute('shift-type2', 'none')
    btn:SetAttribute('useOnKeyDown', false)
    btn:SetAttribute('checkselfcast', '1')
    btn:SetAttribute('checkfocuscast', '1')
    btn.isDisabled = isDisabled
    btn.portal = portal
    btn.Link = nil

    local spellInfo = C_Spell.GetSpellInfo(activeSpellId)
    local icon = (spellInfo and spellInfo.iconID) or C_Spell.GetSpellTexture(activeSpellId)
    btn.icon:SetTexture(icon)

    btn.cd:SetParent(btn)
    btn.cd:SetAllPoints()
    local cooldownInfo = C_Spell.GetSpellCooldown(activeSpellId) or {}
    btn.cd:SetCooldown(cooldownInfo.startTime or 0, cooldownInfo.duration or 0)

    btn:SetScript('OnEnter', showDescriptionHandler)
    btn:SetScript('OnLeave', function() GameTooltip:Hide() end)
    btn:RegisterForClicks('LeftButtonUp', 'RightButtonUp')
    if (not btn.hasScripts) then
        btn:HookScript('OnClick', generateChatLinkHandler)
        btn:HookScript('OnClick', toggleFavoritesHandler)
        btn.hasScripts = true
    end

    return btn
end

Buttons.CreatePortalSlot = CreatePortalSlot
Buttons.PortalContainsId = portalContainsId
