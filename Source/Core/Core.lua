local addonName, AddonTbl = ...

--- Addon master-table containing references to all components.
---@class (exact) BetterJourneys
---@field Logger Logger
---@field Config Config
---@field Lockit Lockit
---@field Definitions Definitions
---@field Variables Variables
---@field AddonSettings BetterJourneysSettings
---@field EJExtension EJExtension
---@field MinimapIcon BetterJourneysMinimapIcon
---@field UISkin UISkin
local BetterJourneys = {}
AddonTbl.BetterJourneys = BetterJourneys
