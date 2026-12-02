local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

--- Table containing external parameters used by the addon, such as game entity IDs, parameters, limits, etc.
---@class Config
local Config = {}
BetterJourneys.Config = Config

---@type number Delves have been introduced in TWW. It's used in different frames to display relevant content depending on the selected expansion.
Config.DELVES_MIN_EXPANSION = LE_EXPANSION_WAR_WITHIN

--#region Save Data

--- Account Save Data scheme
---@class (exact) BetterJourneysAccountData
---@field logsEnabled boolean Whether logs are enabled.
---@field minimapIconEnabled boolean Whether a minimap icon is enabled.
---@field uiSkinEnabled boolean Whether addon frames match a supported UI suite (ElvUI, EllesmereUI). Applied on reload.
Config.DEFAULT_ACCOUNT_DATA = {
    logsEnabled = false,
    minimapIconEnabled = false,
    uiSkinEnabled = false
}

--- Character Save Data
---@class (exact) BetterJourneysCharacterData
---@field ldbIconData {hide : boolean} Used by LDBIcon to keep parameters of the minimap icon.
Config.DEFAULT_CHARACTER_DATA = {
    ldbIconData = {
        hide = true
    }
}
--#endregion

---@type table<number, number[]> List of [Faction IDs](https://wago.tools/db2/Faction) of the Delve seasons. Grouped by LE_EXPANSION enum.
Config.DELVE_SEASON_FACTION_IDS = {
    [LE_EXPANSION_WAR_WITHIN] = {
        2644, -- Season 1
        2683, -- Season 2
        2722, -- Season 3
    },
    [LE_EXPANSION_MIDNIGHT] = {
        2742, -- Season 1
        2796, -- Season 2
        2839, -- Season 3
    }
}

---@type table<number, number[]> List of [Faction IDs](https://wago.tools/db2/Faction) of Labyrinths. Grouped by LE_EXPANSION enum.
Config.DELVE_LABYRINTH_FACTION_IDS = {
    [LE_EXPANSION_MIDNIGHT] = {
        2836 --  The Labyrinth of Kindo'jan
    }
}
