-- Paladin Buff Assistant
-- ElvUI-inspired dark UI. Wrath/Forever-style 3.3.5 API.
local ADDON, PBA = ...
PaladinBuffAssistantDB = PaladinBuffAssistantDB or {}
local DB = PaladinBuffAssistantDB
if DB.language ~= "ru" and DB.language ~= "en" then DB.language = "en" end

local L = {
  en = {
    title="Paladin Buff Assistant", subtitle="Party & raid blessing tracker",
    player="PLAYER", missing="NO TRACKED BUFF", group="Group members: %d",
    close="Close", language="RU", announce="Announce buffs",
    announceText="Paladin buffs available: BoK (Kings), BoM (Might), BoW (Wisdom), BoL (Light). Whisper me one of these abbreviations: BoK, BoM, BoW or BoL, and I'll buff you.",
    announceSolo="Paladin buffs available: BoK (Kings), BoM (Might), BoW (Wisdom), BoL (Light). Whisper me one of these abbreviations: BoK, BoM, BoW or BoL, and I'll buff you.",
    available="Available", none="No blessing detected",
    hint="Use /pba to show or hide",
    suggestion="Suggested: ",
  },
  ru = {
    title="Paladin Buff Assistant", subtitle="Отслеживание бафов группы и рейда",
    player="ИГРОК", missing="НЕТ БАФА", group="Игроков в группе: %d",
    close="Закрыть", language="EN", announce="Сообщить о бафах",
    announceText="Паладин может дать бафы: BoK (Kings), BoM (Might), BoW (Wisdom), BoL (Light). Напишите мне в личные сообщения английское сокращение: BoK, BoM, BoW или BoL, и я вас бафну.",
    announceSolo="Паладин может дать бафы: BoK (Kings), BoM (Might), BoW (Wisdom), BoL (Light). Напишите мне в личные сообщения английское сокращение: BoK, BoM, BoW или BoL, и я вас бафну.",
    available="Есть баф", none="Благословение не найдено",
    hint="Команда /pba — показать или скрыть окно",
    suggestion="Подходит: ",
  },
}
local function Text(key) return L[DB.language][key] or key end

-- Forever's current blessing set: Kings, Might, Wisdom and Light.
-- Sanctuary was removed in the Forever paladin changes; Salvation is no longer a blessing.
local BLESSINGS = {
  { short="BoK", label="Kings", ids={20217,25898}, classes={PALADIN=true,DRUID=true,SHAMAN=true,HUNTER=true,ROGUE=true,WARRIOR=true,MAGE=true,PRIEST=true,WARLOCK=true} },
  { short="BoM", label="Might", ids={19740,25782}, classes={WARRIOR=true,DEATHKNIGHT=true,ROGUE=true,HUNTER=true,PALADIN=true} },
  { short="BoW", label="Wisdom", ids={19742,25894}, classes={PALADIN=true,DRUID=true,SHAMAN=true,HUNTER=true,ROGUE=true,WARRIOR=true,MAGE=true,PRIEST=true,WARLOCK=true} },
  { short="BoL", label="Light", ids={19977,25890}, classes={PALADIN=true} },
}
local blessingNames = {}
for _, b in ipairs(BLESSINGS) do
  for _, id in ipairs(b.ids) do
    local name = GetSpellInfo(id)
    if name then blessingNames[name] = b.short end
  end
end

local function HasBlessing(unit)
  for i=1,40 do
    local name = UnitBuff(unit,i)
    if not name then break end
    if blessingNames[name] then return blessingNames[name] end
  end
end
local function Suggested(class)
  if class=="WARRIOR" or class=="DEATHKNIGHT" or class=="ROGUE" or class=="HUNTER" then return "BoM / BoK" end
  if class=="MAGE" or class=="WARLOCK" or class=="PRIEST" then return "BoW / BoK" end
  if class=="PALADIN" then return "BoK / BoW" end
  return "BoK / BoW"
end

local C = {
  bg={0.055,0.063,0.075,0.97}, panel={0.09,0.105,0.12,1},
  header={0.12,0.14,0.16,1}, accent={0.12,0.62,0.58,1},
  border={0.20,0.23,0.25,1}, text={0.90,0.92,0.93,1},
  muted={0.57,0.62,0.65,1}, good={0.30,0.82,0.58,1}, bad={0.95,0.39,0.36,1},
}
local function Skin(frame, color)
  frame:SetBackdrop({
    bgFile="Interface/Buttons/WHITE8X8",
    edgeFile="Interface/Buttons/WHITE8X8",
    tile=false, edgeSize=1,
    insets={left=1,right=1,top=1,bottom=1}
  })
  frame:SetBackdropColor(unpack(color or C.panel))
  frame:SetBackdropBorderColor(unpack(C.border))
end
local function MakeButton(parent, width, height, label, onClick)
  local b=CreateFrame("Button",nil,parent,"UIPanelButtonTemplate")
  b:SetWidth(width); b:SetHeight(height); b:SetText(label)
  b:SetScript("OnClick",onClick)
  b:SetNormalFontObject(GameFontNormalSmall)
  b:SetHighlightFontObject(GameFontHighlightSmall)
  b:SetBackdrop({
    bgFile="Interface/Buttons/WHITE8X8",
    edgeFile="Interface/Buttons/WHITE8X8",
    edgeSize=1, insets={left=1,right=1,top=1,bottom=1}
  })
  b:SetBackdropColor(0.13,0.17,0.18,1)
  b:SetBackdropBorderColor(unpack(C.accent))
  return b
end

local frame=CreateFrame("Frame","PaladinBuffAssistantFrame",UIParent)
frame:SetWidth(390); frame:SetHeight(440); frame:SetPoint("CENTER")
frame:SetMovable(true); frame:EnableMouse(true); frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart",frame.StartMoving); frame:SetScript("OnDragStop",frame.StopMovingOrSizing)
Skin(frame,C.bg); frame:Hide()

local header=CreateFrame("Frame",nil,frame)
header:SetPoint("TOPLEFT",1,-1); header:SetPoint("TOPRIGHT",-1,-1); header:SetHeight(56)
Skin(header,C.header)
local accent=header:CreateTexture(nil,"ARTWORK")
accent:SetTexture("Interface/Buttons/WHITE8X8")
accent:SetPoint("TOPLEFT",0,0); accent:SetPoint("BOTTOMLEFT",0,0); accent:SetWidth(3)
accent:SetVertexColor(unpack(C.accent))
local title=header:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")
title:SetPoint("TOPLEFT",14,-10); title:SetText(Text("title"))
local subtitle=header:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
subtitle:SetPoint("TOPLEFT",title,"BOTTOMLEFT",0,-4); subtitle:SetText(Text("subtitle"))
local close=CreateFrame("Button",nil,frame,"UIPanelCloseButton")
close:SetPoint("TOPRIGHT",-2,-2); close:SetScript("OnClick",function() frame:Hide() end)

local langButton, announceButton
local function UpdateLabels()
  title:SetText(Text("title")); subtitle:SetText(Text("subtitle"))
  if langButton then langButton:SetText(Text("language")) end
  if announceButton then announceButton:SetText(Text("announce")) end
end
langButton=MakeButton(frame,48,22,Text("language"),function()
  DB.language=(DB.language=="en") and "ru" or "en"
  UpdateLabels()
  if frame:IsShown() then PBA.Update() end
end)
langButton:SetPoint("TOPRIGHT",-38,-63)

local info=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
info:SetPoint("TOPLEFT",14,-66); info:SetText(Text("hint"))
local rows={}
for i=1,16 do
  local row=CreateFrame("Frame",nil,frame)
  row:SetHeight(18); row:SetPoint("TOPLEFT",10,-96-(i-1)*19); row:SetPoint("TOPRIGHT",-10,-96-(i-1)*19)
  Skin(row,(i%2==0) and C.panel or C.bg)
  local name=row:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
  name:SetPoint("LEFT",8,0); name:SetWidth(150); name:SetJustifyH("LEFT")
  local status=row:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
  status:SetPoint("RIGHT",-8,0); status:SetWidth(190); status:SetJustifyH("RIGHT")
  rows[i]={frame=row,name=name,status=status}
end
announceButton=MakeButton(frame,170,26,Text("announce"),function()
  local channel
  if GetNumRaidMembers and GetNumRaidMembers()>0 then channel="RAID"
  elseif GetNumPartyMembers and GetNumPartyMembers()>0 then channel="PARTY"
  else channel="SAY" end
  SendChatMessage(Text("announceText"),channel)
end)
announceButton:SetPoint("BOTTOMLEFT",14,12)
local footer=frame:CreateFontString(nil,"OVERLAY","GameFontDisableSmall")
footer:SetPoint("BOTTOMRIGHT",-14,19); footer:SetText("Paladin Buff Assistant  |  /pba")

function PBA.Update()
  if not frame:IsShown() then return end
  local units={}
  if GetNumRaidMembers and GetNumRaidMembers()>0 then
    for i=1,GetNumRaidMembers() do units[#units+1]="raid"..i end
  elseif GetNumPartyMembers and GetNumPartyMembers()>0 then
    units[#units+1]="player"
    for i=1,GetNumPartyMembers() do units[#units+1]="party"..i end
  else
    units[1]="player"
  end
  local count=0
  for _,unit in ipairs(units) do
    if UnitExists(unit) then
      count=count+1
      if count<=#rows then
        local name=UnitName(unit) or "?"
        local _,class=UnitClass(unit)
        local classColor=(class and RAID_CLASS_COLORS[class] and RAID_CLASS_COLORS[class].colorStr) or "ffffff"
        local buff=HasBlessing(unit)
        rows[count].name:SetText("|cff"..classColor..name.."|r")
        if buff then
          rows[count].status:SetText("|cff55d99a"..buff.."  "..Text("available").."|r")
        else
          rows[count].status:SetText("|cffff665e"..Text("missing").."|r  |cff9aa3a8"..Text("suggestion")..Suggested(class).."|r")
        end
        rows[count].frame:Show()
      end
    end
  end
  for i=count+1,#rows do rows[i].name:SetText(""); rows[i].status:SetText(""); rows[i].frame:Hide() end
  info:SetText(string.format(Text("group"),count).."  |  "..Text("hint"))
end

frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("UNIT_AURA")
frame:SetScript("OnEvent",function(_,event,unit)
  if event~="UNIT_AURA" or (unit and (unit=="player" or unit:match("^party") or unit:match("^raid"))) then
    PBA.Update()
  end
end)

SLASH_PALADINBUFFASSISTANT1="/pba"
SlashCmdList.PALADINBUFFASSISTANT=function()
  if frame:IsShown() then frame:Hide() else frame:Show(); PBA.Update() end
end
UpdateLabels()
