local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

--- Table containing all addon runtime variables.
---@class (exact) Variables
---@field tomTomAvailable boolean Whether TomTom addon is loaded.
---@field mpeAvailable boolean Whether MapPinEnhanced addon is loaded.
---@field elvUIAvailable boolean Whether ElvUI addon is loaded.
---@field ellesmereUIAvailable boolean Whether EllesmereUI addon is loaded.
---@field isPTR boolean A flag used to check client version: Mainline or PTR.
local Variables = {
    tomTomAvailable = false,
    mpeAvailable = false,
    elvUIAvailable = false,
    ellesmereUIAvailable = false,
    isPTR = (select(4, GetBuildInfo())) >= 120200
}
BetterJourneys.Variables = Variables
