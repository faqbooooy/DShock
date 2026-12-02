# DShock

[Русский](README.ru.md) · [Download](https://github.com/faqbooooy/DShock/releases/latest)

DShock is a Windows tray app for using a DualShock 4 over USB or Bluetooth. It can expose the controller as a virtual DualShock 4 or Xbox 360 controller.

## Install

1. Download **DShock-Setup-x64.exe** from [GitHub Releases](https://github.com/faqbooooy/DShock/releases/latest) and run it on 64-bit Windows 10 version 1809 or later, or Windows 11.
2. The installer includes .NET Desktop Runtime 8 and checks for ViGEmBus. If the driver is missing, Setup offers to install the bundled driver and reports whether a restart is needed.
3. Connect the controller and open DShock from the tray. Choose **DS4 Native** or **Xbox 360** on the home screen.

If a game reacts twice to a single press, **Settings → Connection diagnostics** links to the official HidHide download. [HidHide setup guide](https://docs.nefarius.at/projects/HidHide/Simple-Setup-Guide/)

## Controls and profiles

- **Controls** adjusts stick deadzones, trigger thresholds and button mapping. **Lightbar** adjusts color and brightness. **Vibration** adjusts strength and runs a test.
- **Touchpad & Gyro** can move the mouse pointer. The gyro activates while you hold **L2** and has its own sensitivity and inversion settings.
- The **Profiles** icon on the home screen opens per-game settings. Choose **Add game**, select the game's actual `.exe`, then edit the profile. DShock applies it when the linked game runs and falls back to **Default** when no linked game is running.
- The tray icon changes color at each 10% charge threshold, from white at the lowest level to orange at full charge. Hover over it to see the exact reading when available.

## Updates and local data

At startup, release builds check GitHub for a newer stable release. **Open GitHub** opens the release page in your browser. **Later** returns to the app. Download and run the new installer to update.

Settings and profiles are stored in `%APPDATA%\DShock\config.json`. Updates preserve that file. Startup options are in **Settings**.
