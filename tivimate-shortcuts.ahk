; Keyboard shortcuts for TiviMate running in Windows Subsystem for Android (WSA)
;   Ctrl+Up / Ctrl+Down   TiviMate volume up / down
;   Ctrl+M                mute / unmute TiviMate
;   Ctrl+Left             Back
; Add Alt (Ctrl+Alt+Up and so on) to use them while another window is in front
#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook true
InstallKeybdHook true

VolumeStep := 5                     ; percent per key press
WSA := "ahk_exe WsaClient.exe"      ; matches every WSA app window
TiviMate := "TiviMate ahk_exe WsaClient.exe"   ; the TiviMate window itself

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
*^NumpadUp::ChangeVolume(VolumeStep)
*^Down::
*^NumpadDown::ChangeVolume(-VolumeStep)
*^m::ToggleMute()
*^Left::
*^NumpadLeft::GoBack()
#HotIf

; Ctrl+Alt versions work from any window, as long as TiviMate is open
#HotIf WinExist(TiviMate)
^!Up::
^!NumpadUp::ChangeVolume(VolumeStep)
^!Down::
^!NumpadDown::ChangeVolume(-VolumeStep)
^!m::ToggleMute()
^!Left::
^!NumpadLeft::GoBack()
#HotIf

ChangeVolume(step) {
    sessions := AppAudio("WsaClient.exe")
    if !sessions.Length
        return Show("No TiviMate sound to adjust")
    ComCall(4, sessions[1], "Float*", &level := 0)              ; GetMasterVolume
    percent := Max(0, Min(100, Round(level * 100) + step))
    for s in sessions
        ComCall(3, s, "Float", percent / 100, "Ptr", 0)         ; SetMasterVolume
    Show("TiviMate volume " percent "%")
}

ToggleMute() {
    sessions := AppAudio("WsaClient.exe")
    if !sessions.Length
        return Show("No TiviMate sound to mute")
    ComCall(6, sessions[1], "Int*", &muted := 0)                ; GetMute
    for s in sessions
        ComCall(5, s, "Int", !muted, "Ptr", 0)                  ; SetMute
    Show(muted ? "TiviMate unmuted" : "TiviMate muted")
}

; Returns the volume mixer entries (ISimpleAudioVolume) that belong to one program,
; on every active output device
AppAudio(exeName) {
    found := []
    devices := ComObject("{BCDE0395-E52F-467C-8E3D-C4579291692E}", "{A95664D2-9614-4F35-A746-DE8DB63617E6}")
    ComCall(3, devices, "Int", 0, "UInt", 1, "Ptr*", &p := 0)   ; EnumAudioEndpoints: active outputs
    list := ComValue(13, p)
    ComCall(3, list, "UInt*", &deviceCount := 0)
    iid := Buffer(16)
    DllCall("ole32\CLSIDFromString", "Str", "{77AA99A0-1BD6-484F-8BC7-2C654C9A9B6F}", "Ptr", iid)
    loop deviceCount {
        try {
            ComCall(4, list, "UInt", A_Index - 1, "Ptr*", &p := 0)
            device := ComValue(13, p)
            ComCall(3, device, "Ptr", iid, "UInt", 23, "Ptr", 0, "Ptr*", &p := 0)   ; IAudioSessionManager2
            manager := ComValue(13, p)
            ComCall(5, manager, "Ptr*", &p := 0)                ; GetSessionEnumerator
            sessions := ComValue(13, p)
            ComCall(3, sessions, "Int*", &sessionCount := 0)
        } catch
            continue
        loop sessionCount {
            try {
                ComCall(4, sessions, "Int", A_Index - 1, "Ptr*", &p := 0)
                control := ComValue(13, p)
                control2 := ComObjQuery(control, "{BFB7FF88-7239-4FC9-8FA2-07C950BE9C6D}")
                ComCall(14, control2, "UInt*", &pid := 0)       ; GetProcessId
                if (pid && ProcessGetName(pid) = exeName)
                    found.Push(ComObjQuery(control, "{87CE5498-68D6-44E5-9215-6DA47EF883D8}"))
            }
        }
    }
    return found
}

GoBack() {
    ; Send one "back" command straight to the window (WM_APPCOMMAND).
    ; Sending the Browser_Back key instead makes WSA go back twice.
    if !(hwnd := WinActive(WSA) || WinExist(TiviMate))
        return
    PostMessage 0x319, hwnd, 1 << 16, , "ahk_id " hwnd
    Show("Back")
    KeyWait RegExReplace(A_ThisHotkey, "[*^!]")    ; once per press, even if held
}

Show(text) {
    ToolTip text
    SetTimer () => ToolTip(), -1200
}
