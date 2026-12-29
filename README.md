# TiviMate shortcuts for WSA

A small [AutoHotkey v2](https://www.autohotkey.com) script that adds keyboard volume and Back controls to TiviMate running in Windows Subsystem for Android (WSA).

| TiviMate in front | From any window | Action |
|---|---|---|
| **Ctrl+Up** | **Ctrl+Alt+Up** | TiviMate volume up 5% |
| **Ctrl+Down** | **Ctrl+Alt+Down** | TiviMate volume down 5% |
| **Ctrl+M** | **Ctrl+Alt+M** | Mute / unmute TiviMate |
| **Ctrl+Left** | **Ctrl+Alt+Left** | Back |

The arrows on the number pad work too when Num Lock is off. A small message appears each time a shortcut runs.

WSA also has its own shortcut: **F11** switches an app in and out of full screen.

## Install

1. Install AutoHotkey v2, from [autohotkey.com](https://www.autohotkey.com) or with:

   ```powershell
   winget install --id AutoHotkey.AutoHotkey --exact
   ```

2. Download [`tivimate-shortcuts.ahk`](tivimate-shortcuts.ahk) and double-click it. A green **H** icon appears near the clock.
3. Click inside TiviMate and try the shortcuts.

**Start it with Windows:** press Win+R, enter `shell:startup`, and put a shortcut to the script in the folder that opens.

**Stop it:** right-click the green **H** icon and choose **Exit**.

## Good to know

- The Ctrl shortcuts work while any WSA window is in front, not only TiviMate. The Ctrl+Alt shortcuts work from any window while TiviMate is open.
- The volume and mute shortcuts only affect WSA, not the rest of your PC. They move its slider in the Windows volume mixer, so 100% is as loud as your overall Windows volume allows. Other WSA apps may share the same slider.
- Back can close TiviMate when there is nothing left to go back to.

## Customize

Open the script in a text editor. Change `VolumeStep` for bigger or smaller volume steps, or edit the keys under `#HotIf`. In AutoHotkey, `^` means Ctrl, `!` means Alt and `+` means Shift. Then right-click the **H** icon and choose **Reload Script**.

## Troubleshooting

- **Nothing happens:** for the Ctrl shortcuts, click inside the TiviMate window first. If WSA runs as administrator, the script has to as well.
- **"No TiviMate sound to adjust" appears:** start playing a channel first, then try again.

This is an unofficial script and is not affiliated with TiviMate.

## License

[MIT](LICENSE)
