; Keyboard shortcuts for TiviMate running in Windows Subsystem for Android (WSA)
;   Ctrl+Up / Ctrl+Down   volume up / down
;   Ctrl+M                mute / unmute
;   Ctrl+Left             Back
#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook true
InstallKeybdHook true

VolumeStep := 5                     ; percent per key press
WSA := "ahk_exe WsaClient.exe"      ; matches every WSA app window

; Take keyboard priority again each time a WSA window comes to the front
wasActive := false
SetTimer CheckWindow, 250
CheckWindow() {
    global wasActive
    now := WinActive(WSA) ? true : false
    if (now && !wasActive)
        InstallKeybdHook true, true
    wasActive := now
}

; Active only while a WSA window such as TiviMate is in front
#HotIf WinActive(WSA)
*^Up::
*^NumpadUp::ChangeVolume("+" VolumeStep)
*^Down::
*^NumpadDown::ChangeVolume("-" VolumeStep)
*^m::ToggleMute()
*^Left::
*^NumpadLeft::GoBack()
#HotIf

ChangeVolume(step) {
    SoundSetVolume step
    Show("Volume " Round(SoundGetVolume()) "%")
}

ToggleMute() {
    SoundSetMute -1
    Show(SoundGetMute() ? "Muted" : "Unmuted")
}

GoBack() {
    ; Send one "back" command straight to the window (WM_APPCOMMAND).
    ; Sending the Browser_Back key instead makes WSA go back twice.
    if !(hwnd := WinActive(WSA))
        return
    PostMessage 0x319, hwnd, 1 << 16, , "ahk_id " hwnd
    Show("Back")
    KeyWait RegExReplace(A_ThisHotkey, "[*^]")    ; once per press, even if held
}

Show(text) {
    ToolTip text
    SetTimer () => ToolTip(), -1200
}
