local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type Logger
local Logger = BetterJourneys.Logger
---@type Lockit
local Lockit = BetterJourneys.Lockit

--#region Constants

---@type string
local STATIC_POPUP_ADDON_LINK_ID = "StaticPopup_BetterJourneysAddonLink"

---@type string
local ADDON_METADATA_VERSION = "Version"
--#endregion

---@class (exact) AddonSettingsFrame : AddonSettingsFrameXml
BetterJourneysSettingsFrameMixin = {}

---@param self MagicButton
---@param data Link
---@param tooltipText string
local function SetupLinkButton(self, data, tooltipText)
    self:SetTextToFit(data.name)

    self:SetScript("OnClick", function()
        StaticPopup_Show(STATIC_POPUP_ADDON_LINK_ID, data.name, nil, data.url)
    end)
    self:SetScript("OnEnter", function()
        local tooltip = GameTooltip
        tooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip_SetTitle(tooltip, tooltipText, HIGHLIGHT_FONT_COLOR)

        tooltip:Show()
    end)
    self:SetScript("OnLeave", function()
        securecall(GameTooltip.Hide, GameTooltip)
    end)
end

---@param self AddonSettingsFrame
function BetterJourneysSettingsFrameMixin:OnLoad()
    -- Logger:Log("SettingsFrame OnLoad start...")

    -- Title panel
    self.TitlePanel.Text:SetText(Lockit.UI_ADDON_NAME)
    self.TitlePanel.Version:SetText(C_AddOns.GetAddOnMetadata(addonName, ADDON_METADATA_VERSION))

    -- TODO: Enable if added
    -- Slash Commands section
    -- self.SlashCmdInfo.Text:SetText(slashCmdText)

    -- Localization section
    self.LocalizationSection.Title:SetText(Lockit.UI_SETTINGS_TRANSLATION_TITLE)
    self.LocalizationSection:Layout()

    -- Footer with links
    local defs = BetterJourneys.Definitions
    local links = self.Footer.Links
    links.Text:SetText(Lockit.UI_SETTINGS_LINKS_TITLE)
    SetupLinkButton(links.CurseForge, defs.Links.CurseForge, Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_CURSEFORGE)
    SetupLinkButton(links.Wago, defs.Links.Wago, Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WAGO)
    SetupLinkButton(links.WoWInt, defs.Links.WoWInt, Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WOWINT)
    SetupLinkButton(links.GitHub, defs.Links.GitHub, Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_GITHUB)
    links:Layout()

    for _, button in ipairs({ links.CurseForge, links.Wago, links.WoWInt, links.GitHub }) do
        BetterJourneys.UISkin:Apply("SettingsButton", button)
    end
end

---@param self AddonSettingsFrame
function BetterJourneysSettingsFrameMixin:OnShow()
    -- Logger:Log("SettingsFrame OnShow start...")
end

--- Popup frames and their edit boxes are shared with every other dialog, Blizzard's included.
--- So the popup is configured through its definition, never with `SetScript` or setters on the shared edit box:
--- they would stay on the frame for the next dialog that uses it, and taint it.
---@type table<EditBox, boolean>
local hookedEditBoxes = setmetatable({}, { __mode = "k" })

--- Close the link popup after the URL is copied with Ctrl+C. It's a post-hook that ignores every other dialog.
---@param editBox EditBox
---@param key string
local function OnLinkEditBoxKeyUp(editBox, key)
    local dialog = editBox:GetParent() --[[@as table]]
    if key == "C" and IsControlKeyDown() and dialog.which == STATIC_POPUP_ADDON_LINK_ID then
        StaticPopup_Hide(STATIC_POPUP_ADDON_LINK_ID)
    end
end

StaticPopupDialogs[STATIC_POPUP_ADDON_LINK_ID] = {
    text = Lockit.UI_SETTINGS_ADDON_LINK_POPUP_TEXT,
    button1 = _G["CLOSE"],
    OnShow = function(self, data)
        local editBox = self:GetEditBox()
        if not hookedEditBoxes[editBox] then
            hookedEditBoxes[editBox] = true
            editBox:HookScript("OnKeyUp", OnLinkEditBoxKeyUp)
        end
        editBox:SetText(data)
        editBox:HighlightText()
    end,
    EditBoxOnEscapePressed = function(editBox)
        editBox:GetParent():Hide()
    end,
    hasEditBox = true,
    maxLetters = 0,
    editBoxWidth = 350,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
}

--#region Xml annotations

---@class (exact) AddonSettingsFrameTitlePanelXml : Frame
---@field Text FontString
---@field Version FontString

---@class (exact) AddonSettingsFrameSlashCmdInfoXml : Frame
---@field Text FontString

---@class (exact) AddonSettingsFrameLocalizationElementXml : Frame
---@field FlagIcon Texture
---@field Name FontString

---@class (exact) AddonSettingsFrameLocalizationSectionXml : VerticalLayoutFrame
---@field Title FontString
---@field ruRU AddonSettingsFrameLocalizationElementXml
---@field zhCN AddonSettingsFrameLocalizationElementXml
---@field zhTW AddonSettingsFrameLocalizationElementXml

---@class (exact) AddonSettingsFrameFooterLinksXml : HorizontalLayoutFrame
---@field Text FontString
---@field CurseForge MagicButton
---@field Wago MagicButton
---@field WoWInt MagicButton
---@field GitHub MagicButton

---@class (exact) AddonSettingsFrameFooterXml : Frame
---@field Links AddonSettingsFrameFooterLinksXml

--- `BetterJourneysSettingsFrameTemplate`
---@class (exact) AddonSettingsFrameXml : Frame
---@field TitlePanel AddonSettingsFrameTitlePanelXml
---@field SlashCmdInfo AddonSettingsFrameSlashCmdInfoXml
---@field LocalizationSection AddonSettingsFrameLocalizationSectionXml
---@field Footer AddonSettingsFrameFooterXml
--#endregion
