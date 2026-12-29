# TiviMate shortcuts for WSA

A small [AutoHotkey v2](https://www.autohotkey.com) script that adds keyboard volume and Back controls to TiviMate running in Windows Subsystem for Android (WSA).

| Shortcut | Action |
|---|---|
| **Ctrl+Up** | Volume up 5% |
| **Ctrl+Down** | Volume down 5% |
| **Ctrl+M** | Mute / unmute |
| **Ctrl+Left** | Back |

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

- The shortcuts only work while a WSA window is in front. They work in every WSA app, not only TiviMate.
- The volume shortcuts change the Windows volume for the whole PC, on the default output device.
- Back can close TiviMate when there is nothing left to go back to.

## Customize

Open the script in a text editor. Change `VolumeStep` for bigger or smaller volume steps, or edit the keys under `#HotIf`. In AutoHotkey, `^` means Ctrl, `!` means Alt and `+` means Shift. Then right-click the **H** icon and choose **Reload Script**.

## Troubleshooting

- **Nothing happens:** click inside the TiviMate window first. If WSA runs as administrator, the script has to as well.
- **The message appears but the sound doesn't change:** check that TiviMate is playing through the default Windows output device.

This is an unofficial script and is not affiliated with TiviMate.

## License

[MIT](LICENSE)
