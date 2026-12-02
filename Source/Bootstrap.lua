local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys
---@type Logger
local Logger = BetterJourneys.Logger
---@type Config
local Config = BetterJourneys.Config
---@type BetterJourneysAccountData
local AccSaveData = BetterJourneysAccountData

--#region Constants

--- Account setting turning UISkin on/off. Read by UISkin once, on init.
---@type string
local UI_SKIN_SAVE_KEY = "uiSkinEnabled"
--#endregion

-- Check whether optional dependencies are loaded.
local function CheckOptionalDependencies()
    BetterJourneys.Variables.tomTomAvailable = TomTom ~= nil
    BetterJourneys.Variables.mpeAvailable = MapPinEnhanced ~= nil
    BetterJourneys.Variables.elvUIAvailable = ElvUI ~= nil
    BetterJourneys.Variables.ellesmereUIAvailable = EllesmereUI ~= nil
end

local function OnAddonLoaded()
    -- Logger:Log("[BetterJourneys Bootstrap] OnAddonLoaded start...")

    CheckOptionalDependencies() -- Should be before any other initializations!

    BetterJourneys.AddonSettings:ProcessAccountSave()
    BetterJourneys.AddonSettings:ProcessCharacterSave()

    -- Before any frame is created. Also waits for PLAYER_LOGIN to give up a suite that never reports ready.
    BetterJourneys.UISkin:Init({
        savedVariables = AccSaveData,
        saveKey = UI_SKIN_SAVE_KEY,
        defaultEnabled = Config.DEFAULT_ACCOUNT_DATA[UI_SKIN_SAVE_KEY],
        log = function(message)
            Logger:Log("%s", message)
        end
    })

    -- Logger:Log("[BetterJourneys Bootstrap] OnAddonLoaded finish")
end

local function OnPlayerLogin()
    -- Logger:Log("[BetterJourneys Bootstrap] OnPlayerLogin start...")

    BetterJourneys.AddonSettings:Init()
    BetterJourneys.MinimapIcon:Init()

    EventUtil.ContinueOnAddOnLoaded(BetterJourneys.Definitions.DependencyAddonName.encounterJournal,
        function()
            BetterJourneys.EJExtension:Init()
        end
    )

    -- Logger:Log("[BetterJourneys Bootstrap] OnPlayerLogin finish")
end

-- 1st
EventUtil.ContinueOnAddOnLoaded(addonName, function()
    Logger:Init()
    OnAddonLoaded()
end)

-- 2nd
EventRegistry:RegisterFrameEventAndCallback("PLAYER_LOGIN", function()
    OnPlayerLogin()
end)
