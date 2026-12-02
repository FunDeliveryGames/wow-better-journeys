local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type Logger
local Logger = BetterJourneys.Logger
---@type Lockit
local Lockit = BetterJourneys.Lockit
---@type Config
local Config = BetterJourneys.Config
---@type Definitions
local Definitions = BetterJourneys.Definitions

--#region Constants

---@type string
local SETTING_PREFIX = tostring(addonName) .. "_"

---@type string
local ADDON_TITLE_ICON_SEQUENCE = ""
--#endregion

--- Class for managing addon settings.
---@class (exact) BetterJourneysSettings
---@field rootCategory table
---@field optionsCategory table
local AddonSettings = {}
BetterJourneys.AddonSettings = AddonSettings

--#region Addon Compartment

---@param tooltip GameTooltip
function BetterJourneys_CompartmentSetTooltipContent(tooltip)
    GameTooltip_SetTitle(tooltip, Lockit.UI_ADDON_NAME, nil, true)
    GameTooltip_AddBlankLineToTooltip(tooltip)

    if InCombatLockdown() then
        GameTooltip_AddErrorLine(tooltip, _G["ERR_AFFECTING_COMBAT"], true)
    else
        -- GameTooltip_AddNormalLine(tooltip, Lockit.UI_COMPARTMENT_DESCRIPTION_LEFT_CLICK, true)
        GameTooltip_AddNormalLine(tooltip, Lockit.UI_COMPARTMENT_DESCRIPTION_RIGHT_CLICK, true)
    end
end

function BetterJourneys_CompartmentOpenJourneys()
    local name = BetterJourneys.Definitions.DependencyAddonName.encounterJournal
    if not C_AddOns.IsAddOnLoaded(name) then
        C_AddOns.LoadAddOn(name)
    end

    ShowUIPanel(EncounterJournal)
end

--- Used in `TOC` file for [AddonCompartmentFuncOnEnter](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFuncOnEnter).
---@param addonName string
---@param menuButtonFrame table
function BetterJourneys_CompartmentOnEnter(addonName, menuButtonFrame)
    local tooltip = GameTooltip

    tooltip:SetOwner(menuButtonFrame, "ANCHOR_NONE")
    tooltip:SetPoint("TOPRIGHT", menuButtonFrame, "TOPLEFT")
    BetterJourneys_CompartmentSetTooltipContent(tooltip)

    tooltip:Show()
end

--- Used in `TOC` file for [AddonCompartmentFuncOnLeave](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFuncOnLeave).
---@param addonName string
---@param menuButtonFrame table
function BetterJourneys_CompartmentOnLeave(addonName, menuButtonFrame)
    securecall(GameTooltip.Hide, GameTooltip)
end

--- Used in `TOC` file for [AddonCompartmentFunc](https://warcraft.wiki.gg/wiki/TOC_format#AddonCompartmentFunc).
---@param addonName string
---@param buttonName string
function BetterJourneys_CompartmentOnClick(addonName, buttonName)
    if InCombatLockdown() then
        return
    end

    if buttonName == Definitions.ButtonAlias.leftClick then
        -- TODO: find out how to open Journeys tab if Encounter Journal was closed on another tab.
        -- BetterJourneys_CompartmentOpenJourneys()
    elseif buttonName == Definitions.ButtonAlias.rightClick then
        if not (Settings and Settings.OpenToCategory) then
            return
        end

        Settings.OpenToCategory(AddonSettings.rootCategory:GetID())
    end
end

--#endregion

--#region SavedVariables

--- Add new keys to the existing save.
---@param self BetterJourneysSettings
---@param saveTbl table
---@param sourceTbl BetterJourneysAccountData|BetterJourneysCharacterData
function AddonSettings:AddNewKeysToSave(saveTbl, sourceTbl)
    for key, value in pairs(sourceTbl) do
        if saveTbl[key] == nil then
            saveTbl[key] = value
        end
    end
end

--- Clear retired or renamed keys from the save.
---@param self BetterJourneysSettings
---@param saveTbl table
---@param sourceTbl BetterJourneysAccountData|BetterJourneysCharacterData
function AddonSettings:RemoveRetiredKeys(saveTbl, sourceTbl)
    for key, value in pairs(saveTbl) do
        if sourceTbl[key] == nil then
            saveTbl[key] = nil
        end
    end
end

--- Init [SavedVariables](https://warcraft.wiki.gg/wiki/TOC_format#SavedVariables). The [default config](lua://BetterJourneysAccountData) is used to either init them (e.g. the 1st addon load) or populate with missing fields (e.g. after addon update).
---@param self BetterJourneysSettings
function AddonSettings:ProcessAccountSave()
    -- BetterJourneys.Logger:Log("[BetterJourneysSettings] Init AccountSave...")

    if not BetterJourneysAccountData then
        -- No Account save. Create a fresh one.
        ---@type BetterJourneysAccountData
        BetterJourneysAccountData = CopyTable(Config.DEFAULT_ACCOUNT_DATA)
    else
        self:AddNewKeysToSave(BetterJourneysAccountData, Config.DEFAULT_ACCOUNT_DATA)
        self:RemoveRetiredKeys(BetterJourneysAccountData, Config.DEFAULT_ACCOUNT_DATA)

        -- Reset Tracking Type to the default if the addon selected in the save is not available.
        if (BetterJourneysAccountData.trackingType == Definitions.WaypointTrackingType.tomtom and not BetterJourneys.Variables.tomTomAvailable)
            or (BetterJourneysAccountData.trackingType == Definitions.WaypointTrackingType.mpe and not BetterJourneys.Variables.mpeAvailable)
        then
            BetterJourneysAccountData.trackingType = Definitions.WaypointTrackingType.superTrack
        end
    end
end

--- Init [SavedVariablesPerCharacter](https://warcraft.wiki.gg/wiki/TOC_format#SavedVariablesPerCharacter). The [default config](lua://BetterJourneysCharacterData) is used to either init them (e.g. the 1st addon load) or populate with missing fields (e.g. after addon update).
---@param self BetterJourneysSettings
function AddonSettings:ProcessCharacterSave()
    -- BetterJourneys.Logger:Log("[BetterJourneysSettings] Init CharacterSave...")

    if not BetterJourneysCharacterData then
        -- No Character save. Create a fresh one.
        ---@type BetterJourneysCharacterData
        BetterJourneysCharacterData = CopyTable(Config.DEFAULT_CHARACTER_DATA)
    else
        self:AddNewKeysToSave(BetterJourneysCharacterData, Config.DEFAULT_CHARACTER_DATA)
        self:RemoveRetiredKeys(BetterJourneysCharacterData, Config.DEFAULT_CHARACTER_DATA)
    end
end

--#endregion

--- This callback will be invoked whenever any setting is modified.
local function OnSettingChanged(setting, value)
    -- Logger:Log("[BetterJourneysSettings] OnChanged detected...")

    local variableName = gsub(setting:GetVariable(), SETTING_PREFIX, "")

    -- Logger:Log("[BetterJourneysSettings] Changed var `%s` with value: %s", variableName, tostring(value))
    EventRegistry:TriggerEvent(Definitions.Events.SETTING_CHANGE, variableName, value)
end

--- Create and register an addon Setting.
---@param self BetterJourneysSettings
---@param category table
---@param varKey string
---@param varTbl BetterJourneysAccountData|BetterJourneysCharacterData
---@param defaultValue any
---@param displayText string
---@param onChangedCallback function
---@return table|nil
function AddonSettings:RegisterSetting(category, varKey, varTbl, defaultValue, displayText, onChangedCallback)
    if varTbl[varKey] == nil then
        Logger:Log(Lockit.DEBUG_SAVED_VARIABLE_CONFLICT, varTbl, varKey)
        return nil
    end

    local setting = Settings.RegisterAddOnSetting(
        category, SETTING_PREFIX .. varKey,
        varKey, varTbl,
        type(defaultValue), displayText, defaultValue)
    setting:SetValueChangedCallback(onChangedCallback)

    return setting
end

--- Accound-wide settings.
---@param self BetterJourneysSettings
---@param category table
---@param layout table
function AddonSettings:RegisterAccountSettings(category, layout)
    ---@type BetterJourneysAccountData
    local savedVarTbl = BetterJourneysAccountData

    --- Section header
    layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(Lockit.UI_SETTINGS_SECTION_TITLE_ACCOUNT))

    -- Minimap Icon
    do
        local savedVarKey = "minimapIconEnabled"

        local setting = self:RegisterSetting(category, savedVarKey, savedVarTbl,
            Config.DEFAULT_ACCOUNT_DATA.minimapIconEnabled,
            Lockit.UI_SETTING_MINIMAP_ICON_NAME, OnSettingChanged)

        local tooltip = Lockit.UI_SETTING_MINIMAP_ICON_TOOLTIP
        Settings.CreateCheckbox(category, setting, tooltip)
    end

    -- UI AddOns skin
    do
        local savedVarKey = "uiSkinEnabled"

        local setting = self:RegisterSetting(category, savedVarKey, savedVarTbl,
            Config.DEFAULT_ACCOUNT_DATA.uiSkinEnabled,
            Lockit.UI_SETTING_UI_SKIN_NAME, OnSettingChanged)

        ---@param name string
        ---@param isAvailable boolean
        local function SuiteLine(name, isAvailable)
            local line = format(Lockit.UI_SETTING_UI_SKIN_TOOLTIP_SUITE_FORMAT, name)
            if isAvailable then
                return _G["NORMAL_FONT_COLOR"]:WrapTextInColorCode(line)
            end

            local unavailableLine = format(Lockit.UI_COMMON_MISSING_ADDON_TITLE, name)
            return format(Lockit.UI_SETTING_WAYPOINT_TRACKING_TYPE_TOOLTIP_TOMTOM_UNAVAILABLE_FORMAT,
                _G["DISABLED_FONT_COLOR"]:WrapTextInColorCode(line),
                _G["WARNING_FONT_COLOR"]:WrapTextInColorCode(unavailableLine))
        end

        local function tooltip()
            local variables = BetterJourneys.Variables

            return string.join("\n",
                Lockit.UI_SETTING_UI_SKIN_TOOLTIP_START,
                SuiteLine(Definitions.DependencyAddonName.elvui, variables.elvUIAvailable),
                SuiteLine(Definitions.DependencyAddonName.ellesmereui, variables.ellesmereUIAvailable),
                "",
                Lockit.UI_SETTING_UI_SKIN_TOOLTIP_RELOAD)
        end

        -- The setting applies on reload.
        local function ReloadUI()
            C_UI.Reload()
        end

        local initializer = CreateSettingsCheckboxWithButtonInitializer(setting,
            _G["RELOADUI"], ReloadUI, nil, false, tooltip)
        layout:AddInitializer(initializer)
    end
end

--- Character-wide settings.
---@param self BetterJourneysSettings
---@param category table
---@param layout table
function AddonSettings:RegisterCharacterSettings(category, layout)
    ---@type BetterJourneysCharacterData
    local savedVarTbl = BetterJourneysCharacterData

    --- Section header
    layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(Lockit.UI_SETTINGS_SECTION_TITLE_CHARACTER))
end

--- Character-wide settings.
---@param self BetterJourneysSettings
---@param category table
---@param layout table
function AddonSettings:RegisterDebugSettings(category, layout)
    ---@type BetterJourneysAccountData
    local savedVarTbl = BetterJourneysAccountData

    --- Section header
    layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(_G["BINDING_HEADER_DEBUG"]))

    do
        local savedVarKey = "logsEnabled"

        local setting = self:RegisterSetting(category, savedVarKey, savedVarTbl,
            Config.DEFAULT_ACCOUNT_DATA.logsEnabled,
            Lockit.UI_SETTING_LOGS_NAME, OnSettingChanged)

        local tooltip = Lockit.UI_SETTING_LOGS_TOOLTIP
        Settings.CreateCheckbox(category, setting, tooltip)
    end
end

---@param self BetterJourneysSettings
function AddonSettings:Init()
    -- Logger:Log("[BetterJourneysSettings] Start init...")

    do
        local settingsFrame = CreateFrame("Frame", "$parent.BetterJourneysSettings", nil,
            "BetterJourneysSettingsFrameTemplate")
        local name = string.format("%s %s", Lockit.UI_ADDON_NAME, ADDON_TITLE_ICON_SEQUENCE)
        local root, _ = Settings.RegisterCanvasLayoutCategory(settingsFrame, name)
        Settings.RegisterAddOnCategory(root)
        self.rootCategory = root
    end

    do
        local options, layout = Settings.RegisterVerticalLayoutSubcategory(self.rootCategory, _G["OPTIONS"])
        self.optionsCategory = options

        self:RegisterAccountSettings(options, layout)
        self:RegisterCharacterSettings(options, layout)
        self:RegisterDebugSettings(options, layout)

        Settings.RegisterAddOnCategory(options)
    end
end
