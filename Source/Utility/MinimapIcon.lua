local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type Logger
local Logger = BetterJourneys.Logger
---@type Config
local Config = BetterJourneys.Config
---@type Lockit
local Lockit = BetterJourneys.Lockit
---@type BetterJourneysAccountData

local ldbIcon = LibStub("LibDBIcon-1.0")

--#region Constants

---@type string
local ENABLED_SAVE_KEY = "minimapIconEnabled"

---@type string
local LDB_NAME = addonName .. "_LDBIcon"
--#endregion

---@class (exact) BetterJourneysMinimapIcon
---@field iconObj table
local BetterJourneysMinimapIcon = {}
BetterJourneys.MinimapIcon = BetterJourneysMinimapIcon

---@param self BetterJourneysMinimapIcon
function BetterJourneysMinimapIcon:Init()
    -- Logger:Log("[BetterJourneysMinimapIcon] Init started...")

    ---@param _ any
    ---@param buttonName string
    local function OnClick(_, buttonName)
        BetterJourneys_CompartmentOnClick(addonName, buttonName)
    end

    ---@param tooltip GameTooltip
    local function OnTooltipShow(tooltip)
        BetterJourneys_CompartmentSetTooltipContent(tooltip)
    end

    local mapIcon = LibStub("LibDataBroker-1.1"):NewDataObject(LDB_NAME, {
        type = "launcher",
        label = C_AddOns.GetAddOnMetadata(addonName, "Title"),
        icon = C_AddOns.GetAddOnMetadata(addonName, "IconTexture"),
        OnClick = OnClick,
        OnTooltipShow = OnTooltipShow
    })
    self.iconObj = mapIcon

    local db = BetterJourneysCharacterData.ldbIconData
    db.hide = not BetterJourneysAccountData.minimapIconEnabled
    ldbIcon:Register(LDB_NAME, mapIcon, db)

    do
        ---@param owner BetterJourneysMinimapIcon
        local function OnSettingChanged(owner, changedVarKey, isEnabled)
            if not (changedVarKey == ENABLED_SAVE_KEY) then
                return
            end
            -- Logger:Log("[BetterJourneysMinimapIcon] OnSettingChanged. Enabled: %s...", tostring(isEnabled))

            if isEnabled then
                ldbIcon:Show(LDB_NAME)
            else
                ldbIcon:Hide(LDB_NAME)
            end
        end

        EventRegistry:RegisterCallback(BetterJourneys.Definitions.Events.SETTING_CHANGE, OnSettingChanged, self)
    end
end
