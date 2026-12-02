local addonName, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys
---@type Logger
local Logger = BetterJourneys.Logger
---@type Config
local Config = BetterJourneys.Config

--#region Constants

--#endregion

---@class (exact) EJExtension
local EJExtension = {}
BetterJourneys.EJExtension = EJExtension

local function JourneysFrame_RefreshHook()
    -- Logger:Log("[EJExtension] JourneysFrame Refresh hook")

    ---@type Frame
    local JourneysFrame = EncounterJournal.JourneysFrame
    local expansion = JourneysFrame.expansionFilter or LE_EXPANSION_LEVEL_CURRENT

    if expansion < Config.DELVES_MIN_EXPANSION then
        return
    end

    ---@type table
    local dataProvider = CreateDataProvider()
    JourneysFrame.dataProvider = dataProvider

    ---@type MajorFactionData[]
    local renownJourneyData = {}
    ---@type MajorFactionData[]
    local delvesJourneyData = {}
    ---@type MajorFactionData[]
    local encountersJourneyData = {}

    local renownIDs = C_MajorFactions.GetMajorFactionIDs(expansion)

    for _, id in ipairs(renownIDs) do
        if C_MajorFactions.ShouldDisplayMajorFactionAsJourney(id) then
            if tContains(Config.DELVE_SEASON_FACTION_IDS[expansion], id) or tContains(Config.DELVE_LABYRINTH_FACTION_IDS[expansion], id) then
                tinsert(delvesJourneyData, C_MajorFactions.GetMajorFactionData(id))
            else
                tinsert(encountersJourneyData, C_MajorFactions.GetMajorFactionData(id))
            end
        else
            tinsert(renownJourneyData, C_MajorFactions.GetMajorFactionData(id))
        end
    end

    local function JourneysMajorFactionSort(faction1, faction2)
        -- Higher priority factions will be sorted to the top of the list.
        if faction1.uiPriority ~= faction2.uiPriority then
            return faction1.uiPriority > faction2.uiPriority
        end
        return strcmputf8i(faction1.name, faction2.name) < 0
    end

    local function JourneysMajorFactionSortFlipped(faction1, faction2)
        -- Lower priority factions will be sorted to the top of the list.
        if faction1.uiPriority ~= faction2.uiPriority then
            return faction1.uiPriority < faction2.uiPriority
        end
        return strcmputf8i(faction1.name, faction2.name) > 0
    end

    table.sort(renownJourneyData, JourneysMajorFactionSort)
    table.sort(delvesJourneyData, JourneysMajorFactionSortFlipped)
    table.sort(encountersJourneyData, JourneysMajorFactionSortFlipped)

    if #renownJourneyData >= 1 then
        JourneysFrame:AddCategoryHeader(_G["JOURNEYS_RENOWN_LABEL"])
        for _, renown in ipairs(renownJourneyData) do
            renown.isRenownJourney = true
            dataProvider:Insert(renown)
        end
    end

    if #delvesJourneyData >= 1 then
        if #renownJourneyData >= 1 then
            JourneysFrame:AddDivider()
        end
        JourneysFrame:AddCategoryHeader(_G["DELVES_LABEL"])
        for _, delve in ipairs(delvesJourneyData) do
            delve.isUnlocked = delve.renownLevel > 0
            if C_MajorFactions.IsMajorFactionHiddenFromExpansionPage(delve.factionID) then
                delve.isLegacy = true
            end
            dataProvider:Insert(delve)
        end
    end

    if #encountersJourneyData >= 1 then
        if #renownJourneyData >= 1 then
            JourneysFrame:AddDivider()
        end
        JourneysFrame:AddCategoryHeader(_G["JOURNEYS_ENCOUNTERS_LABEL"])
        for _, encounter in ipairs(encountersJourneyData) do
            if C_MajorFactions.IsMajorFactionHiddenFromExpansionPage(encounter.factionID) then
                encounter.isUnlocked = encounter.renownLevel > 0
                encounter.isLegacy = true
            end
            dataProvider:Insert(encounter)
        end
    end

    JourneysFrame.JourneysList:SetDataProvider(dataProvider)
end

---@param self EJExtension
function EJExtension:Init()
    -- Logger:Log("[EJExtension] Init started...")

    ---@type Frame
    local EncounterJournal = EncounterJournal

    if not EncounterJournal then
        Logger:Log("[EJExtension] EncounterJournal is nil. Cannot init!")
        return
    end

    ---@type Frame
    local JourneysFrame = EncounterJournal.JourneysFrame
    hooksecurefunc(JourneysFrame, "Refresh", JourneysFrame_RefreshHook)

    do
        local function ApplyLegacyState(frame, isLegacy)
            frame:GetNormalTexture():SetDesaturation(isLegacy and 0.6 or 0)
            frame.JourneyCardName:SetFontObject(isLegacy and "QuestDifficulty_Trivial" or "GameFontHighlightMed2")

            -- Blizzard's initializer owns the progress bar (SetShown(not isLocked)) and runs
            -- before OnInitializedFrame, so only override it for legacy cards.
            if isLegacy then
                frame.JourneyCardProgressBar:Hide()
            end

            local legacyText = frame.JourneyCardLegacyText
            if isLegacy and not legacyText then
                legacyText = frame:CreateFontString(nil, "ARTWORK", "QuestDifficulty_Trivial")
                legacyText:SetParentKey("JourneyCardLegacyText")
                legacyText:SetPoint("TOPLEFT", frame.JourneyCardLevel, "BOTTOMLEFT", 0, -8)
                legacyText:SetText("Season has ended")
            end
            if legacyText then
                legacyText:SetShown(isLegacy)
            end
        end

        local view = JourneysFrame.JourneysList:GetView()
        view:RegisterCallback(view.Event.OnInitializedFrame, function(_, frame, elementData)
            -- Also fires for headers, dividers and renown cards; only journey cards have JourneyCardName.
            if not frame.JourneyCardName then
                return
            end
            ApplyLegacyState(frame, elementData.isLegacy == true)
        end)
    end
end
