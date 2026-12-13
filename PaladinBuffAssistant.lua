-- PaladinBuffAssistant - Wrath-style 3.3.5 API
local ADDON, PBA = ...
local SPELLS = {
  { id = 25898, name = GetSpellInfo(25898), short = "Kings", classes = { PALADIN=true, HUNTER=true, SHAMAN=true, DRUID=true, WARLOCK=true, MAGE=true, PRIEST=true, ROGUE=true, WARRIOR=true, DEATHKNIGHT=true } },
  { id = 25894, name = GetSpellInfo(25894), short = "Wisdom", classes = { PALADIN=true, HUNTER=true, SHAMAN=true, DRUID=true, WARLOCK=true, MAGE=true, PRIEST=true, ROGUE=true, WARRIOR=true, DEATHKNIGHT=true } },
  { id = 25782, name = GetSpellInfo(25782), short = "Might", classes = { PALADIN=true, HUNTER=true, SHAMAN=true, DRUID=true, WARLOCK=true, MAGE=true, PRIEST=true, ROGUE=true, WARRIOR=true, DEATHKNIGHT=true } },
  { id = 25899, name = GetSpellInfo(25899), short = "Sanctuary", classes = { PALADIN=true, WARRIOR=true, DEATHKNIGHT=true } },
}
local BASIC = {
  { id = 20217, name = GetSpellInfo(20217), short = "Kings" },
  { id = 19742, name = GetSpellInfo(19742), short = "Wisdom" },
  { id = 19740, name = GetSpellInfo(19740), short = "Might" },
  { id = 20911, name = GetSpellInfo(20911), short = "Sanctuary" },
}
local function BlessingNames()
  local t = {}
  for _, s in ipairs(SPELLS) do if s.name then t[s.name] = s.short end end
  for _, s in ipairs(BASIC) do if s.name then t[s.name] = s.short end end
  return t
end
local blessingNames = BlessingNames()
local function HasBlessing(unit)
  for i = 1, 40 do
    local name = UnitBuff(unit, i)
    if not name then break end
    if blessingNames[name] then return blessingNames[name] end
  end
end
local function Suggested(class)
  if class == "WARRIOR" or class == "DEATHKNIGHT" then return "Might / Kings" end
  if class == "ROGUE" or class == "HUNTER" then return "Might / Kings" end
  if class == "MAGE" or class == "WARLOCK" or class == "PRIEST" then return "Wisdom / Kings" end
  if class == "DRUID" or class == "SHAMAN" then return "Kings / Wisdom" end
  if class == "PALADIN" then return "Kings / Wisdom" end
  return "Kings"
end
local frame = CreateFrame("Frame", "PaladinBuffAssistantFrame", UIParent)
frame:SetWidth(300); frame:SetHeight(330); frame:SetPoint("CENTER")
frame:SetMovable(true); frame:EnableMouse(true); frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart", frame.StartMoving); frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
frame:SetBackdrop({ bgFile = "Interface/Tooltips/UI-Tooltip-Background", edgeFile = "Interface/Tooltips/UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12, insets = { left=3, right=3, top=3, bottom=3 } })
frame:SetBackdropColor(0,0,0,0.88)
frame:Hide()
local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 12, -10); title:SetText("Paladin Buff Assistant")
local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
hint:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6); hint:SetText("Members without a tracked blessing are highlighted.")
local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", -2, -2)
local rows = {}
for i=1,16 do
  local fs = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  fs:SetPoint("TOPLEFT", 14, -58 - (i-1)*16)
  fs:SetWidth(270); fs:SetJustifyH("LEFT")
  rows[i] = fs
end
local function Update()
  if not frame:IsShown() then return end
  local units, count = {}, 0
  if GetNumRaidMembers() > 0 then
    for i=1, GetNumRaidMembers() do units[#units+1] = "raid"..i end
  elseif GetNumPartyMembers() > 0 then
    units[#units+1] = "player"
    for i=1, GetNumPartyMembers() do units[#units+1] = "party"..i end
  else
    units[1] = "player"
  end
  for _, unit in ipairs(units) do
    if UnitExists(unit) then
      count = count + 1
      if count <= #rows then
        local name, class = UnitName(unit), select(2, UnitClass(unit))
        local buff = HasBlessing(unit)
        if buff then
          rows[count]:SetText(string.format("|cff%s%s|r  |cff55dd55%s|r", RAID_CLASS_COLORS[class] and RAID_CLASS_COLORS[class].colorStr or "ffffff", name or "?", buff))
        else
          rows[count]:SetText(string.format("|cff%s%s|r  |cffff5555NO BLESSING|r  |cffaaaaaa(%s)|r", RAID_CLASS_COLORS[class] and RAID_CLASS_COLORS[class].colorStr or "ffffff", name or "?", Suggested(class)))
        end
      end
    end
  end
  for i=count+1,#rows do rows[i]:SetText("") end
  hint:SetText(string.format("Group: %d members | /pba to hide", count))
end
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("UNIT_AURA")
frame:SetScript("OnEvent", function(_, event, unit)
  if event ~= "UNIT_AURA" or (unit and (unit == "player" or unit:match("^party") or unit:match("^raid"))) then Update() end
end)
SLASH_PALADINBUFFASSISTANT1 = "/pba"
SlashCmdList.PALADINBUFFASSISTANT = function()
  if frame:IsShown() then frame:Hide() else frame:Show(); Update() end
end
