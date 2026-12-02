local _, AddonTbl = ...

---@type BetterJourneys
local BetterJourneys = AddonTbl.BetterJourneys

---@type UISkin
local UISkin = AddonTbl.UISkin
BetterJourneys.UISkin = UISkin -- Modules reach the core through the addon namespace.

local Host = UISkin.Host
local Suite = UISkin.Suite
local Ops = UISkin.Ops

--- Addon recipes for the portable UISkin core (`Core`).
--- Recipes restyle one kind of addon frame. Each is written against the adapter contract (see `UISkinAdapter`).
--- Rules:
--- - One function for all suites. Where suites genuinely differ, register per-suite variants
---   (`{ default = fn, [Suite.ElvUI] = fn }`) and put the shared steps in a local helper.
--- - Never `StripPanel` a frame whose own layers hold content art (icons, art): hide the decorative
---   regions with `Ops.HideRegions` and use `Panel` instead.
--- - Never touch `InsecureAction` children or other clickable action buttons beyond their textures.

--#region Addon windows and widgets

UISkin:RegisterRecipe("SettingsButton", Host.settings, function(skin, button)
    skin:Button(button)
end)
--#endregion
