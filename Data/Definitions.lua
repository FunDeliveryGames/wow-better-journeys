local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

--- Table containing internal variables, enums, etc.
---@class Definitions
local Definitions = {}
BetterJourneys.Definitions = Definitions

--- Game entity ID type used to retrieve its data from the Blizzard API. Primarly used for displaying tooltips of the corresponding type.
---@class (exact) CodeType
---@field Item string Alias for `item`.
---@field Spell string Alias for `spell`.
---@field Currency string Alias for `currency`.
---@field Achievement string Alias for `achievement`.
---@field Toy string Alias for `toy`.
Definitions.CodeType = {
    Item = "item",
    Spell = "spell",
    Currency = "currency",
    Achievement = "achievement",
    Toy = "toy"
}
setmetatable(Definitions.CodeType, {
    __tostring = function()
        return "CodeType"
    end
})

--- Table of AddOns different modules depend on. Blizzard AddOns can be loaded on demand.
---@class (exact) DependencyAddonName
---@field encounterJournal string `Blizzard_EncounterJournal`
---@field tomtom string `TomTom`
---@field mpe string `MapPinEnhanced`
---@field elvui string `ElvUI`
---@field ellesmereui string `EllesmereUI`
Definitions.DependencyAddonName = {
    encounterJournal = "Blizzard_EncounterJournal",
    tomtom = "TomTom",
    mpe = "MapPinEnhanced",
    elvui = "ElvUI",
    ellesmereui = "EllesmereUI"
}

---@class (exact) Link
---@field name string
---@field url string

---@class (exact) Links
---@field CurseForge Link
---@field Wago Link
---@field WoWInt Link
---@field GitHub Link
Definitions.Links = {
    CurseForge = {
        name = "CurseForge",
        url = "https://www.curseforge.com/wow/addons/better-journeys"
    },
    Wago = {
        name = "Wago.io",
        url = "https://addons.wago.io/addons/better-journeys"
    },
    WoWInt = {
        name = "WoW Interface",
        url = "https://www.wowinterface.com/downloads/fileinfo.php?id=26915#info"
    },
    GitHub = {
        name = "GitHub",
        url = "https://github.com/FunDeliveryGames/wow-better-journeys"
    }
}

---@class (exact) ButtonAlias
---@field leftClick string
---@field rightClick string
Definitions.ButtonAlias = {
    leftClick = "LeftButton",
    rightClick = "RightButton"
}

---@class (exact) WaypointTrackingType
---@field superTrack number
---@field tomtom number
---@field mpe number
Definitions.WaypointTrackingType = {
    superTrack = 1,
    tomtom = 2,
    mpe = 3
}

---@class AddonEvents
Definitions.Events = {
    SETTING_CHANGE = "BetterJourneys.SettingChange", -- Whenever any addon setting is changed.
}
