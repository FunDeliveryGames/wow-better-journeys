local _, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type Logger
local Logger = BetterJourneys.Logger

---@class Lockit
local Lockit = setmetatable(
    {},
    {
        __index = function(_, ...)
            Logger:Log("Key is not found in the Lockit: `%s`!", ...)
        end
    }
)
BetterJourneys.Lockit = Lockit
-- ====================== NO ADDON DATA BELOW, ONLY LOCKIT ===================================================

-- #region Lockit rules
--[[
- The default locale: enUS. It contains all the keys used by the addon.
- Other languages override existing keys with a corresponding translation.
- The main intent: all locales should follow in-game terms, tiltes, names, etc. Conditions when this rule can be broken:
--- To fit the text into UI. However, each case is considered separately to find the best solution.
--- There is another "word" widely used in a community to name something. E.g. `iLvl` is a common substitution for `Item Level` regardless of the language.
- Keys should have a prefixe to indicate a kind of a key:
--- UI
--- DATA
--- CONFIG
--- etc
- Keys may have a description to provide context where they are used if it matters.
]]
-- #endregion

-- #region DEFAULT LOCKIT (enUS)

-- Common

Lockit.UI_COMMON_MISSING_ADDON_TITLE = "Required AddOn is missing: %s" -- `%s`: name of the missing AddOn, e.g. BetterJourneys

-- Compartment (these are shown hovering over the addon in the corresponding dropdown menu)

Lockit.UI_COMPARTMENT_DESCRIPTION_LEFT_CLICK = "|cnGREEN_FONT_COLOR:Left Click|r to open the Journeys tab."
Lockit.UI_COMPARTMENT_DESCRIPTION_RIGHT_CLICK = "|cnGREEN_FONT_COLOR:Right Click|r to access AddOn Options."

-- Settings

Lockit.UI_SETTINGS_SECTION_TITLE_ACCOUNT = "Account-Wide"
Lockit.UI_SETTING_MINIMAP_ICON_NAME = "Show Minimap Icon"
Lockit.UI_SETTING_MINIMAP_ICON_TOOLTIP = "Display a minimap icon. It can be clicked to open the Journeys tab."
Lockit.UI_SETTING_UI_SKIN_NAME = "Match UI AddOn Style"
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_START = "Restyle the addon's windows and buttons to match a supported UI AddOn:"
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_SUITE_FORMAT = "   • %s" -- `%s`: name of the UI AddOn, e.g. ElvUI. Keep the leading spaces and the bullet.
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_SUITE_UNAVAILABLE_FORMAT = "%s %s." -- 1st `%s`: the suite line above, 2nd `%s`: `UI_COMMON_MISSING_ADDON_TITLE`.
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_RELOAD = "|cnHIGHLIGHT_FONT_COLOR:Important:|r Turning this setting on/off takes effect only after reloading the UI!"

Lockit.UI_SETTINGS_SECTION_TITLE_CHARACTER = "Character-Wide"

Lockit.UI_SETTING_LOGS_NAME = "Enable Debug Logs"
Lockit.UI_SETTING_LOGS_TOOLTIP = "Allows to print debug logs in the chat. Used for development and testing purposes."

Lockit.UI_SETTINGS_TRANSLATION_TITLE = "Special thanks for the translation contribution:"

-----

Lockit.UI_SETTINGS_LINKS_TITLE = "Links"
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_CURSEFORGE = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:CurseForge|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WAGO = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:Wago.io|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WOWINT = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:WoW Interface|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_GITHUB = "Click to copy the URL to the addon page on |cnNORMAL_FONT_COLOR:GitHub|r.\n\nShare feedback, request new features, or report a bug. It helps making the addon even better!"
Lockit.UI_SETTINGS_ADDON_LINK_POPUP_TEXT = "|cnGREEN_FONT_COLOR:Ctrl + C|r to copy the |cnNORMAL_FONT_COLOR:%s|r URL." -- `%s`: website name, e.g. CurseForge.
-- #endregion

-- #region Internal keys. These ARE NOT intended to be translated.

-- Shared

Lockit.UI_ADDON_NAME = "Better Journeys"

-- Debug

Lockit.DEBUG_UNEXPECTED_ENUM_ELEMENT = "Enum `%s` doesn't contain element: %s."
Lockit.DEBUG_SAVED_VARIABLE_CONFLICT = "Save table `%s` doesn't contain a key: %s!"
-- #endregion
