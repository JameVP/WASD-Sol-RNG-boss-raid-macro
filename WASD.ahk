#SingleInstance Force
SetKeyDelay, 1
SetMouseDelay, 1
SendMode Input
BossText80 := "Boss HP is nearing 80%!"
BossText60 := "Boss HP is approaching 60%!"
BossText40 := "Boss HP is getting low (40%)!"
BossText20 := "Boss HP is critical (20%)!"
BossText0  := "Finish it!"
startTick := A_TickCount
;========================
; Variables
;========================
ActiveAura := "None"
LastAura := ""
;place2
DefaultArchangelF := 9.1
DefaultNeferkhafF := 11
DefaultOblivionF := 17.3
DefaultImpeachedF := 9.5
DefaultImpeachF := 9.5
DefaultGenesisF := 11
DefaultBloodlustF := 7
DefaultAegisF := 22.5
DefaultAegisWaterGunF := 22.5
DefaultRunicE := 6.5
DefaultRunicF := 8.5
DefaultAstralZodiacF := 9.5
DefaultAstralZodiacR := 32.2
DefaultAstralZodiacT := 30.4
DefaultLumenpoolF := 12.2
DefaultLumenpoolV := 30
DefaultLumenpoolT := 27.5
DefaultChillsearE := 8.5
DefaultChillsearF := 14.5
DefaultChillsearR := 32
DefaultPythiosE := 15.6
DefaultPythiosF := 17.7
DefaultPythiosR := 33.3
DefaultPixelationE := 5.5
DefaultPixelationF := 13.4
DefaultPixelationT := 19
DefaultEquinoxE := 9.5
DefaultEquinoxF := 21.7
DefaultEquinoxT := 36.5
DefaultLuminosityET := 11
DefaultLuminosityF := 17.4
DefaultLuminosityR := 34.1
DefaultLuminosityE := 6.5
DefaultLuminosityT := 10.2
DefaultEdenE := 7.2
DefaultEdenF := 13
DefaultEdenR := 43.3
DefaultEdenT := 8.5
DefaultEdenV := 65
;DefaultBlossomFrozenX :=   ;8.4
DefaultBlossomFrozenF := 12.2
DefaultGlockF := 2.6
DefaultGlockE := 5.4
;========================
; Skill Variables
;========================
LeftMouseList := ""
RightMouseList := ""
; Dash Q
OldSkillQHotkey := ""

; Skill Slot 1
Slot1Hotkey := ""
OldSlot1Hotkey := ""
Slot1NotifyVisible := false
Slot1LastUse := 0
Slot1Notified := false
Slot1HalfNotified := false
Slot1HalfNotifyVisible := false
; Skill Slot 2
Slot2Hotkey := ""
OldSlot2Hotkey := ""
Slot2NotifyVisible := false
Slot2LastUse := 0
Slot2Notified := false
Slot2HalfNotified := false
Slot2HalfNotifyVisible := false
; Skill Slot 3
Slot3Hotkey := ""
OldSlot3Hotkey := ""
Slot3NotifyVisible := false
Slot3LastUse := 0
Slot3Notified := false
Slot3HalfNotified := false
Slot3HalfNotifyVisible := false
; Skill Slot 4
Slot4Hotkey := ""
OldSlot4Hotkey := ""
Slot4NotifyVisible := false
Slot4LastUse := 0
Slot4Notified := false
Slot4HalfNotified := false
Slot4HalfNotifyVisible := false
; Skill Slot 5
Slot5Hotkey := ""
OldSlot5Hotkey := ""
Slot5NotifyVisible := false
Slot5LastUse := 0
Slot5Notified := false
Slot5HalfNotified := false
Slot5HalfNotifyVisible := false
; Skill Slot 6
Slot6Hotkey := ""
OldSlot6Hotkey := ""
Slot6NotifyVisible := false
Slot6LastUse := 0
Slot6Notified := false
Slot6HalfNotified := false
Slot6HalfNotifyVisible := false
;boss hp

HP80Ran := false
HP60Ran := false
HP40Ran := false
HP20Ran := false
HP0Ran := false
HalfBar := Round(0.17209 * A_ScreenWidth + 84.76)
BarY := Round(A_ScreenHeight / 12 + 23)

CenterX := A_ScreenWidth // 2

HP80 := Round(CenterX + HalfBar * 0.6)
HP60 := Round(CenterX + HalfBar * 0.2)
HP50 := Round(CenterX)
HP40 := Round(CenterX - HalfBar * 0.2)
HP20 := Round(CenterX - HalfBar * 0.6)
HP0 := Round(CenterX - HalfBar)
;========================
; INI
;========================
SaveSettings()
{
    global

    Gui, Submit, NoHide

    IniWrite,%ActiveAura%,%IniFile%,General,Aura
    IniWrite,%BGColor%,%IniFile%,General,BGColor
    IniWrite,%BGColorName%,%IniFile%,General,BGColorName

    IniWrite,%NotificationWidth%,%IniFile%,Notification,Width
    IniWrite,%NotificationHeight%,%IniFile%,Notification,Height
    IniWrite,%NotificationX%,%IniFile%,Notification,X
    IniWrite,%NotificationY%,%IniFile%,Notification,Y
    IniWrite,%NotificationDuration%,%IniFile%,Notification,Duration
    IniWrite,%NotificationSpacing%,%IniFile%,Notification,Spacing
    IniWrite,%PreNotifyTime%,%IniFile%,Notification,PreNotifyTime
    IniWrite,%Transparency%,%IniFile%,Notification,Transparency
    IniWrite,%BossRange%,%IniFile%,Notification,BossRange
    IniWrite,%BossDuration%,%IniFile%,Notification,BossDuration

    IniWrite,%SkillQHotkey%,%IniFile%,Hotkeys,DashQ

    IniWrite,%CurrentLeft%,%IniFile%,Mouse,Left
    IniWrite,%CurrentRight%,%IniFile%,Mouse,Right

    Loop 6
{
    IniWrite, % Slot%A_Index%Hotkey, %IniFile%, Slot%A_Index%, Hotkey
    IniWrite, % Slot%A_Index%Color, %IniFile%, Slot%A_Index%, Color
}
}
LoadSettings()
{
    global

    IniRead,ActiveAura,%IniFile%,General,Aura,None
    IniRead,BGColor,%IniFile%,General,BGColor,EEEEEE
    IniRead,BGColorName,%IniFile%,General,BGColorName,Gray

    IniRead,NotificationWidth,%IniFile%,Notification,Width,35
    IniRead,NotificationHeight,%IniFile%,Notification,Height,35
    IniRead,NotificationX,%IniFile%,Notification,X, % (A_ScreenWidth - 35) // 2 + 35
    IniRead,NotificationY,%IniFile%,Notification,Y, % (A_ScreenHeight - 35) // 2 - 10
    IniRead,NotificationDuration,%IniFile%,Notification,Duration,15000
    IniRead,NotificationSpacing,%IniFile%,Notification,Spacing,12
    IniRead,PreNotifyTime,%IniFile%,Notification,PreNotifyTime,1000
    IniRead,Transparency,%IniFile%,Notification,Transparency,120
    IniRead,BossRange,%IniFile%,Notification,BossRange, % Round(HalfBar * 0.135)
    IniRead,BossDuration,%IniFile%,Notification,BossDuration,67676
    IniRead,SkillQHotkey,%IniFile%,Hotkeys,DashQ,

    IniRead,CurrentLeft,%IniFile%,Mouse,Left,None
    IniRead,CurrentRight,%IniFile%,Mouse,Right,None

    Loop 6
{
    IniRead, Slot%A_Index%Hotkey, %IniFile%, Slot%A_Index%, Hotkey,
}
IniRead, Slot1Color, %IniFile%, Slot1, Color, 39FF14
IniRead, Slot2Color, %IniFile%, Slot2, Color, FFFF00
IniRead, Slot3Color, %IniFile%, Slot3, Color, 00E5FF
IniRead, Slot4Color, %IniFile%, Slot4, Color, FF8C00
IniRead, Slot5Color, %IniFile%, Slot5, Color, FF1493
IniRead, Slot6Color, %IniFile%, Slot6, Color, FFFFFF
}
IniFile := A_ScriptDir "\WASD.ini"
    LoadSettings()
;========================
; GUI
;========================

Gui, Font, s10
Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x10 y10 w180 h90, Auras
Gui, Font, s10 cBlack
;place
Gui, Add, DropDownList, x25 y40 w150 vActiveAura gUpdateSettings, None|Archangel|Luminosity|Neferkhaf|AstralZodiac|Lumenpool|Impeached|Impeach|Genesis|Chillsear|Oblivion|Runic|Pixelation|Eden|Bloodlust|Equinox|Aegis|AegisWaterGun|Pythios|BlossomFrozen|Glock(tf man)
Gui, Font, s10 c6655ff
Gui, Add, Text, x10 y210 w190 h47 BackgroundTrans, Ctrl + Q = Reload`nCtrl + R = Rejoin`nCtrl + B = Special Start!
Gui, Add, Text, x207 y219 w170 h90 BackgroundTrans, Press Ctrl only in a Hotkey field to clear it (set to None).
Gui, Font, s10 cBlack

Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x10 y110 w180 h90, Auto
Gui, Font, s10 cBlack
Gui, Add, Checkbox, x25 y130 w18 h15 vMinigameToggle gUpdateSettings
Gui, Font, s10 cFFA500
Gui, Add, Text, x45 y130, Minigame
Gui, Font, s10 cBlack
Gui, Add, Checkbox, x25 y150 w18 h15 vNotificationToggle gUpdateSettings
Gui, Font, s10 cFFA500
Gui, Add, Text, x45 y150, Notification
Gui, Font, s10 cBlack
Gui, Add, Checkbox, x25 y170 w18 h15 vBossHPToogle gUpdateSettings
Gui, Font, s10 cFFA500
Gui, Add, Text, x45 y170, BossHP
Gui, Font, s10 cBlack
Gui, Add, Text, x115 y118 w1 h83 +0x11
Gui, Add, Checkbox, x120 y130 w15 h15 vStartToogle gUpdateSettings
Gui, Font, s10 c00CC00
Gui, Add, Text, x135 y130, Start!
Gui, Font, s10 cBlack
Gui, Add, Checkbox, x120 y170 w15 h15 vSuperStartToogle gUpdateSettings
Gui, Add, Text, x135 y170 w20 h20 BackgroundTrans c0xFF2D55, S
Gui, Add, Text, x144 y170 w20 h20 BackgroundTrans c0xFF9500, t
Gui, Add, Text, x148 y170 w20 h20 BackgroundTrans c0x34C759, a
Gui, Add, Text, x156 y170 w20 h20 BackgroundTrans c0x007AFF, r
Gui, Add, Text, x162 y170 w20 h20 BackgroundTrans c0xAF52DE, t
Gui, Add, Text, x167 y170 w20 h20 BackgroundTrans c0xFF2D55, !

;Notify Setting
Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x22 y264 w560 h80, Notify Setting
Gui, Font, s10 cBlack
Gui, Add, Text, x32 y287, Width:
Gui, Add, Edit, x72 y284 w45 Number vNotificationWidth gUpdateSettings, %NotificationWidth%

Gui, Add, Text, x122 y287, Height:
Gui, Add, Edit, x167 y284 w45 Number vNotificationHeight gUpdateSettings, %NotificationHeight%

Gui, Font, s8 cTeal
Gui, Add, Text, x220 y289, Notification Size(px)
Gui, Font, s10 cBlack

Gui, Add, Text, x32 y317, X:

Gui, Add, Edit, x72 y314 w45 Number vNotificationX gUpdateSettings, %NotificationX%

Gui, Add, Text, x122 y317, Y:
Gui, Add, Edit, x167 y314 w45 Number vNotificationY gUpdateSettings, %NotificationY%

Gui, Font, s8 cTeal
Gui, Add, Text, x220 y319, Notification Coordinate
Gui, Font, s10 cBlack

Gui, Add, Text, x356 y273 w1 h73 +0x11
Gui, Add, Text, x365 y317, Duration:
Gui, Add, Edit, x425 y314 w45 Number vNotificationDuration gUpdateSettings, %NotificationDuration%

Gui, Font, s8 cTeal
Gui, Add, Text, x475 y289, Gap Between GUI
Gui, Font, s10 cBlack

Gui, Add, Text, x365 y287, Spacing:
Gui, Add, Edit, x425 y284 w45 Number vNotificationSpacing gUpdateSettings, %NotificationSpacing%

Gui, Font, s10 cTeal
Gui, Add, Text, x475 y317, (ms)
Gui, Font, s10 cBlack
;Pre-Notify
Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x22 y344 w560 h55, Pre-Notify Setting
Gui, Font, s10 cBlack
Gui, Add, Text, x32 y367, Pre-Notify:
Gui, Add, Edit, x129 y364 w45 Number vPreNotifyTime gUpdateSettings, %PreNotifyTime%

Gui, Font, s10 cTeal
Gui, Add, Text, x180 y367, In advance (ms)
Gui, Font, s10 cBlack
Gui, Add, Text, x307 y352 w1 h49 +0x11
Gui, Add, Text, x332 y367, Transparency:
Gui, Add, Edit, x429 y364 w45 Number vTransparency gUpdateSettings, %Transparency%

Gui, Font, s10 cTeal
Gui, Add, Text, x480 y367, 0->255
Gui, Font, s10 cBlack
;Notify boss
Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x22 y400 w560 h80, Boss HP Notify
Gui, Font, s10 cBlack
Gui, Add, Text, x32 y423, Range:
Gui, Add, Edit, x92 y420 w45 Number vBossRange gUpdateSettings, %BossRange%

Gui, Font, s10 cTeal
Gui, Add, Text, x145 y423, % "Pixels before phases(max " Round(HalfBar * 0.4)") (Defaut " Round(HalfBar * 0.135)")"
Gui, Font, s10 cBlack

Gui, Add, Text, x32 y453, Duration:
Gui, Add, Edit, x92 y450 w45 Number vBossDuration gUpdateSettings, %BossDuration%

Gui, Font, s10 cTeal
Gui, Add, Text, x145 y453, (ms)
Gui, Font, s10 cBlack

;BGcolor
Gui, Add, GroupBox, x486 y483 w96 h60, Gui Color

Gui, Add, DropDownList, x490 y507 w80 vBGColorName gChangeBGColor, Gray|Green|Blue1|Blue2|Purple1|Purple2|Pink|Red|Orange|Yellow
;aura
Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x200 y0 w382 h258, Aura Skills
Gui, Font, s10 cBlack

Gui, Font, s10 cFF3333
Gui, Add, GroupBox, x22 y483 w460 h60, Mouse Button Assignments
Gui, Font, s10 cBlack

Gui, Add, Text, x37 y510, Left Button
Gui, Add, DropDownList, x102 y507 w140 vLeftMouseSkill gUpdateMouseSkills

Gui, Add, Text, x252 y510, Right Button
Gui, Add, DropDownList, x327 y507 w140 vRightMouseSkill gUpdateMouseSkills

Gui, Add, Text, x388 y25 vHotKeyLabel, HotKey
Gui, Add, Text, x450 y25 vCoolDownLabel, CD(s)
Gui, Add, Text, x490 y8 w1 h252 +0x11
Gui, Add, Text, x510 y25, Orb HP
Gui, Font, s10 cteal
Gui, Add, Text, x503 y55 , 1P : 12000
Gui, Add, Text, x503 y80 , 2P : 19800
Gui, Add, Text, x503 y105 , 3P : 27600
Gui, Add, Text, x503 y130 , 4P : 35400
Gui, Font, s10 cBlack
Gui, Add, Button, x500 y165 w70 h40 gResetSettings, Reset Settings
Gui, Font, s10 c0000FF
Gui, Add, Text, x505 y215 w60 h30, JameVP was here !
Gui, Font, s10 cBlack

; Dash Q (top)
Gui, Add, Text, x210 y25 vLabelQ, Dash Q
Gui, Add, Hotkey, x280 y23 w69 vSkillQHotkey gUpdateSettings, %SkillQHotkey%

; Skill Slot 1
Gui, Add, Text, x210 y55 vSlot1Label, Skill 1
Gui, Add, Edit, x280 y52 w67 vSlot1Color gUpdatePreview, %Slot1Color%
Gui, Add, Progress, x350 y55 w20 h20 vSlot1Preview c%Slot1Color%, 100
Gui, Add, Hotkey, x375 y53 w69 vSlot1Hotkey gUpdateSettings, %Slot1Hotkey%
Gui, Add, Edit, x450 y52 w34 vSlot1Cooldown gUpdateSettings, %Slot1Cooldown%

; Skill Slot 2
Gui, Add, Text, x210 y85 vSlot2Label, Skill 2
Gui, Add, Edit, x280 y82 w67 vSlot2Color gUpdatePreview, %Slot2Color%
Gui, Add, Progress, x350 y85 w20 h20 vSlot2Preview c%Slot2Color%, 100
Gui, Add, Hotkey, x375 y83 w69 vSlot2Hotkey gUpdateSettings, %Slot2Hotkey%
Gui, Add, Edit, x450 y82 w34 vSlot2Cooldown gUpdateSettings, %Slot2Cooldown%

; Skill Slot 3
Gui, Add, Text, x210 y115 vSlot3Label, Skill 3
Gui, Add, Edit, x280 y112 w67 vSlot3Color gUpdatePreview, %Slot3Color%
Gui, Add, Progress, x350 y115 w20 h20 vSlot3Preview c%Slot3Color%, 100
Gui, Add, Hotkey, x375 y113 w69 vSlot3Hotkey gUpdateSettings, %Slot3Hotkey%
Gui, Add, Edit, x450 y112 w34 vSlot3Cooldown gUpdateSettings, %Slot3Cooldown%

; Skill Slot 4
Gui, Add, Text, x210 y145 vSlot4Label, Skill 4
Gui, Add, Edit, x280 y142 w67 vSlot4Color gUpdatePreview, %Slot4Color%
Gui, Add, Progress, x350 y145 w20 h20 vSlot4Preview c%Slot4Color%, 100
Gui, Add, Hotkey, x375 y143 w69 vSlot4Hotkey gUpdateSettings, %Slot4Hotkey%
Gui, Add, Edit, x450 y142 w34 vSlot4Cooldown gUpdateSettings, %Slot4Cooldown%

; Skill Slot 5
Gui, Add, Text, x210 y175 vSlot5Label, Skill 5
Gui, Add, Edit, x280 y172 w67 vSlot5Color gUpdatePreview, %Slot5Color%
Gui, Add, Progress, x350 y175 w20 h20 vSlot5Preview c%Slot5Color%, 100
Gui, Add, Hotkey, x375 y173 w69 vSlot5Hotkey gUpdateSettings, %Slot5Hotkey%
Gui, Add, Edit, x450 y172 w34 vSlot5Cooldown gUpdateSettings, %Slot5Cooldown%

; Skill Slot 6
Gui, Add, Text, x210 y205 vSlot6Label, Skill 6
Gui, Add, Edit, x280 y202 w67 vSlot6Color gUpdatePreview, %Slot6Color%
Gui, Add, Progress, x350 y205 w20 h20 vSlot6Preview c%Slot6Color%, 100
Gui, Add, Hotkey, x375 y203 w69 vSlot6Hotkey gUpdateSettings, %Slot6Hotkey%
Gui, Add, Edit, x450 y202 w34 vSlot6Cooldown gUpdateSettings, %Slot6Cooldown%



Gui, Color, %BGColor%
GuiControl, ChooseString, BGColorName, %BGColorName%
Gui, Show, w600 h550, WASD
GuiControl, ChooseString, ActiveAura, %ActiveAura%
GuiControl,, MinigameToggle, %MinigameToggle%
GuiControl,, NotificationToggle, %NotificationToggle%

GuiControl,, LeftMouseSkill, %CurrentLeft%
GuiControl,, RightMouseSkill, %CurrentRight%
GuiControl,, SkillQHotkey, %SkillQHotkey%

Loop 6
    GuiControl,, Slot%A_Index%Hotkey, % Slot%A_Index%Hotkey
Gosub, UpdatePreview
Gosub, UpdateSettings
return

;========================
; GUI Labels
;========================
ChangeBGColor:
Gui, Submit, NoHide
Colors := {}
Colors["Gray"]    := "EEEEEE" ; Default
Colors["Green"]   := "d9ead3" ; Mint
Colors["Blue1"]    := "d0e0e3" ; Light Blue
Colors["Blue2"]    := "ddebf7" ; Ice Blue
Colors["Purple1"]  := "d9d2e9" ; Lilac
Colors["Purple2"]  := "e4dfec" ; Lavender
Colors["Pink"]    := "ead1dc" ; Soft Pink
Colors["Red"]     := "f4cccc" ; Light Coral
Colors["Orange"]  := "fce5cd" ; Peach
Colors["Yellow"]  := "fff2cc" ; Cream

BGColor := Colors[BGColorName]
Gui, Color, %BGColor%
SaveSettings()
return
ResetSettings:
if FileExist(IniFile)
    FileDelete, %IniFile%
Reload
return
GuiClose:
ExitApp
return
UpdateSettings:
Gui, Submit, NoHide
; Remove previous Q hotkey
if (OldSkillQHotkey != "" && OldSkillQHotkey != SkillQHotkey)
    Hotkey, %OldSkillQHotkey%, SkillQ, Off

if (ActiveAura != "None")
{
    if (SkillQHotkey != "")
    {
        if (IsHotkeyAvailable(SkillQHotkey, "SkillQ"))
        {
            Hotkey, %SkillQHotkey%, SkillQ, On
            OldSkillQHotkey := SkillQHotkey
        }
    }
}
else
{
    if (OldSkillQHotkey != "")
        Hotkey, %OldSkillQHotkey%, SkillQ, Off
}
if (ActiveAura != LastAura)
{
    LastAura := ActiveAura
    UpdateAuraGUI()

}

Loop 6
    UpdateSlotHotkey(A_Index)
if (StartToogle || SuperStartToogle) {
    WinActivate, ahk_exe RobloxPlayerBeta.exe
    Sleep 500
    PixelGetColor, temp, 0, 0, RGB
        if (temp = "0xFFFFFF") {
            OrginalFullScreen := true
            Send {F11 Down}
            Sleep 300
            Send {F11 Up}
        }
if (SuperStartToogle)
{
MinigameToggle := 1
NotificationToggle := 1
BossHPToogle := 1

GuiControl,, MinigameToggle, 1
GuiControl,, NotificationToggle, 1
GuiControl,, BossHPToogle, 1

SuperStartToogle := 0
GuiControl,, SuperStartToogle, 0
Gui, Submit, NoHide
}
if (MinigameToggle) {

    CenterX := Round(A_ScreenWidth // 2)
    CenterY := Round( A_ScreenHeight // 2)
    left1   := CenterX
    right1  := CenterX + 25
    left2   := CenterX-250
    right2  := CenterX-250 + 25
    left3   := CenterX+250
    right3  := CenterX+250 + 25
    left4   := CenterX-500
    right4  := CenterX-500 + 25
    left5   := CenterX+500
    right5  := CenterX+500 + 25
    SetTimer, FindMinigame, 50
} else {
    SetTimer, FindMinigame, Off
}
if (NotificationToggle) {
    Loop 6 {
    Slot%A_Index%Notified := true
    }
    SetTimer, CheckCooldowns, 200
} else {
    SetTimer, CheckCooldowns, Off
}
if (BossHPToogle) {
    SetTimer, BossHPWarn, 1500
} else {
    SetTimer, BossHPWarn, Off
}
if (LeftMouseSkill != "None") {
    Hotkey, ~LButton, MouseSkillLB, On
}
if (RightMouseSkill != "None") {
    Hotkey, ~RButton, MouseSkillRB, On
}
}
SaveSettings()
return
UpdatePreview:
Gui, Submit, NoHide
GuiControl, +c%Slot1Color%, Slot1Preview
GuiControl, +c%Slot2Color%, Slot2Preview
GuiControl, +c%Slot3Color%, Slot3Preview
GuiControl, +c%Slot4Color%, Slot4Preview
GuiControl, +c%Slot5Color%, Slot5Preview
GuiControl, +c%Slot6Color%, Slot6Preview
SaveSettings()
return

UpdateMouseSkills:
Gui, Submit, NoHide
CurrentLeft := LeftMouseSkill
CurrentRight := RightMouseSkill
; Remove old bindings
Hotkey, ~LButton, MouseSkillLB, Off
Hotkey, ~RButton, MouseSkillRB, Off

SaveSettings()
return
;========================
; blank
;========================
ExecuteSlot1:
ExecuteSlot(1)
return

ExecuteSlot2:
ExecuteSlot(2)
return

ExecuteSlot3:
ExecuteSlot(3)
return

ExecuteSlot4:
ExecuteSlot(4)
return

ExecuteSlot5:
ExecuteSlot(5)
return

ExecuteSlot6:
ExecuteSlot(6)
return





SkillQ:
    Send, q
return

MouseSkillLB:
ExecuteMouseSkill(LeftMouseSkill)
return

MouseSkillRB:
ExecuteMouseSkill(RightMouseSkill)
return

;========================
; blank
;========================

CheckCooldowns:
Loop 6
{
    if (!Slot%A_Index%Enabled)
        continue

    if (Slot%A_Index%Notified)
        continue

    elapsed := A_TickCount - Slot%A_Index%LastUse
    cooldown := Slot%A_Index%Cooldown * 1000

if (!Slot%A_Index%HalfNotified && elapsed >= cooldown - PreNotifyTime)
{
    ShowHalfNotification(A_Index, Slot%A_Index%Color)
    Slot%A_Index%HalfNotified := true
}

if (elapsed >= cooldown)
{
    if (Slot%A_Index%HalfNotifyVisible)
        HideHalfNotification(A_Index)

    ShowNotification(A_Index, Slot%A_Index%Color)
    Slot%A_Index%Notified := true
}


}
return
;place3

FindMinigame:
{
MinigameCount := 0
CoordMode, Mouse, Client
CoordMode, Pixel, Client


PixelSearch, px, py, left1, CenterY, right1, CenterY, 0x310000, 5, Fast RGB
if (ErrorLevel = 0) {
    MinigameCount++
}
PixelSearch, px, py, left2, CenterY, right2, CenterY, 0x310000, 5, Fast RGB
if (ErrorLevel = 0) {
    MinigameCount++
}
PixelSearch, px, py, left3, CenterY, right3, CenterY, 0x310000, 5, Fast RGB
if (ErrorLevel = 0) {
    MinigameCount++
}
PixelSearch, px, py, left4, CenterY, right4, CenterY, 0x390000, 5, Fast RGB
if (ErrorLevel = 0) {
    MinigameCount++
}
PixelSearch, px, py, left5, CenterY, right5, CenterY, 0x390000, 5, Fast RGB
if (ErrorLevel = 0) {
    MinigameCount++
}

if (MinigameCount >= 4) {
    Send, wasdwasdwasdwasdwasd
    Sleep, 2000
}
}
return


;========================
; Skill
;========================
IsHotkeyAvailable(NewHotkey, IgnoreHotkey)
{
    global SkillQHotkey
    global Slot1Hotkey
    global Slot2Hotkey
    global Slot3Hotkey
    global Slot4Hotkey
    global Slot5Hotkey
    global Slot6Hotkey
    if (NewHotkey = "")
        return false

    if (IgnoreHotkey != "SkillQ"
    && NewHotkey = SkillQHotkey)
        return false

    if (IgnoreHotkey != "Slot1"
    && NewHotkey = Slot1Hotkey)
        return false
    if (IgnoreHotkey != "Slot2"
    && NewHotkey = Slot2Hotkey)
        return false
    if (IgnoreHotkey != "Slot3"
    && NewHotkey = Slot3Hotkey)
        return false
    if (IgnoreHotkey != "Slot4"
    && NewHotkey = Slot4Hotkey)
        return false
    if (IgnoreHotkey != "Slot5"
    && NewHotkey = Slot5Hotkey)
        return false
    if (IgnoreHotkey != "Slot6"
    && NewHotkey = Slot6Hotkey)
        return false

    return true
}

UpdateSlotHotkey(slot)
{
    global

    OldHotkey := OldSlot%slot%Hotkey
    NewHotkey := Slot%slot%Hotkey
    Enabled := Slot%slot%Enabled
    Label := "ExecuteSlot" slot

    if (OldHotkey != "" && OldHotkey != NewHotkey)
        Hotkey, %OldHotkey%, %Label%, Off

    if (Enabled)
    {
        if (NewHotkey != "")
        {
            if (IsHotkeyAvailable(NewHotkey, "Slot" slot))
            {
                if (StartToogle || SuperStartToogle) {
                Hotkey, %NewHotkey%, %Label%, On
                OldSlot%slot%Hotkey := NewHotkey
            }
            }
        }
    }
    else
    {
        if (OldHotkey != "")
            Hotkey, %OldHotkey%, %Label%, Off
    }
}
HideSkillControls()
{
    GuiControl, Hide, HotKeyLabel
    GuiControl, Hide, CooldownLabel
    GuiControl, Hide, LabelQ
    GuiControl, Hide, SkillQHotkey

    Loop, 6
    {
        GuiControl, Hide, % "Slot" A_Index "Label"
        GuiControl, Hide, % "Slot" A_Index "Color"
        GuiControl, Hide, % "Slot" A_Index "Preview"
        GuiControl, Hide, % "Slot" A_Index "Hotkey"
        GuiControl, Hide, % "Slot" A_Index "Cooldown"
    }
}

SetupSlot(slot, text, cooldown)
{

    GuiControl,, % "Slot" slot "Cooldown", %cooldown%
    GuiControl,, % "Slot" slot "Label", %text%

    GuiControl, Show, % "Slot" slot "Label"
    GuiControl, Show, % "Slot" slot "Color"
    GuiControl, Show, % "Slot" slot "Preview"
    GuiControl, Show, % "Slot" slot "Hotkey"
    GuiControl, Show, % "Slot" slot "Cooldown"
}

ShowDashQ()
{
    GuiControl,, LabelQ, Dash Q
    GuiControl, Show, LabelQ
    GuiControl, Show, SkillQHotkey

    GuiControl, Show, HotKeyLabel
    GuiControl, Show, CooldownLabel
}

UpdateMouseDropdowns()
{
    global

    GuiControl,, LeftMouseSkill, |%LeftMouseList%
    GuiControl,, RightMouseSkill, |%RightMouseList%

    GuiControl, ChooseString, LeftMouseSkill, %CurrentLeft%
    GuiControl, ChooseString, RightMouseSkill, %CurrentRight%
    Gosub, UpdateMouseSkills
}

;========================
; Notification
;========================

ShowNotification(slot, color)
{
    global

    offsets := [0,1,-1,2,-2,3]

    GuiName := "Slot" slot "Notify"

    Gui, %GuiName%:Destroy

    yPos := NotificationY + (NotificationHeight + NotificationSpacing) * offsets[slot]

    Gui, %GuiName%:+AlwaysOnTop -Caption +ToolWindow +Border

    if (SubStr(color,1,2)!="0x")
        color := "0x" color

    Gui, %GuiName%:Color, %color%
    Gui, %GuiName%:Show, x%NotificationX% y%yPos% w%NotificationWidth% h%NotificationHeight% NoActivate

    Slot%slot%NotifyVisible := true

    SetTimer, HideNotification%slot%, -%NotificationDuration%
}

ShowHalfNotification(slot, color)
{
    global

    offsets := [0,1,-1,2,-2,3]

    GuiName := "Slot" slot "HalfNotify"

    Gui, %GuiName%:Destroy

    yPos := NotificationY + (NotificationHeight + NotificationSpacing) * offsets[slot]

    Gui, %GuiName%:+AlwaysOnTop -Caption +ToolWindow +LastFound +Border

    if (SubStr(color,1,2)!="0x")
        color := "0x" color

    Gui, %GuiName%:Color, %color%
    Gui, %GuiName%:Show, x%NotificationX% y%yPos% w%NotificationWidth% h%NotificationHeight% NoActivate
    WinSet, Transparent, %Transparency%
    Slot%slot%HalfNotifyVisible := true

    SetTimer, HideHalfNotification%slot%, -%NotificationDuration%
}

HideNotification1:
HideNotification(1)
return
HideNotification2:
HideNotification(2)
return
HideNotification3:
HideNotification(3)
return
HideNotification4:
HideNotification(4)
return
HideNotification5:
HideNotification(5)
return
HideNotification6:
HideNotification(6)
return
HideNotification(slot)
{
    global

    GuiName := "Slot" slot "Notify"

    Gui, %GuiName%:Destroy

    Slot%slot%NotifyVisible := false
}

HideHalfNotification1:
HideHalfNotification(1)
return
HideHalfNotification2:
HideHalfNotification(2)
return
HideHalfNotification3:
HideHalfNotification(3)
return
HideHalfNotification4:
HideHalfNotification(4)
return
HideHalfNotification5:
HideHalfNotification(5)
return
HideHalfNotification6:
HideHalfNotification(6)
return
HideHalfNotification(slot)
{
    global

    GuiName := "Slot" slot "HalfNotify"

    Gui, %GuiName%:Destroy

    Slot%slot%HalfNotifyVisible := false
}

GiveCurrentHP() {
    global HP80, HP60, HP50, HP40, HP20, HP0, BarY, BossRange

    PixelSearch, px, py, %HP50%, % BarY+5, % HP50+10, % BarY+6, 0xFFFFFF, 10, Fast RGB
    if (ErrorLevel)
        return 67

    if (IsBossHPRed(HP80, BarY))
        return 80

    if (IsBossHPRed(HP60, BarY))
        return 60

    if (IsBossHPRed(HP40, BarY))
        return 40

    if (IsBossHPRed(HP20, BarY))
        return 20

    if (IsBossHPRed(HP0 + BossRange//2, BarY))
        return 0
}
IsBossHPRed(x, y) {
    PixelGetColor, color, %x%, %y%, RGB

    r := (color >> 16) & 0xFF
    g := (color >> 8) & 0xFF
    b := color & 0xFF

    return (r > 50)
}
BossHPWarn:
HP := GiveCurrentHP()

    if (HP = 80) {
    PixelSearch, px, py, HP80 + BossRange, BarY, HP80 + BossRange, BarY, 0x000000, 15, Fast RGB
        if (!ErrorLevel) {
            if (!HP80Ran && A_TickCount - startTick > 15000) {
            HP80Ran := true
            HP60Ran := false
            HP40Ran := false
            HP20Ran := false
            HP0Ran := false
            HP80Visible := true

            ShowBossNotify(BossText80, BossDuration)
            }
        }
    } else if (HP = 60) {
        PixelSearch, px, py, HP60 + BossRange, BarY, HP60 + BossRange, BarY, 0x000000, 15, Fast RGB
        if (!ErrorLevel) {
            if (!HP60Ran && A_TickCount - startTick > 20000) {
            HP60Ran := true
            HP80Ran := false
            HP40Ran := false
            HP20Ran := false
            HP0Ran := false
            HP60Visible := true

            ShowBossNotify(BossText60, BossDuration)
            }
        }
    } else if (HP = 40) {
        PixelSearch, px, py, HP40 + BossRange, BarY, HP40 + BossRange, BarY, 0x000000, 15, Fast RGB
        if (!ErrorLevel) {
            if (!HP40Ran && A_TickCount - startTick > 20000) {
            HP40Ran := true
            HP80Ran := false
            HP60Ran := false
            HP20Ran := false
            HP0Ran := false
            HP40Visible := true

            ShowBossNotify(BossText40, BossDuration)
            }
        }
    } else if (HP = 20) {
        PixelSearch, px, py, HP20 + BossRange, BarY, HP20 + BossRange, BarY, 0x000000, 15, Fast RGB
        if (!ErrorLevel) {
            if (!HP20Ran && A_TickCount - startTick > 20000) {
            HP20Ran := true
            HP80Ran := false
            HP60Ran := false
            HP40Ran := false
            HP0Ran := false
            HP20Visible := true

            ShowBossNotify(BossText20, BossDuration)
            }
        }
    } else if (HP = 0) {
        PixelSearch, px, py, HP0 + BossRange, BarY, HP0 + BossRange , BarY, 0x000000, 15, Fast RGB
        if (!ErrorLevel) {
            if (!HP0Ran && A_TickCount - startTick > 20000) {
            HP0Ran := true
            HP80Ran := false
            HP60Ran := false
            HP40Ran := false
            HP20Ran := false
            HP0Visible := true
            ShowBossNotify(BossText0, BossDuration)
            }
        }
    }
if (HP != 80 && HP != 67 && HP80Visible) {
    gosub, RemoveBossNotify
    HP80Visible := false
} else if (HP != 60 && HP != 67 && HP60Visible) {
    HP60Visible := false
    gosub, RemoveBossNotify
} else if (HP != 40 && HP != 67 && HP40Visible) {
    HP40Visible := false
    gosub, RemoveBossNotify
} else if (HP != 20 && HP != 67 && HP20Visible) {
    HP20Visible := false
    gosub, RemoveBossNotify
} else if (HP != 0 && HP != 67 && HP0Visible) {
    HP0Visible := false
    gosub, RemoveBossNotify
}
return

ShowBossNotify(Text, Duration := 1500)
{
    gosub, RemoveBossNotify
    ToolTip, %Text%
    SetTimer, RemoveBossNotify, Off
    SetTimer, RemoveBossNotify, -%Duration%
}

RemoveBossNotify:
ToolTip
return


;========================
; Aura
;========================
SetupArchangel()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Archangel F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1, "F", DefaultArchangelF)
}
SetupNeferkhaf()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Neferkhaf F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultNeferkhafF)
}
SetupOblivion()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Oblivion F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultOblivionF)
}
SetupImpeached()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Impeached F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultImpeachedF)
}
SetupImpeach()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Impeach F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultImpeachF)
}
SetupGenesis()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Genesis F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultGenesisF)
}
SetupBloodlust()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Bloodlust F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultBloodlustF)
}
SetupAegis()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|Aegis F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultAegisF)
}
SetupAegisWaterGun()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|AegisWaterGun F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultAegisWaterGunF)
}
SetupRunic()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true

    LeftMouseList := "None|Runic E|Runic F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultRunicE)
    SetupSlot(2,"F", DefaultRunicF)

}
SetupAstralZodiac()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|AstralZodiac F|AstralZodiac R|AstralZodiac T|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultAstralZodiacF)
    SetupSlot(2,"R", DefaultAstralZodiacR)
    SetupSlot(3,"T", DefaultAstralZodiacT)
}
SetupLumenpool()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|Lumenpool F|Lumenpool V|Lumenpool T|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultLumenpoolF)
    SetupSlot(2,"V", DefaultLumenpoolV)
    SetupSlot(3,"T", DefaultLumenpoolT)
}
SetupChillsear()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|Chillsear E|Chillsear F|Chillsear R|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultChillsearE)
    SetupSlot(2,"F", DefaultChillsearF)
    SetupSlot(3,"R", DefaultChillsearR)
}
SetupPythios()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|Pythios E|Pythios F|Pythios R|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultPythiosE)
    SetupSlot(2,"F", DefaultPythiosF)
    SetupSlot(3,"R", DefaultPythiosR)
}
SetupPixelation()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|Pixelation E|Pixelation F|Pixelation T|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultPixelationE)
    SetupSlot(2,"F", DefaultPixelationF)
    SetupSlot(3,"T", DefaultPixelationT)
}
SetupEquinox()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true

    LeftMouseList := "None|Equinox E|Equinox F|Equinox T|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultEquinoxE)
    SetupSlot(2,"F", DefaultEquinoxF)
    SetupSlot(3,"T", DefaultEquinoxT)
}
SetupLuminosity()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true
    Slot4Enabled := true
    Slot5Enabled := true

    LeftMouseList := "None|Luminosity F|Luminosity E|Luminosity T|Luminosity R|Luminosity ET|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"ET",DefaultLuminosityET)
    SetupSlot(2,"F", DefaultLuminosityF)
    SetupSlot(3,"R", DefaultLuminosityR)
    SetupSlot(4,"E", DefaultLuminosityE)
    SetupSlot(5,"T", DefaultLuminosityT)
}
SetupEden()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true
    Slot3Enabled := true
    Slot4Enabled := true
    Slot5Enabled := true

    LeftMouseList := "None|Eden E|Eden F|Eden R|Eden T|Eden V|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"E", DefaultEdenE)
    SetupSlot(2,"F", DefaultEdenF)
    SetupSlot(3,"R", DefaultEdenR)
    SetupSlot(4,"T", DefaultEdenT)
    SetupSlot(5,"V", DefaultEdenV)
}
SetupBlossomFrozen()
{
    global

    Slot1Enabled := true

    LeftMouseList := "None|BlossomFrozen F|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultBlossomFrozenF)
}
SetupGlock()
{
    global

    Slot1Enabled := true
    Slot2Enabled := true

    LeftMouseList := "None|Glock F|Glock E|Dash Q"
    RightMouseList := LeftMouseList

    ShowDashQ()

    SetupSlot(1,"F", DefaultGlockF)
    SetupSlot(2,"E", DefaultGlockE)
}

;place
ExecuteSlot(slot)
{
    global

    if (!MinigameToggle)
        return


    if (!Slot%slot%Enabled)
        return

    if (Slot%slot%NotifyVisible)
        HideNotification(slot)

    if (Slot%slot%HalfNotifyVisible)
        HideHalfNotification(slot)

    switch ActiveAura
    {
    case "Archangel":
        Gosub, ArchangelSlot%slot%

    case "Luminosity":
        Gosub, LuminositySlot%slot%

    case "Neferkhaf":
        Gosub, NeferkhafSlot%slot%

    case "AstralZodiac":
        Gosub, AstralZodiacSlot%slot%

    case "Lumenpool":
        Gosub, LumenpoolSlot%slot%

    case "Impeached":
        Gosub, ImpeachedSlot%slot%

    case "Impeach":
        Gosub, ImpeachSlot%slot%

    case "Genesis":
        Gosub, GenesisSlot%slot%

    case "Chillsear":
        Gosub, ChillsearSlot%slot%

    case "Oblivion":
        Gosub, OblivionSlot%slot%

    case "Runic":
        Gosub, RunicSlot%slot%

    case "Pixelation":
        Gosub, PixelationSlot%slot%

    case "Eden":
        Gosub, EdenSlot%slot%

    case "Bloodlust":
        Gosub, BloodlustSlot%slot%

    case "Equinox":
        Gosub, EquinoxSlot%slot%

    case "Aegis":
        Gosub, AegisSlot%slot%

    case "AegisWaterGun":
        Gosub, AegisWaterGunSlot%slot%

    case "Pythios":
        Gosub, PythiosSlot%slot%

    case "BlossomFrozen":
        Gosub, BlossomFrozenSlot%slot%

    case "Glock(tf man)":
        Gosub, GlockSlot%slot%
    }

    Slot%slot%LastUse := A_TickCount
    Slot%slot%Notified := false
    Slot%slot%HalfNotified := false
}

;place
UpdateAuraGUI()
{
    global ActiveAura
    global Slot1Enabled
    global Slot2Enabled
    global Slot3Enabled
    global Slot4Enabled
    global Slot5Enabled
    global Slot6Enabled
    global LeftMouseList
    global RightMouseList
    Loop 6
    Slot%A_Index%Enabled := false
    ; Hide everything first
        HideSkillControls()
    switch ActiveAura
{
    case "Archangel":
        SetupArchangel()

    case "Luminosity":
        SetupLuminosity()

    case "Neferkhaf":
        SetupNeferkhaf()

    case "AstralZodiac":
        SetupAstralZodiac()

    case "Lumenpool":
        SetupLumenpool()

    case "Impeached":
        SetupImpeached()

    case "Impeach":
        SetupImpeach()

    case "Genesis":
        SetupGenesis()

    case "Chillsear":
        SetupChillsear()

    case "Oblivion":
        SetupOblivion()

    case "Runic":
        SetupRunic()

    case "Pixelation":
        SetupPixelation()

    case "Eden":
        SetupEden()

    case "Bloodlust":
        SetupBloodlust()

    case "Equinox":
        SetupEquinox()

    case "Aegis":
        SetupAegis()

    case "AegisWaterGun":
        SetupAegisWaterGun()

    case "Pythios":
        SetupPythios()

    case "BlossomFrozen":
        SetupBlossomFrozen()

    case "Glock(tf man)":
        SetupGlock()
}

UpdateMouseDropdowns()
}

;place
ExecuteMouseSkill(skill)
{
    global MinigameToggle

    if (!MinigameToggle)
        return

    global ActiveAura

    switch skill
{
    case "Dash Q":
        if (ActiveAura != "None")
            Gosub, SkillQ

    case "Archangel F", "Neferkhaf F", "Impeached F", "Impeach F", "Genesis F", "Oblivion F", "Bloodlust F", "Aegis F", "AegisWaterGun F", "Runic E", "AstralZodiac F", "Lumenpool F", "Chillsear E", "Pixelation E", "Equinox E", "Pythios E", "Eden E", "Luminosity ET", "BlossomFrozen F", "Glock F":
        Gosub, ExecuteSlot1

    case "Runic F", "AstralZodiac R", "Lumenpool V", "Chillsear F", "Pixelation F", "Equinox F", "Pythios F", "Eden F", "Luminosity F", "Glock E":
        Gosub, ExecuteSlot2

    case "AstralZodiac T", "Lumenpool T", "Chillsear R", "Pixelation T", "Equinox T", "Pythios R", "Eden R", "Luminosity R":
        Gosub, ExecuteSlot3

    case "Luminosity E", "Eden T":
        Gosub, ExecuteSlot4

    case "Luminosity T", "Eden V":
        Gosub, ExecuteSlot5
}
}

;place1
ArchangelSlot1:
Send, f
return
NeferkhafSlot1:
Send, f
return
ImpeachedSlot1:
Send, f
return
ImpeachSlot1:
Send, f
return
GenesisSlot1:
Send, f
return
OblivionSlot1:
Send, f
return
BloodlustSlot1:
Send, f
return
AegisSlot1:
Send, f
return
AegisWaterGunSlot1:
Send, f
return

RunicSlot1:
Send, e
return
RunicSlot2:
Send, f
return

AstralZodiacSlot1:
Send, f
return
AstralZodiacSlot2:
Send, r
return
AstralZodiacSlot3:
Send, t
return

LumenpoolSlot1:
Send, f
return
LumenpoolSlot2:
Send, v
return
LumenpoolSlot3:
Send, t
return

ChillsearSlot1:
Send, e
return
ChillsearSlot2:
Send, f
return
ChillsearSlot3:
Send, r
return

PixelationSlot1:
Send, e
return
PixelationSlot2:
Send, f
return
PixelationSlot3:
Send, t
return

EquinoxSlot1:
Send, e
return
EquinoxSlot2:
Send, f
return
EquinoxSlot3:
Send, t
return

PythiosSlot1:
Send, e
return
PythiosSlot2:
Send, f
Sleep 1070
Send, f
return
PythiosSlot3:
Send, r
return

LuminositySlot1:
Send, e
Sleep 700
Send, t
return
LuminositySlot2:
Send, f
return
LuminositySlot3:
Send, r
return
LuminositySlot4:
Send, e
return
LuminositySlot5:
Send, t
return

EdenSlot1:
Send, e
return
EdenSlot2:
Send, f
return
EdenSlot3:
Send, r
return
EdenSlot4:
Send, t
return
EdenSlot5:
Send, v
return
;testing overworld
BlossomFrozenSlot1:
Send, f
return
GlockSlot1:
Send, f
return
GlockSlot2:
Send, e
return
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
^r::
Process, Close, RobloxPlayerBeta.exe
Run, roblox://placeId=15532962292
return
^q::
if (OrginalFullScreen) {
Send {F11 Down}
Sleep 300
Send {F11 Up}
}
Reload
return
^b::
GuiControl,, SuperStartToogle, 1
Gui, Submit, NoHide
gosub, UpdateSettings

return