if GetLocale() ~= "ruRU" then return end -- Russian

local _, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type Logger
local Logger = BetterJourneys.Logger
---@type Lockit
local Lockit = BetterJourneys.Lockit
-- ====================== NO ADDON DATA BELOW, ONLY LOCKIT ===================================================

-- Общие

Lockit.UI_COMMON_MISSING_ADDON_TITLE = "Отсутствует необходимый аддон: %s" -- `%s`: Имя аддона. Например, BetterJourneys

-- Отделение для аддонов
Lockit.UI_COMPARTMENT_DESCRIPTION_LEFT_CLICK = "|cnGREEN_FONT_COLOR:Left Click|r to open the Journeys tab."
Lockit.UI_COMPARTMENT_DESCRIPTION_RIGHT_CLICK = "|cnGREEN_FONT_COLOR:ПКМ|r - изменить параметры."

-- Настройки
Lockit.UI_SETTINGS_SECTION_TITLE_ACCOUNT = "Параметры аккаунта"
Lockit.UI_SETTING_MINIMAP_ICON_NAME = "Показывать иконку на миникарте"
Lockit.UI_SETTING_MINIMAP_ICON_TOOLTIP = "Display a minimap icon. It can be clicked to open the Journeys tab."
Lockit.UI_SETTING_UI_SKIN_NAME = "Стиль интерфейса как у аддона"
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_START = "Изменить оформление окон и кнопок аддона в стиле поддерживаемого UI-аддона:"
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_SUITE_FORMAT = " • %s" -- %s: название UI-аддона, например ElvUI.
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_SUITE_UNAVAILABLE_FORMAT = "%s %s." -- 1st `%s`: the suite line above, 2nd `%s`: `UI_COMMON_MISSING_ADDON_TITLE`.
Lockit.UI_SETTING_UI_SKIN_TOOLTIP_RELOAD = "|cnHIGHLIGHT_FONT_COLOR:Важно:|r Вкл./выкл. этой настройки вступает в силу только после перезагрузки интерфейса!"

Lockit.UI_SETTINGS_SECTION_TITLE_CHARACTER = "Параметры персонажа"

Lockit.UI_SETTING_LOGS_NAME = "Включить журналы отладки"
Lockit.UI_SETTING_LOGS_TOOLTIP = "Позволяет выводить отладочные логи в чат. Используется в целях разработки и тестирования."

Lockit.UI_SETTINGS_TRANSLATION_TITLE = "Особая благодарность за помощь с переводом:"

-----

Lockit.UI_SETTINGS_LINKS_TITLE = "Ссылки"
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_CURSEFORGE = "Нажмите, чтобы скопировать ссылку на страницу аддона |cnNORMAL_FONT_COLOR:CurseForge|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WAGO = "Нажмите, чтобы скопировать ссылку на страницу аддона |cnNORMAL_FONT_COLOR:Wago.io|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_WOWINT = "Нажмите, чтобы скопировать ссылку на страницу аддона |cnNORMAL_FONT_COLOR:WoW Interface|r."
Lockit.UI_SETTINGS_ADDON_LINK_TOOLTIP_GITHUB = "Нажмите, чтобы скопировать ссылку на страницу аддона |cnNORMAL_FONT_COLOR:GitHub|r.\n\nПоделитесь отзывами, предложите новые функции или сообщите об ошибке. Это поможет сделать аддон еще лучше!"
Lockit.UI_SETTINGS_ADDON_LINK_POPUP_TEXT = "|cnGREEN_FONT_COLOR:Ctrl + C|r, чтобы скопировать |cnNORMAL_FONT_COLOR:%s|r ссылку." -- `%s`: название сайта, например CurseForge.
