-- Paladin Buff Assistant
-- ElvUI-inspired dark UI. Wrath/Forever-style 3.3.5 API.
local ADDON, PBA = ...
PaladinBuffAssistantDB = PaladinBuffAssistantDB or {}
local DB = PaladinBuffAssistantDB
if DB.language ~= "ru" and DB.language ~= "en" then DB.language = "en" end

local L = {
  en = {
    title="Paladin Buff Assistant", subtitle="Party & raid blessing tracker", coordination="Paladins: %d | Missing: BoK %d  BoM %d  BoW %d", sourceOwnMark="Y", sourcePaladinMark="P", sourceUnknownMark="?", peerStatus="PBA peers: %d", assignedToYou="Assigned to you: %s", assignMark=">",
    player="PLAYER", missing="NO TRACKED BUFF", group="Group members: %d", needsBuff="Need recommended buffs: %d", inRange="IN RANGE", outRange="TOO FAR", unknownRange="RANGE ?", selectHint="Select a player row first, then click this icon to cast",
    close="Close", language="RU", announce="Announce buffs", clickHint="Target selected. Cast the blessing manually: ", requests="Whisper requests", requestNone="No requests", requestSelected="Target selected for ", greaterMark="G",
    announceText="Paladin buffs available: BoK (Kings), BoM (Might), BoW (Wisdom). Whisper me BoK, BoM or BoW and I will buff you.",
        available="Available", none="No blessing detected",
    hint="Use /pba to show or hide", settings="Settings", minimapTitle="Paladin Buff Assistant", minimapLeft="Left-click: show / hide", minimapRight="Right-click: settings", minimapDrag="Drag: move button", profile="Group size: %s", players="players", compact="Compact: %s", on="ON", off="OFF", width="Width: %d", height="Height: %d", opacity="Opacity: %d%%", resetPosition="Reset position", closeSettings="Close",
    suggestion="Suggested: ",
    coverage="Full coverage: %d/%d (%d%%)", buffCounts="BoK %d  BoM %d  BoW %d", dashboard="Aura coverage: BoK %d/%d  BoM %d/%d  BoW %d/%d  |  Expiring ≤5m: %d",
    classFilter="Class: %s", allClasses="ALL", needsOnly="Needs only", allPlayers="Show all",
    soundOn="Sound: ON", soundOff="Sound: OFF",
    warningText="A tracked blessing is about to expire.",
    issuesOnly="Issues only", nextTarget="Next target", resetCycle="Reset", cycleProgress="Cycle: %d/%d | Tasks pending: %d | done: %d", noPending="No more players need attention.", nextSelected="Target: %s — cast %s manually.", cycleCleared="Processing cycle reset.",
    expiring="EXPIRING", issueMissing="Missing",
    sourceYou="Applied by you", sourcePaladin="Other paladin: %s", sourceUnknown="Another paladin (source unavailable)", ownSlotUsed="Your blessing is already active; another one would replace it.", taskDone="Assignment completed by: %s", taskPending="Assignment pending: %s",
    classNames={WARRIOR="WARRIOR",PALADIN="PALADIN",HUNTER="HUNTER",ROGUE="ROGUE",PRIEST="PRIEST",SHAMAN="SHAMAN",MAGE="MAGE",WARLOCK="WARLOCK",DRUID="DRUID",DEATHKNIGHT="DK"},
  },
  ru = {
    title="Paladin Buff Assistant", subtitle="Отслеживание бафов группы и рейда", coordination="Паладинов: %d | Нет бафа: BoK %d  BoM %d  BoW %d", sourceOwnMark="Я", sourcePaladinMark="П", sourceUnknownMark="?", peerStatus="Паладинов с PBA: %d", assignedToYou="Назначено вам: %s", assignMark=">",
    player="ИГРОК", missing="НЕТ БАФА", group="Игроков в группе: %d", needsBuff="Нужен рекомендуемый баф: %d", inRange="В ДАЛЬНОСТИ", outRange="ДАЛЕКО", unknownRange="ДАЛЬНОСТЬ ?", selectHint="Сначала выберите игрока строкой, затем нажмите иконку для каста",
    close="Закрыть", language="EN", announce="Сообщить о бафах", clickHint="Цель выбрана. Примените благословение вручную: ", requests="Запросы Whisper", requestNone="Нет запросов", requestSelected="Выбрана цель для ", greaterMark="Б",
    announceText="Паладин может дать бафы: BoK (Kings), BoM (Might), BoW (Wisdom). Напишите мне в личные сообщения: BoK, BoM или BoW, и я вас бафну.",
        available="Есть баф", none="Благословение не найдено",
    hint="Команда /pba — показать или скрыть окно", settings="Настройки", minimapTitle="Paladin Buff Assistant", minimapLeft="ЛКМ: показать / скрыть", minimapRight="ПКМ: настройки", minimapDrag="Перетащите, чтобы переместить", profile="Размер группы: %s", players="игроков", compact="Компактный режим: %s", on="ВКЛ", off="ВЫКЛ", width="Ширина: %d", height="Высота: %d", opacity="Прозрачность: %d%%", resetPosition="Сбросить позицию", closeSettings="Закрыть",
    suggestion="Подходит: ",
    coverage="Полное покрытие: %d/%d (%d%%)", buffCounts="BoK %d  BoM %d  BoW %d", dashboard="Покрытие: BoK %d/%d  BoM %d/%d  BoW %d/%d  |  Истекают ≤5м: %d",
    classFilter="Класс: %s", allClasses="ВСЕ", needsOnly="Только без бафов", allPlayers="Все игроки",
    soundOn="Звук: ВКЛ", soundOff="Звук: ВЫКЛ",
    warningText="Скоро закончится благословение.",
    issuesOnly="Только проблемы", nextTarget="Следующая цель", resetCycle="Сброс", cycleProgress="Обработано: %d/%d | Заданий: %d | выполнено: %d", noPending="Нет игроков, требующих внимания.", nextSelected="Цель: %s — вручную примените %s.", cycleCleared="Список обработки сброшен.",
    expiring="СКОРО", issueMissing="Нет бафа",
    sourceYou="Наложено вами", sourcePaladin="Другой паладин: %s", sourceUnknown="Другой паладин (источник не определён)", ownSlotUsed="Ваше благословение уже действует; другое заменит его.", taskDone="Задание выполнил: %s", taskPending="Ожидает выполнения: %s",
    classNames={WARRIOR="ВОИН",PALADIN="ПАЛАДИН",HUNTER="ОХОТНИК",ROGUE="РАЗБОЙНИК",PRIEST="ЖРЕЦ",SHAMAN="ШАМАН",MAGE="МАГ",WARLOCK="ЧЕРНОКНИЖНИК",DRUID="ДРУИД",DEATHKNIGHT="ДК"},
  },
}
local function Text(key) return L[DB.language][key] or key end

-- Forever characters have a main name and a secondary name (surname).
-- UnitName returns these as two values; the second value is NOT a realm.
local function UnitCharacterName(unit)
  if not unit then return nil end
  if GetUnitName then
    local ok, fullName=pcall(GetUnitName,unit,true)
    if ok and type(fullName)=="string" and fullName~="" then
      return fullName:gsub("^%s+",""):gsub("%s+$","")
    end
  end
  if not UnitName then return nil end
  local firstName,secondName=UnitName(unit)
  if type(firstName)~="string" or firstName=="" then return nil end
  if type(secondName)=="string" and secondName~="" then
    local suffix=" "..secondName
    if firstName:sub(-#suffix)~=suffix then
      return firstName..suffix
    end
  end
  return firstName
end

local function NormalizeCharacterName(name)
  if type(name)~="string" then return "" end
  name=name:gsub("^%s+",""):gsub("%s+$","")
  name=name:gsub("%s+"," ")
  return string.lower(name)
end

local function FirstCharacterName(name)
  return (name or ""):match("^([^%s]+)") or ""
end

local function GroupUnitTokens()
  local units={}
  if GetNumRaidMembers and GetNumRaidMembers()>0 then
    for i=1,GetNumRaidMembers() do units[#units+1]="raid"..i end
  elseif GetNumPartyMembers and GetNumPartyMembers()>0 then
    units[#units+1]="player"
    for i=1,GetNumPartyMembers() do units[#units+1]="party"..i end
  else
    units[1]="player"
  end
  return units
end

local function FindGroupUnitByName(sender)
  local wanted=NormalizeCharacterName(sender)
  if wanted=="" then return nil end
  local units=GroupUnitTokens()
  local firstMatch,firstMatchCount
  firstMatchCount=0
  for _,unit in ipairs(units) do
    if UnitExists(unit) then
      local fullName=UnitCharacterName(unit)
      if NormalizeCharacterName(fullName)==wanted then
        return unit
      end
      if NormalizeCharacterName(FirstCharacterName(fullName))==wanted then
        firstMatch=unit
        firstMatchCount=firstMatchCount+1
      end
    end
  end
  -- A main-name-only sender is accepted only when it identifies one group
  -- member unambiguously. Never select an arbitrary same-first-name player.
  if firstMatchCount==1 then return firstMatch end
  return nil
end

-- Tracked Forever blessings: Kings, Might and Wisdom.
-- Sanctuary was removed in the Forever paladin changes; Salvation is no longer a blessing.
local BLESSINGS = {
  { short="BoK", label="Kings", ids={20217,25898}, classes={PALADIN=true,DRUID=true,SHAMAN=true,HUNTER=true,ROGUE=true,WARRIOR=true,MAGE=true,PRIEST=true,WARLOCK=true} },
  { short="BoM", label="Might", ids={19740,25782}, classes={WARRIOR=true,DEATHKNIGHT=true,ROGUE=true,HUNTER=true,PALADIN=true} },
  { short="BoW", label="Wisdom", ids={19742,25894}, classes={PALADIN=true,DRUID=true,SHAMAN=true,HUNTER=true,ROGUE=true,WARRIOR=true,MAGE=true,PRIEST=true,WARLOCK=true} },
}
-- Forever uses the modern C_Spell namespace; legacy GetSpellInfo is absent.
local function SpellInfo(spellID)
  if GetSpellInfo then
    local name, _, icon = GetSpellInfo(spellID)
    if name then return { name=name, iconID=icon } end
  end
  if C_Spell and C_Spell.GetSpellInfo then
    return C_Spell.GetSpellInfo(spellID)
  end
  return nil
end
local function SpellName(spellID)
  local info=SpellInfo(spellID)
  return info and info.name or nil
end
local function SpellIcon(spellID)
  local info=SpellInfo(spellID)
  return info and (info.iconID or info.originalIconID) or nil
end

local blessingNames = {}
for _, b in ipairs(BLESSINGS) do
  for index, id in ipairs(b.ids) do
    local name = SpellName(id)
    if name then blessingNames[name] = { short=b.short, greater=(index > 1) } end
  end
end

local function FormatTime(seconds)
  if seconds <= 0 then return "0:00" end
  local minutes = math.floor(seconds / 60)
  local secs = math.floor(seconds - minutes * 60)
  if minutes > 0 then return string.format("%d:%02d", minutes, secs) end
  return string.format("%ds", secs)
end
local function BlessingStatus(unit)
  local found = {}
  -- Spell-ID lookups are the supported addon-safe path in restricted states.
  local getAura = C_UnitAuras and C_UnitAuras.GetUnitAuraBySpellID
  if not getAura then
    found.unavailable=true
    return found, false
  end

  for _, b in ipairs(BLESSINGS) do
    for index, spellID in ipairs(b.ids) do
      local ok, aura = pcall(getAura, unit, spellID)
      if ok and aura then
        local expiration=aura.expirationTime
        local remaining=(expiration and expiration>0) and math.max(0,expiration-GetTime()) or nil
        local caster=aura.sourceUnit
        local isOwn=caster and ((UnitIsUnit and UnitIsUnit(caster,"player")) or caster=="player") or false
        local casterName=caster and UnitCharacterName(caster) or nil
        local casterClass
        if caster and UnitExists and UnitExists(caster) and UnitClass then
          local _,classToken=UnitClass(caster)
          casterClass=classToken
        end
        local current=found[b.short]
        if not current or isOwn then
          found[b.short]={
            text=remaining and FormatTime(remaining) or "∞",
            seconds=remaining, expiration=expiration, greater=(index>1),
            caster=caster, casterGUID=(caster and UnitExists and UnitExists(caster) and UnitGUID) and UnitGUID(caster) or nil,
            casterName=casterName, isOwn=isOwn,
            fromOtherPaladin=(not isOwn and casterClass=="PALADIN") or false,
          }
        end
        if isOwn then
          found.ownBlessing=true
          found.ownBlessingShort=b.short
        end
      else
        local secretAura=false
        if C_Secrets and C_Secrets.ShouldSpellAuraBeSecret then
          local secretOK, secretResult=pcall(C_Secrets.ShouldSpellAuraBeSecret,spellID)
          secretAura=secretOK and secretResult or false
        end
        if not ok or secretAura then found.unavailable=true end
      end
    end
  end
  return found, next(found) ~= nil
end
local function UnitRange(unit)
  local spellName = SpellName(19740)
  if spellName and IsSpellInRange then
    local result = IsSpellInRange(spellName, unit)
    if result == 1 then return Text("inRange") end
    if result == 0 then return Text("outRange") end
  end
  if CheckInteractDistance and CheckInteractDistance(unit,4) then return Text("inRange") end
  if CheckInteractDistance then return Text("outRange") end
  return Text("unknownRange")
end
local function Suggested(class)
  if class=="WARRIOR" or class=="DEATHKNIGHT" or class=="ROGUE" or class=="HUNTER" then return "BoM / BoK" end
  if class=="MAGE" or class=="WARLOCK" or class=="PRIEST" then return "BoW / BoK" end
  if class=="PALADIN" then return "BoK / BoW" end
  return "BoK / BoW"
end
local function BuffPriority(class, buffs)
  if buffs.unavailable then return 0 end
  local first, second = string.match(Suggested(class), "(%w+)%s*/%s*(%w+)")
  local missing = 0
  if first and not buffs[first] then missing = missing + 2 end
  if second and not buffs[second] then missing = missing + 1 end
  return missing
end
local function RecommendedBuff(class,buffs)
  if buffs.unavailable then return nil end
  if buffs.ownBlessing then
    local own=buffs[buffs.ownBlessingShort]
    if own and own.seconds and own.seconds>0 and own.seconds<=300 then return buffs.ownBlessingShort end
    return nil
  end
  local first,second=string.match(Suggested(class),"(%w+)%s*/%s*(%w+)")
  if first and not buffs[first] then return first end
  if second and not buffs[second] then return second end
  for _,key in ipairs({"BoK","BoM","BoW"}) do
    if not buffs[key] then return key end
  end
  return nil
end
local function HasExpiringBuff(buffs)
  if buffs.unavailable then return false end
  for _,key in ipairs({"BoK","BoM","BoW"}) do
    local buff=buffs[key]
    if buff and buff.seconds and buff.seconds>0 and buff.seconds<=300 then return true end
  end
  return false
end

local C = {
  bg={0.035,0.043,0.052,0.98}, panel={0.075,0.086,0.098,1},
  header={0.055,0.067,0.078,1}, accent={0.05,0.72,0.62,1},
  border={0.16,0.20,0.22,1}, text={0.90,0.93,0.94,1},
  muted={0.57,0.64,0.67,1}, good={0.30,0.84,0.62,1}, bad={0.96,0.38,0.34,1},
  button={0.105,0.13,0.145,1}, buttonHover={0.14,0.22,0.22,1},
  buttonPressed={0.045,0.36,0.32,1}, rowHover={0.10,0.20,0.19,0.72},
}
local FONT="Fonts\\FRIZQT__.TTF"
local function SetFontStyle(fs,size,flags,color)
  if not fs then return end
  fs:SetFont(FONT,size or 11,flags or "")
  if color then fs:SetTextColor(unpack(color)) end
end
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
  local b=CreateFrame("Button",nil,parent,"BackdropTemplate")
  b:SetSize(width,height)
  b:SetText(label)
  b:SetScript("OnClick",onClick)
  b:SetNormalFontObject(GameFontNormalSmall)
  b:SetHighlightFontObject(GameFontHighlightSmall)
  b:SetDisabledFontObject(GameFontDisableSmall)
  b:SetBackdrop({
    bgFile="Interface/Buttons/WHITE8X8",
    edgeFile="Interface/Buttons/WHITE8X8",
    edgeSize=1, insets={left=1,right=1,top=1,bottom=1}
  })
  b:SetBackdropColor(unpack(C.button))
  b:SetBackdropBorderColor(unpack(C.border))
  local text=b:GetFontString()
  SetFontStyle(text,10,"OUTLINE",C.text)
  b:SetScript("OnEnter",function(self)
    if self:IsEnabled() then
      self:SetBackdropColor(unpack(C.buttonHover))
      self:SetBackdropBorderColor(unpack(C.accent))
      if text then text:SetTextColor(unpack(C.accent)) end
    end
  end)
  b:SetScript("OnLeave",function(self)
    self:SetBackdropColor(unpack(C.button))
    self:SetBackdropBorderColor(unpack(C.border))
    if text then text:SetTextColor(unpack(C.text)) end
  end)
  b:SetScript("OnMouseDown",function(self)
    if self:IsEnabled() then self:SetBackdropColor(unpack(C.buttonPressed)) end
  end)
  b:SetScript("OnMouseUp",function(self)
    if self:IsEnabled() then self:SetBackdropColor(unpack(C.buttonHover)) end
  end)
  return b
end

local frame=CreateFrame("Frame","PaladinBuffAssistantFrame",UIParent,"BackdropTemplate")
local function SaveFramePosition()
  local point,_,relativePoint,x,y=frame:GetPoint(1)
  DB.position={point=point or "CENTER",relativePoint=relativePoint or point or "CENTER",x=x or 0,y=y or 0}
end
local function RestoreFramePosition()
  frame:ClearAllPoints()
  local p=DB.position
  if type(p)=="table" and type(p.point)=="string" and type(p.relativePoint)=="string" and type(p.x)=="number" and type(p.y)=="number" then
    frame:SetPoint(p.point,UIParent,p.relativePoint,p.x,p.y)
  else
    frame:SetPoint("CENTER")
  end
end
DB.panelWidth=math.max(360,math.min(480,tonumber(DB.panelWidth) or 390))
DB.panelHeight=math.max(520,math.min(680,tonumber(DB.panelHeight) or 520))
DB.panelAlpha=math.max(0.55,math.min(1,tonumber(DB.panelAlpha) or 1))
DB.compact=DB.compact==true
local profileAliases={raid25="raid20",dungeon="group5"}
DB.profile=profileAliases[DB.profile] or DB.profile
DB.profile=({group5=true,raid10=true,raid20=true,raid40=true})[DB.profile] and DB.profile or "raid10"
frame:SetSize(DB.panelWidth,DB.panelHeight); RestoreFramePosition()
frame:SetMovable(true); frame:EnableMouse(true); frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart",frame.StartMoving)
frame:SetScript("OnDragStop",function(self) self:StopMovingOrSizing(); SaveFramePosition() end)
Skin(frame,C.bg); frame:SetAlpha(DB.panelAlpha); frame:SetScale(DB.compact and 0.9 or 1); frame:Hide()

local header=CreateFrame("Frame",nil,frame,"BackdropTemplate")
header:SetPoint("TOPLEFT",1,-1); header:SetPoint("TOPRIGHT",-1,-1); header:SetHeight(56)
Skin(header,C.header)
local accent=header:CreateTexture(nil,"ARTWORK")
accent:SetTexture("Interface/Buttons/WHITE8X8")
accent:SetPoint("TOPLEFT",0,0); accent:SetPoint("BOTTOMLEFT",0,0); accent:SetWidth(3)
accent:SetVertexColor(unpack(C.accent))
local title=header:CreateFontString(nil,"OVERLAY","GameFontNormalLarge")
SetFontStyle(title,16,"OUTLINE",C.text)
title:SetPoint("TOPLEFT",14,-10); title:SetText(Text("title"))
local subtitle=header:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(subtitle,9,"",C.muted)
subtitle:SetPoint("TOPLEFT",title,"BOTTOMLEFT",0,-4); subtitle:SetText(Text("subtitle"))
local close=CreateFrame("Button",nil,frame,"UIPanelCloseButton")
close:SetPoint("TOPRIGHT",-2,-2); close:SetScript("OnClick",function() frame:Hide() end)
local langButton, announceButton, requestButton, classButton, needsButton, soundButton, nextButton, resetButton, settingsButton
local settingsPanel, profileButton, compactButton, widthButton, heightButton, alphaButton, positionButton, closeSettingsButton
local UpdateRosterScrollSize
settingsButton=MakeButton(frame,24,20,"...",function() if settingsPanel:IsShown() then settingsPanel:Hide() else settingsPanel:Show() end end)
settingsButton:SetPoint("RIGHT",close,"LEFT",-2,0)

local profileNames={group5="5",raid10="10",raid20="20",raid40="40"}
local profileOrder={"group5","raid10","raid20","raid40"}
local profileLimits={group5=5,raid10=10,raid20=20,raid40=40}
local classFilterIndex=1
local needsOnly=false
local processedCycle={}
local cycleProcessed=0
local classFilters={"ALL","WARRIOR","PALADIN","HUNTER","ROGUE","PRIEST","SHAMAN","MAGE","WARLOCK","DRUID","DEATHKNIGHT"}
if DB.soundWarnings==nil then DB.soundWarnings=true end
local warningState={}
-- Short-lived per-target assignment state; pruned to the current group every update.
local assignmentState={}
local lastWarningSound=0
local function PlayExpiryWarning()
  if not DB.soundWarnings or not PlaySoundFile then return end
  local now=GetTime()
  if now-lastWarningSound<4 then return end
  lastWarningSound=now
  PlaySoundFile("Sound\\Interface\\RaidWarning.ogg")
end
local function CheckExpiryWarnings(unit,buffs)
  local thresholds={300,120,60}
  for _,short in ipairs({"BoK","BoM","BoW"}) do
    local buff=buffs[short]
    if buff and buff.seconds and buff.seconds>0 then
      for _,threshold in ipairs(thresholds) do
        local key=unit..":"..short..":"..threshold
        if buff.seconds<=threshold and warningState[key]~=buff.expiration then
          warningState[key]=buff.expiration or true
          PlayExpiryWarning()
        end
      end
    else
      for _,threshold in ipairs(thresholds) do
        warningState[unit..":"..short..":"..threshold]=nil
      end
    end
  end
end
local pendingRequests = {}
local ADDON_PREFIX="PBA1"
local peerLastSeen={}
local peerRoles={}
local lastClaimBroadcast=0
local ownGUID=UnitGUID("player")
local function GroupChannel()
  if GetNumRaidMembers and GetNumRaidMembers()>0 then return "RAID" end
  if GetNumPartyMembers and GetNumPartyMembers()>0 then return "PARTY" end
  return nil
end
local function FindGroupPaladin(sender)
  local unit=FindGroupUnitByName(sender)
  if not unit then return nil end
  local _,class=UnitClass(unit)
  return unit,class,UnitGUID(unit)
end
local function GetPaladinRole()
  if not GetTalentTabInfo then return "BALANCED" end
  local activeGroup=GetActiveTalentGroup and GetActiveTalentGroup() or 1
  local bestRole,bestPoints="BALANCED",-1
  local roleByTab={[1]="HOLY",[2]="PROTECTION",[3]="RETRIBUTION"}
  for tab=1,3 do
    local ok,_,_,points=pcall(GetTalentTabInfo,tab,false,false,activeGroup)
    points=ok and (tonumber(points) or 0) or 0
    if points>bestPoints then bestPoints=points; bestRole=roleByTab[tab] end
  end
  if bestPoints<=0 then return "BALANCED" end
  return bestRole
end
local function ReceivePeerClaims(message,sender)
  local kind,senderGUID,role=message:match("^([H])|([^|]+)|?(.*)$")
  if kind~="H" or not senderGUID then return end
  local _,class,actualGUID=FindGroupPaladin(sender)
  if class~="PALADIN" or actualGUID~=senderGUID or senderGUID==ownGUID then return end
  peerLastSeen[senderGUID]=GetTime()
  if role=="HOLY" or role=="PROTECTION" or role=="RETRIBUTION" then
    peerRoles[senderGUID]=role
  else
    peerRoles[senderGUID]="BALANCED"
  end
end
local function BroadcastPeerClaims(entries)
  local channel=GroupChannel()
  if not channel or not SendAddonMessage then return end
  ownGUID=ownGUID or UnitGUID("player")
  if not ownGUID then return end
  local now=GetTime()
  if now-lastClaimBroadcast<10 then return end
  lastClaimBroadcast=now
  SendAddonMessage(ADDON_PREFIX,"H|"..ownGUID.."|"..GetPaladinRole(),channel)
end
local function ActivePaladins()
  ownGUID=ownGUID or UnitGUID("player")
  local roster={}
  local present={}
  local total=(GetNumRaidMembers and GetNumRaidMembers()>0) and GetNumRaidMembers() or ((GetNumPartyMembers and GetNumPartyMembers()>0) and GetNumPartyMembers()+1 or 1)
  for i=1,total do
    local unit
    if GetNumRaidMembers and GetNumRaidMembers()>0 then unit="raid"..i
    elseif i==1 then unit="player"
    else unit="party"..(i-1) end
    if UnitExists(unit) then
      local _,class=UnitClass(unit)
      local guid=UnitGUID(unit)
      if class=="PALADIN" and guid then present[guid]=true end
    end
  end
  local _,ownClass=UnitClass("player")
  if ownGUID and ownClass=="PALADIN" then
    roster[#roster+1]={guid=ownGUID,role=GetPaladinRole(),isPlayer=true}
  end
  local now=GetTime()
  for guid,seen in pairs(peerLastSeen) do
    if present[guid] and now-seen<30 then
      roster[#roster+1]={guid=guid,role=peerRoles[guid] or "BALANCED"}
    else
      peerLastSeen[guid]=nil
      peerRoles[guid]=nil
    end
  end
  table.sort(roster,function(a,b) return a.guid<b.guid end)
  return roster
end
local function RolePreference(role)
  if role=="HOLY" then return {"BoW","BoK","BoM"} end
  if role=="PROTECTION" then return {"BoK","BoM","BoW"} end
  if role=="RETRIBUTION" then return {"BoM","BoK","BoW"} end
  return {}
end
local function AssignmentOrder(class,role)
  local result,seen={},{}
  local function add(key)
    if key and not seen[key] then result[#result+1]=key; seen[key]=true end
  end
  for _,key in ipairs(RolePreference(role)) do add(key) end
  local first,second=string.match(Suggested(class),"(%w+)%s*/%s*(%w+)")
  add(first); add(second)
  add("BoK"); add("BoM"); add("BoW")
  return result
end
local function AssignedBlessing(class,buffs,paladins)
  if buffs.unavailable then return nil end
  -- Aura source GUIDs are read from this target's current aura snapshot only.
  -- No long-lived aura/GUID registry is created.
  local occupied={}
  for _,key in ipairs({"BoK","BoM","BoW"}) do
    local aura=buffs[key]
    if aura and aura.casterGUID then
      for _,paladin in ipairs(paladins) do
        if paladin.guid==aura.casterGUID then occupied[paladin.guid]=key; break end
      end
    end
  end
  -- A paladin who already supplied a blessing to this target has spent their slot.
  -- If the local player's own blessing is nearly expired, only that same blessing
  -- may be recommended for refresh.
  local own=buffs.ownBlessing and buffs[buffs.ownBlessingShort]
  if own then
    if own.seconds and own.seconds>0 and own.seconds<=300 then return buffs.ownBlessingShort end
    return nil
  end
  for _,paladin in ipairs(paladins) do
    if not occupied[paladin.guid] then
      for _,key in ipairs(AssignmentOrder(class,paladin.role)) do
        if not buffs[key] then
          occupied[paladin.guid]=key
          if paladin.isPlayer then return key end
          break
        end
      end
    end
  end
  return nil
end
local function UpdateLabels()
  title:SetText(Text("title")); subtitle:SetText(Text("subtitle"))
  if langButton then langButton:SetText(Text("language")) end
  if announceButton then announceButton:SetText(Text("announce")) end
  if requestButton then requestButton:SetText(#pendingRequests > 0 and (Text("requests")..": "..#pendingRequests) or Text("requestNone")) end
  if classButton then
    local token=classFilters[classFilterIndex]
    local label=(token=="ALL") and Text("allClasses") or (Text("classNames")[token] or token)
    classButton:SetText(string.format(Text("classFilter"),label))
  end
  if needsButton then needsButton:SetText(needsOnly and Text("allPlayers") or Text("issuesOnly")) end
  if nextButton then nextButton:SetText(Text("nextTarget")) end
  if resetButton then resetButton:SetText(Text("resetCycle")) end
  if soundButton then soundButton:SetText(DB.soundWarnings and Text("soundOn") or Text("soundOff")) end
  if settingsButton then settingsButton:SetText("...") end
  if profileButton then profileButton:SetText(string.format(Text("profile"),(profileNames[DB.profile] or "10").." "..Text("players"))) end
  if compactButton then compactButton:SetText(string.format(Text("compact"),DB.compact and Text("on") or Text("off"))) end
  if widthButton then widthButton:SetText(string.format(Text("width"),DB.panelWidth)) end
  if heightButton then heightButton:SetText(string.format(Text("height"),DB.panelHeight)) end
  if alphaButton then alphaButton:SetText(string.format(Text("opacity"),math.floor(DB.panelAlpha*100+0.5))) end
  if positionButton then positionButton:SetText(Text("resetPosition")) end
  if closeSettingsButton then closeSettingsButton:SetText(Text("closeSettings")) end
end
langButton=MakeButton(frame,48,22,Text("language"),function()
  DB.language=(DB.language=="en") and "ru" or "en"
  UpdateLabels()
  if frame:IsShown() then PBA.Update() end
end)
langButton:SetPoint("TOPRIGHT",-38,-63)

settingsPanel=CreateFrame("Frame",nil,frame,"BackdropTemplate")
settingsPanel:SetSize(194,184)
settingsPanel:SetPoint("TOPRIGHT",frame,"TOPRIGHT",-8,-58)
Skin(settingsPanel,C.panel)
settingsPanel:SetFrameStrata("DIALOG")
settingsPanel:Hide()
local settingsTitle=settingsPanel:CreateFontString(nil,"OVERLAY","GameFontNormal")
SetFontStyle(settingsTitle,12,"OUTLINE",C.accent)
settingsTitle:SetPoint("TOPLEFT",10,-9)
settingsTitle:SetText(Text("settings"))
local function ApplyWindowSettings()
  frame:SetSize(DB.panelWidth,DB.panelHeight)
  frame:SetAlpha(DB.panelAlpha)
  frame:SetScale(DB.compact and 0.9 or 1)
  if UpdateRosterScrollSize then UpdateRosterScrollSize() end
  if frame:IsShown() then PBA.Update() end
  UpdateLabels()
end
profileButton=MakeButton(settingsPanel,174,20,"",function()
  local index=1
  for i,key in ipairs(profileOrder) do if key==DB.profile then index=i; break end end
  index=index%#profileOrder+1
  DB.profile=profileOrder[index]
  local sizes={group5={390,520},raid10={400,540},raid20={420,560},raid40={440,580}}
  DB.panelWidth=sizes[DB.profile][1]; DB.panelHeight=sizes[DB.profile][2]
  ApplyWindowSettings()
end)
profileButton:SetPoint("TOPLEFT",10,-28)
compactButton=MakeButton(settingsPanel,174,20,"",function()
  DB.compact=not DB.compact; ApplyWindowSettings()
end)
compactButton:SetPoint("TOPLEFT",10,-51)
widthButton=MakeButton(settingsPanel,174,20,"",function()
  DB.panelWidth=DB.panelWidth>=460 and 360 or math.min(480,DB.panelWidth+20)
  ApplyWindowSettings()
end)
widthButton:SetPoint("TOPLEFT",10,-74)
heightButton=MakeButton(settingsPanel,174,20,"",function()
  DB.panelHeight=DB.panelHeight>=660 and 520 or math.min(680,DB.panelHeight+40)
  ApplyWindowSettings()
end)
heightButton:SetPoint("TOPLEFT",10,-97)
alphaButton=MakeButton(settingsPanel,174,20,"",function()
  DB.panelAlpha=DB.panelAlpha>=0.95 and 0.85 or (DB.panelAlpha>=0.8 and 0.7 or 1)
  ApplyWindowSettings()
end)
alphaButton:SetPoint("TOPLEFT",10,-120)
positionButton=MakeButton(settingsPanel,174,20,"",function()
  DB.position=nil; RestoreFramePosition()
end)
positionButton:SetPoint("TOPLEFT",10,-143)
closeSettingsButton=MakeButton(settingsPanel,174,18,"",function() settingsPanel:Hide() end)
closeSettingsButton:SetPoint("TOPLEFT",10,-165)

local info=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(info,9,"",C.muted)
info:SetPoint("TOPLEFT",14,-66); info:SetText(Text("hint"))
local peerInfo=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(peerInfo,9,"",C.accent)
peerInfo:SetPoint("TOPRIGHT",-14,-66); peerInfo:SetText(string.format(Text("peerStatus"),0))
local coverage=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(coverage,10,"",C.text)
coverage:SetPoint("TOPLEFT",14,-80); coverage:SetText("")
local coordination=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(coordination,9,"",C.muted)
coordination:SetPoint("TOPLEFT",14,-116); coordination:SetText("")
local dashboard=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(dashboard,9,"",C.accent)
dashboard:SetPoint("TOPLEFT",14,-132); dashboard:SetText("")
classButton=MakeButton(frame,112,18,"",function()
  classFilterIndex=classFilterIndex%#classFilters+1
  UpdateLabels(); PBA.Update()
end)
classButton:SetPoint("TOPLEFT",12,-96)
needsButton=MakeButton(frame,112,18,"",function()
  needsOnly=not needsOnly
  UpdateLabels(); PBA.Update()
end)
needsButton:SetPoint("TOPLEFT",130,-96)
soundButton=MakeButton(frame,112,18,"",function()
  DB.soundWarnings=not DB.soundWarnings
  UpdateLabels()
end)
soundButton:SetPoint("TOPLEFT",248,-96)
local rosterScroll=CreateFrame("ScrollFrame",nil,frame,"ScrollFrameTemplate")
rosterScroll:SetPoint("TOPLEFT",10,-150)
rosterScroll:SetPoint("BOTTOMRIGHT",-26,98)
rosterScroll:EnableMouseWheel(true)
local rosterContent=CreateFrame("Frame",nil,rosterScroll)
rosterContent:SetSize(1,800)
rosterScroll:SetScrollChild(rosterContent)
rosterScroll:SetScript("OnMouseWheel",function(self,delta)
  local current=self:GetVerticalScroll() or 0
  local maximum=self:GetVerticalScrollRange() or 0
  self:SetVerticalScroll(math.max(0,math.min(maximum,current-delta*60)))
end)
local rows={}
for i=1,40 do
  local row=CreateFrame("Button",nil,rosterContent,"BackdropTemplate")
  row:SetHeight(19); row:SetPoint("TOPLEFT",0,-(i-1)*20); row:SetPoint("TOPRIGHT",-2,-(i-1)*20)
  Skin(row,(i%2==0) and C.panel or C.bg)
  local rowHighlight=row:CreateTexture(nil,"HIGHLIGHT")
  rowHighlight:SetAllPoints()
  rowHighlight:SetTexture("Interface/Buttons/WHITE8X8")
  rowHighlight:SetVertexColor(unpack(C.rowHover))
  local name=row:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
  SetFontStyle(name,9,"",C.text)
  name:SetPoint("LEFT",8,0); name:SetWidth(124); name:SetJustifyH("LEFT")
  local buffs = {}
  -- Ask the Forever client for each spell's actual icon texture.
  -- This avoids hard-coded WotLK icon guesses and follows the client's spell data.
  for j, spell in ipairs({20217,19740,19742}) do
    local short = ({"BoK","BoM","BoW"})[j]
    local spellName = SpellName(spell)
    -- Secure action button: a real click casts this blessing on the current target.
    -- Select a player row first; secure attributes cannot be changed during combat.
    local holder = CreateFrame("Button",nil,row,"SecureActionButtonTemplate")
    holder:SetSize(48,18)
    holder:RegisterForClicks("AnyUp")
    holder:SetAttribute("type","spell")
    holder:SetAttribute("spell",spell)
    holder:SetAttribute("unit","target")
    holder:SetPoint("LEFT",name,"RIGHT",4+(j-1)*50,0)
    local icon = holder:CreateTexture(nil,"ARTWORK")
    icon:SetSize(16,16); icon:SetPoint("LEFT",0,0)
    local iconTexture = SpellIcon(spell)
    icon:SetTexture(iconTexture or "Interface/Icons/INV_Misc_QuestionMark")
    local timer = holder:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    SetFontStyle(timer,9,"",C.text)
    timer:SetPoint("LEFT",icon,"RIGHT",2,0); timer:SetWidth(30); timer:SetJustifyH("LEFT")
    local source = holder:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
    SetFontStyle(source,8,"OUTLINE",C.accent)
    source:SetPoint("TOPRIGHT",icon,"TOPRIGHT",2,3)
    source:SetWidth(9); source:SetJustifyH("RIGHT")
    holder:SetScript("OnEnter",function(self)
      GameTooltip:SetOwner(self,"ANCHOR_RIGHT")
      GameTooltip:SetText(short.." - "..(spellName or "Blessing"))
      local current=row.unit and PBA.lastEntriesByUnit and PBA.lastEntriesByUnit[row.unit]
      local aura=current and current.buffs and current.buffs[short]
      if aura then
        if aura.isOwn then
          GameTooltip:AddLine(Text("sourceYou"),0.35,0.88,0.62,true)
        elseif aura.fromOtherPaladin and aura.casterName then
          GameTooltip:AddLine(string.format(Text("sourcePaladin"),aura.casterName),0.35,0.88,0.82,true)
        elseif aura.fromOtherPaladin then
          GameTooltip:AddLine(Text("sourceUnknown"),0.35,0.88,0.82,true)
        elseif aura.caster then
          GameTooltip:AddLine(Text("sourceUnknown"),0.75,0.75,0.75,true)
        end
      elseif current and current.recommendation==short then
        GameTooltip:AddLine(string.format(Text("assignedToYou"),short),0.35,0.88,0.62,true)
      end
      GameTooltip:AddLine(Text("selectHint"),0.7,0.8,0.8,true)
      GameTooltip:Show()
    end)
    holder:SetScript("OnLeave",function() GameTooltip:Hide() end)
    buffs[j]={icon=icon,timer=timer,source=source,short=short,button=holder}
  end
  local range=row:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
  SetFontStyle(range,8,"",C.muted)
  range:SetPoint("RIGHT",-5,0); range:SetWidth(68); range:SetJustifyH("RIGHT")
  rows[i]={frame=row,name=name,buffs=buffs,range=range,unit=nil}
end
UpdateRosterScrollSize=function()
  local width=math.max(100,(rosterScroll:GetWidth() or 0)-24)
  rosterContent:SetWidth(width)
  rosterContent:SetHeight(#rows*20)
  if rosterScroll.UpdateScrollChildRect then rosterScroll:UpdateScrollChildRect() end
end
rosterScroll:SetScript("OnSizeChanged",function() if UpdateRosterScrollSize then UpdateRosterScrollSize() end end)
UpdateRosterScrollSize()
announceButton=MakeButton(frame,170,26,Text("announce"),function()
  local channel
  if GetNumRaidMembers and GetNumRaidMembers()>0 then channel="RAID"
  elseif GetNumPartyMembers and GetNumPartyMembers()>0 then channel="PARTY"
  else channel="SAY" end
  SendChatMessage(Text("announceText"),channel)
end)
announceButton:SetPoint("BOTTOMLEFT",14,12)
requestButton=MakeButton(frame,174,26,Text("requestNone"),function()
  if #pendingRequests == 0 then return end
  local request=table.remove(pendingRequests,1)
  local foundUnit=FindGroupUnitByName(request.sender)
  if foundUnit then
    TargetUnit(foundUnit)
    DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..Text("requestSelected")..request.short.." — "..request.sender)
  else
    DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..request.sender.." is not in your current group.")
  end
  UpdateLabels()
end)
requestButton:SetPoint("BOTTOMRIGHT",-14,12)
local cycleInfo=frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
SetFontStyle(cycleInfo,9,"",C.muted)
cycleInfo:SetPoint("BOTTOM",0,70); cycleInfo:SetText("")
nextButton=MakeButton(frame,142,24,Text("nextTarget"),function()
  local candidates={}
  for _,entry in ipairs(PBA.lastEntries or {}) do
    local key=UnitGUID(entry.unit) or entry.name
    local recommendation=entry.recommendation
    local classMatches=(classFilters[classFilterIndex]=="ALL" or entry.class==classFilters[classFilterIndex])
    local issueMatches=(not needsOnly or entry.hasIssue)
    if recommendation and not processedCycle[key] and classMatches and issueMatches then
      candidates[#candidates+1]={entry=entry,key=key,recommendation=recommendation}
    end
  end
  table.sort(candidates,function(a,b)
    if a.entry.expiring~=b.entry.expiring then return a.entry.expiring end
    if a.entry.priority~=b.entry.priority then return a.entry.priority>b.entry.priority end
    local ar=(a.entry.range==Text("inRange")) and 0 or 1
    local br=(b.entry.range==Text("inRange")) and 0 or 1
    if ar~=br then return ar<br end
    return (a.entry.name or "")<(b.entry.name or "")
  end)
  local choice=candidates[1]
  if not choice then
    DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..Text("noPending"))
    return
  end
  processedCycle[choice.key]=true
  cycleProcessed=cycleProcessed+1
  TargetUnit(choice.entry.unit)
  DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..string.format(Text("nextSelected"),choice.entry.name,choice.recommendation))
  PBA.Update()
end)
nextButton:SetPoint("BOTTOM",frame,"BOTTOM",-48,38)
resetButton=MakeButton(frame,88,24,Text("resetCycle"),function()
  processedCycle={}
  cycleProcessed=0
  DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..Text("cycleCleared"))
  PBA.Update()
end)
resetButton:SetPoint("LEFT",nextButton,"RIGHT",6,0)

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

  -- Build a snapshot first, then sort players who need their class-priority
  -- blessings to the top. This only changes display order, never unit IDs.
  local entries={}
  local liveUnits={}
  local liveTargets={}
  for _,unit in ipairs(units) do
    if UnitExists(unit) then
      liveUnits[unit]=true
      local guid=UnitGUID(unit)
      liveTargets[guid or UnitCharacterName(unit) or unit]=true
      local name=UnitCharacterName(unit) or "?"
      local _,class=UnitClass(unit)
      local buffTimes=BlessingStatus(unit)
      entries[#entries+1]={
        unit=unit, name=name, class=class, buffs=buffTimes,
        priority=BuffPriority(class,buffTimes),
      }
    end
  end
  -- Prune transient UI caches against the current group. These tables must not
  -- retain departed players' GUIDs or unit-token warning keys.
  for key in pairs(processedCycle) do
    if not liveTargets[key] then processedCycle[key]=nil end
  end
  for key in pairs(warningState) do
    local unit=key:match("^([^:]+):")
    if not unit or not liveUnits[unit] then warningState[key]=nil end
  end
  local activePaladins=ActivePaladins()
  for _,entry in ipairs(entries) do
    entry.range=UnitRange(entry.unit)
    entry.expiring=HasExpiringBuff(entry.buffs)
    activePaladins.assigned={}
    entry.recommendation=AssignedBlessing(entry.class,entry.buffs,activePaladins)
    entry.assignmentCount=#activePaladins
    entry.hasIssue=(entry.recommendation~=nil or entry.expiring or entry.range==Text("outRange"))
  end
  -- Track only assignments made to this paladin. A task completes when its aura
  -- appears (or a refresh extends the recorded expiration). No chat claims or
  -- permanent GUID history are needed; entries are pruned to live group members.
  for _,entry in ipairs(entries) do
    local targetKey=UnitGUID(entry.unit) or entry.name
    for _,short in ipairs({"BoK","BoM","BoW"}) do
      local key=targetKey..":"..short
      local state=assignmentState[key]
      local aura=entry.buffs[short]
      if state and state.status=="pending" and aura then
        local refreshed=(state.baselineExpiration and aura.expiration and aura.expiration>state.baselineExpiration+5)
        if not state.baselineExpiration or refreshed then
          state.status="completed"
          state.completedExpiration=aura.expiration
          state.completedBy=aura.isOwn and (UnitCharacterName("player") or "you") or (aura.casterName or "?")
        end
      elseif state and state.status=="completed" then
        if not aura or (state.completedExpiration and aura.expiration and aura.expiration<state.completedExpiration-5) then
          assignmentState[key]=nil
          state=nil
        end
      end
      if state and state.status=="pending" and entry.recommendation~=short then
        assignmentState[key]=nil
        state=nil
      end
      if entry.recommendation==short and not state then
        assignmentState[key]={targetKey=targetKey,short=short,status="pending",baselineExpiration=aura and aura.expiration}
        state=assignmentState[key]
      end
      if state then
        entry.assignmentStatuses=entry.assignmentStatuses or {}
        entry.assignmentStatuses[short]=state
      end
    end
  end
  for key,state in pairs(assignmentState) do
    if not liveTargets[state.targetKey] then assignmentState[key]=nil end
  end
  BroadcastPeerClaims(entries)
  table.sort(entries,function(a,b)
    if a.expiring~=b.expiring then return a.expiring end
    if a.priority~=b.priority then return a.priority>b.priority end
    local ar=(a.range==Text("inRange")) and 0 or 1
    local br=(b.range==Text("inRange")) and 0 or 1
    if ar~=br then return ar<br end
    return (a.name or "") < (b.name or "")
  end)
  PBA.lastEntries=entries
  PBA.lastEntriesByUnit={}
  for _,entry in ipairs(entries) do PBA.lastEntriesByUnit[entry.unit]=entry end

  local count=#entries
  local needsBuff=0
  local covered=0
  local knownAuraCount=0
  local buffCounts={BoK=0,BoM=0,BoW=0}
  local missingCounts={BoK=0,BoM=0,BoW=0}
  local expiringCounts={BoK=0,BoM=0,BoW=0}
  local paladinCount=0
  local filtered={}
  for _,entry in ipairs(entries) do
    if entry.class=="PALADIN" then paladinCount=paladinCount+1 end
    if not entry.buffs.unavailable then
      knownAuraCount=knownAuraCount+1
      if entry.priority>0 then needsBuff=needsBuff+1 else covered=covered+1 end
    end
    for short in pairs(buffCounts) do
      local aura=entry.buffs[short]
      if aura then
        buffCounts[short]=buffCounts[short]+1
        if aura.seconds and aura.seconds>0 and aura.seconds<=300 then expiringCounts[short]=expiringCounts[short]+1 end
      elseif not entry.buffs.unavailable then
        missingCounts[short]=missingCounts[short]+1
      end
    end
    CheckExpiryWarnings(entry.unit,entry.buffs)
    local classMatches=(classFilters[classFilterIndex]=="ALL" or entry.class==classFilters[classFilterIndex])
    local needsMatches=(not needsOnly or entry.hasIssue)
    if classMatches and needsMatches then filtered[#filtered+1]=entry end
  end
  local displayed=0
  local displayLimit=profileLimits[DB.profile] or 10
  for _,entry in ipairs(filtered) do
    if displayed<displayLimit then
      displayed=displayed+1
      if displayed<=#rows then
      local classColor=(entry.class and RAID_CLASS_COLORS[entry.class] and RAID_CLASS_COLORS[entry.class].colorStr) or "ffffff"
      local rangeText=entry.range
      local row=rows[displayed]
      local playerKey=UnitGUID(entry.unit) or entry.name
      local processedMark=processedCycle[playerKey] and "|cff777777✓ |r" or ""
      local taskDone=false
      for _,task in pairs(entry.assignmentStatuses or {}) do
        if task.status=="completed" then taskDone=true; break end
      end
      local taskMark=taskDone and "|cff35d6a8✓ |r" or ""
      row.name:SetText(processedMark..taskMark.."|cff"..classColor..entry.name.."|r")
      for _,cell in ipairs(row.buffs) do
        local buff=entry.buffs[cell.short]
        if entry.buffs.unavailable then
          cell.timer:SetText("?")
          cell.timer:SetTextColor(0.65,0.65,0.65)
          cell.source:SetText("")
          cell.icon:SetAlpha(0.28)
        elseif buff then
          cell.timer:SetText(buff.text..(buff.greater and Text("greaterMark") or ""))
          if buff.isOwn then
            cell.source:SetText(Text("sourceOwnMark")); cell.source:SetTextColor(0.35,0.88,0.62)
          elseif buff.fromOtherPaladin then
            cell.source:SetText(Text("sourcePaladinMark")); cell.source:SetTextColor(0.35,0.88,0.82)
          elseif buff.caster then
            cell.source:SetText(Text("sourceUnknownMark")); cell.source:SetTextColor(0.72,0.72,0.72)
          else
            cell.source:SetText("")
          end
          if buff.seconds and buff.seconds<=120 then
            cell.timer:SetTextColor(0.98,0.34,0.30)
          elseif buff.seconds and buff.seconds<=600 then
            cell.timer:SetTextColor(0.96,0.75,0.28)
          else
            cell.timer:SetTextColor(0.35,0.88,0.62)
          end
          cell.icon:SetAlpha(1)
        else
          cell.timer:SetText("--")
          cell.timer:SetTextColor(0.52,0.56,0.58)
          if entry.recommendation==cell.short then
            cell.source:SetText(Text("assignMark")); cell.source:SetTextColor(0.35,0.88,0.62)
          else
            cell.source:SetText("")
          end
          cell.icon:SetAlpha(0.28)
        end
      end
      local rangeColor=(rangeText==Text("inRange")) and {0.33,0.85,0.60} or ((rangeText==Text("outRange")) and {0.95,0.40,0.36} or {0.82,0.69,0.36})
      row.range:SetText(rangeText)
      row.range:SetTextColor(unpack(rangeColor))
      row.unit=entry.unit
      row.frame:SetScript("OnClick",function(self)
        if self.unit and UnitExists(self.unit) then TargetUnit(self.unit) end
      end)
      row.frame:SetScript("OnEnter",function(self)
        if not self.unit or not UnitExists(self.unit) then return end
        local _,unitClass=UnitClass(self.unit)
        GameTooltip:SetOwner(self,"ANCHOR_RIGHT")
        GameTooltip:SetText(UnitCharacterName(self.unit) or "?")
        GameTooltip:AddLine(Text("suggestion")..Suggested(unitClass),0.35,0.88,0.82)
        local tracked=PBA.lastEntriesByUnit and PBA.lastEntriesByUnit[self.unit]
        if tracked and tracked.assignmentStatuses then
          for _,short in ipairs({"BoK","BoM","BoW"}) do
            local task=tracked.assignmentStatuses[short]
            if task and task.status=="completed" then
              GameTooltip:AddLine(string.format(Text("taskDone"),task.completedBy or "?").." ("..short..")",0.35,0.88,0.62,true)
            elseif task then
              GameTooltip:AddLine(string.format(Text("taskPending"),short),0.96,0.75,0.28,true)
            end
          end
        end
        GameTooltip:Show()
      end)
      row.frame:SetScript("OnLeave",function() GameTooltip:Hide() end)
      row.frame:Show()
      end
    end
  end
  for i=displayed+1,#rows do
    rows[i].name:SetText(""); rows[i].range:SetText(""); rows[i].unit=nil
    for _,cell in ipairs(rows[i].buffs) do cell.timer:SetText(""); cell.source:SetText(""); cell.icon:SetAlpha(0.28) end
    rows[i].frame:Hide()
  end
  info:SetText(string.format(Text("group"),count).."  |  "..string.format(Text("needsBuff"),needsBuff))
  local percent=(knownAuraCount>0) and math.floor(covered*100/knownAuraCount+0.5) or 0
  coverage:SetText(string.format(Text("coverage"),covered,knownAuraCount,percent).."  |  "..string.format(Text("buffCounts"),buffCounts.BoK,buffCounts.BoM,buffCounts.BoW))
  coordination:SetText(string.format(Text("coordination"),paladinCount,missingCounts.BoK,missingCounts.BoM,missingCounts.BoW))
  dashboard:SetText(string.format(Text("dashboard"),buffCounts.BoK,count,buffCounts.BoM,count,buffCounts.BoW,count,expiringCounts.BoK+expiringCounts.BoM+expiringCounts.BoW))
  local activePeers=0
  for guid,seen in pairs(peerLastSeen) do
    if GetTime()-seen<30 then activePeers=activePeers+1 else peerLastSeen[guid]=nil; peerRoles[guid]=nil end
  end
  peerInfo:SetText(string.format(Text("peerStatus"),activePeers))
  local eligible,pendingTasks,completedTasks=0,0,0
  for _,entry in ipairs(entries) do
    if entry.recommendation then eligible=eligible+1 end
  end
  for _,task in pairs(assignmentState) do
    if task.status=="completed" then completedTasks=completedTasks+1 else pendingTasks=pendingTasks+1 end
  end
  cycleInfo:SetText(string.format(Text("cycleProgress"),cycleProcessed,eligible,pendingTasks,completedTasks))
  UpdateLabels()
end

frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("UNIT_AURA")
frame:RegisterEvent("CHAT_MSG_WHISPER")
frame:RegisterEvent("CHAT_MSG_ADDON")
if RegisterAddonMessagePrefix then RegisterAddonMessagePrefix(ADDON_PREFIX) end
frame:SetScript("OnEvent",function(_,event,arg1,arg2,arg3,arg4)
  if event=="CHAT_MSG_ADDON" then
    if arg1==ADDON_PREFIX and arg2 then
      ReceivePeerClaims(arg2,arg4)
      if frame:IsShown() then PBA.Update() end
    end
  elseif event=="CHAT_MSG_WHISPER" then
    local message, sender = arg1, arg2
    local command=string.upper((message or ""):match("^%s*(%S+)%s*$") or "")
    local aliases={BOK="BoK",KINGS="BoK",BOM="BoM",MIGHT="BoM",BOW="BoW",WISDOM="BoW"}
    local short=aliases[command]
    if short and sender and sender~="" then
      pendingRequests[#pendingRequests+1]={sender=sender,short=short}
      if #pendingRequests>20 then table.remove(pendingRequests,1) end
      UpdateLabels()
      DEFAULT_CHAT_FRAME:AddMessage("|cff35d6c8PBA:|r "..sender.." requested "..short..". Click the request button to select them.")
    end
  elseif event~="UNIT_AURA" or (arg1 and (arg1=="player" or arg1:match("^party") or arg1:match("^raid"))) then
    PBA.Update()
  end
end)
local refreshElapsed = 0
frame:SetScript("OnUpdate",function(_,elapsed)
  refreshElapsed = refreshElapsed + elapsed
  if refreshElapsed >= 1 then
    refreshElapsed = 0
    PBA.Update()
  end
end)

SLASH_PALADINBUFFASSISTANT1="/pba"
SlashCmdList.PALADINBUFFASSISTANT=function()
  if frame:IsShown() then frame:Hide() else frame:Show(); PBA.Update() end
end
UpdateLabels()

-- Draggable minimap launcher: left-click toggles the panel, right-click opens settings.
local minimapButton
local function UpdateMinimapButtonPosition()
  if not minimapButton or not Minimap then return end
  local angle=math.rad(tonumber(DB.minimapAngle) or 220)
  minimapButton:ClearAllPoints()
  minimapButton:SetPoint("CENTER",Minimap,"CENTER",math.cos(angle)*80,math.sin(angle)*80)
end
if Minimap then
  DB.minimapAngle=tonumber(DB.minimapAngle) or 220
  minimapButton=CreateFrame("Button","PaladinBuffAssistantMinimapButton",Minimap)
  minimapButton:SetSize(32,32)
  minimapButton:SetFrameStrata("MEDIUM")
  minimapButton:SetFrameLevel(8)
  minimapButton:EnableMouse(true)
  minimapButton:RegisterForClicks("LeftButtonUp","RightButtonUp")
  minimapButton:RegisterForDrag("LeftButton")
  local icon=minimapButton:CreateTexture(nil,"BACKGROUND")
  icon:SetSize(20,20); icon:SetPoint("CENTER",0,1)
  icon:SetTexture("Interface/Icons/Spell_Holy_SealOfWisdom")
  local border=minimapButton:CreateTexture(nil,"OVERLAY")
  border:SetSize(52,52); border:SetPoint("TOPLEFT")
  border:SetTexture("Interface/Minimap/MiniMap-TrackingBorder")
  local highlight=minimapButton:CreateTexture(nil,"HIGHLIGHT")
  highlight:SetAllPoints()
  highlight:SetTexture("Interface/Minimap/UI-Minimap-ZoomButton-Highlight")
  highlight:SetBlendMode("ADD")
  minimapButton:SetScript("OnClick",function(_,button)
    if button=="RightButton" then
      if not frame:IsShown() then frame:Show(); PBA.Update() end
      settingsPanel:Show()
    elseif frame:IsShown() then
      frame:Hide()
    else
      frame:Show(); PBA.Update()
    end
  end)
  minimapButton:SetScript("OnDragStart",function(self)
    self:SetScript("OnUpdate",function()
      local mx,my=Minimap:GetCenter()
      local px,py=GetCursorPosition()
      local scale=Minimap:GetEffectiveScale() or 1
      px,py=px/scale,py/scale
      DB.minimapAngle=math.deg(math.atan2(py-my,px-mx))
      UpdateMinimapButtonPosition()
    end)
  end)
  minimapButton:SetScript("OnDragStop",function(self) self:SetScript("OnUpdate",nil) end)
  minimapButton:SetScript("OnEnter",function(self)
    GameTooltip:SetOwner(self,"ANCHOR_LEFT")
    GameTooltip:SetText(Text("minimapTitle"))
    GameTooltip:AddLine(Text("minimapLeft"),0.7,0.8,0.8)
    GameTooltip:AddLine(Text("minimapRight"),0.7,0.8,0.8)
    GameTooltip:AddLine(Text("minimapDrag"),0.7,0.8,0.8)
    GameTooltip:Show()
  end)
  minimapButton:SetScript("OnLeave",function() GameTooltip:Hide() end)
  UpdateMinimapButtonPosition()
end


