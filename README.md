# DShock

[Русский](README.ru.md) · [Download](https://github.com/faqbooooy/DShock/releases/latest) · [Verify download or uninstall](docs/install.md)

DShock is a Windows tray app for using a DualShock 4 over USB or Bluetooth. It can expose the controller as a virtual DualShock 4 or Xbox 360 controller.

This repository hosts official Windows releases, documentation, and the [installer script](installer/DShock.iss). The application source code is private.

## [Download DShock 1.2.0 for Windows x64](https://github.com/faqbooooy/DShock/releases/download/v1.2.0/DShock-Setup-x64.exe)

<img src="docs/screenshots/preview-en.png" width="400" alt="DShock"> <img src="docs/screenshots/language-en.png" width="400" alt="Русский / English">

Home screen and settings with simulated data

## What is new in 1.2.0

- **Redesigned Deck interface** with **DeckDark** and **DeckLight** themes, responsive layout scaling, live hardware telemetry, collapsible **Pro mode**, and structured tabs (**Overview**, **Sticks**, **Buttons**, **Gyro & Touch**, **Profiles**).
- **Independent Left (L3) and Right (R3) stick sensitivity** with real-time response curve graphs, curve presets (**Linear**, **Shooter**, **Racing**, **Custom**), and dual-range trigger sliders in Pro mode.
- **3D gyroscope sphere visualizer and sensor calibration** with at-rest gyro bias compensation alongside touchpad mouse controls.
- **Updated Profiles & System layout** showing up to four profile cards per row alongside compact Startup, Power & Battery, and Driver Diagnostics cards.

## Game profiles

<img src="docs/screenshots/profiles-list-en.png" width="400" alt="Game cards and automatic switching"> <img src="docs/screenshots/profiles-edit-en.png" width="400" alt="Demo profile settings">

Open a game card to edit button mappings, stick response, vibration and lighting while another profile stays active. Changes save automatically.

Choose **Add game**, select a running window or the game executable, then pick your starting settings. With auto-switching enabled, DShock applies the profile when the game starts. Use **•••** to change the executable, duplicate the profile or export its settings.

## Install

1. Download **DShock-Setup-x64.exe** from [GitHub Releases](https://github.com/faqbooooy/DShock/releases/latest) and run it on 64-bit Windows 10 version 1809 or later, or Windows 11.
2. The installer includes .NET Desktop Runtime 8 and checks for ViGEmBus. If the driver is missing, Setup offers to install the bundled driver and reports whether a restart is needed.
3. Connect the controller and open DShock from the tray. Choose **Native** (no virtual controller), **Virtual DS4** or **Xbox 360**. Only virtual modes require ViGEmBus at runtime. Native needs physical device visibility in the game.

If a game reacts twice to a single press, **Settings → Connection diagnostics** links to the official HidHide download. [HidHide setup guide](https://docs.nefarius.at/projects/HidHide/Simple-Setup-Guide/)

## Features in 1.2.0

- **Settings → Language** switches between English and Russian immediately and saves your choice.
- **Settings → Devices & updates** offers a battery alert threshold (0% disables it), manual updates and up to four controller slots. Multiple pads share the active profile. Player 1 controls the keyboard, mouse, tray indicator, alerts and motor tests.
- **Controls → Health & calibration** measures report frequency, interval variation, button presses, stick travel and drift. Release both sticks, collect 100 reports, move both sticks through their full range, then review and apply the suggested profile deadzones. Undo is available. The tool does not measure end-to-end game latency.
- **Profile → game card** opens the editor without activating the profile. Changes save automatically. Use **•••** to rename, relink, duplicate, export, apply a stick curve preset, reset or delete a game profile. Pinning a running game lasts until it exits. Otherwise enable auto-switching manually or restart DShock.
- **Controls → Remap buttons** allows model selection, game-only keyboard bindings, layout review and undo. Optional pointer shortcut suppression waits up to 55 ms for the second button on the virtual output. Physical input is unaffected.
- Use the tray context menu for profiles, modes, pointer pause or Bluetooth disconnect. **Settings → Connection diagnostics** checks driver availability and queries [HidHide](https://docs.nefarius.at/projects/HidHide/CLI-Usage/) without editing the lists.
- Saving preserves the previous version as config.json.bak. If loading fails, choose recovery, new defaults or cancel. The unreadable file is archived before replacement.
- Multi-controller operation and baseline DualSense support are experimental. No adaptive triggers or advanced haptics. Report layout reference [Linux hid-playstation](https://github.com/torvalds/linux/blob/master/drivers/hid/hid-playstation.c).

## Controls and profiles

- **Sticks & Buttons** adjust independent stick sensitivity, deadzones, trigger ranges and button mapping. **Light & Rumble** adjusts lightbar color, brightness, vibration strength and motor tests.
- **Gyro & Touch** can move the mouse pointer, visualize 3D gyro orientation, calibrate gyro bias at rest, and activate gyro while holding **L2**.
- Open **Profiles → Add game**, pick a running window or the game executable, then choose the default profile, another game or factory settings and select **Create profile**. Use **Import** for JSON. With auto-switching enabled, DShock applies the running game’s profile and returns to Default when all linked games close.
- DShock checks the full path first. If only one profile uses that executable name, it also matches by name when a game moves or Windows hides the path. Another app with the same filename can activate that profile. Keyboard mappings require the exact path. To replace a launcher with the actual game process, open the game card and choose **••• → Link a running process**.
- The tray icon changes color at each 10% charge threshold, from white at the lowest level to orange at full charge. Hover over it to see the exact reading when available.

## Updates and local data

At startup, release builds check GitHub for a newer stable release. Choose **Update** to download and verify the installer. Approve Windows elevation if prompted. DShock closes while Setup replaces its files and starts again when Setup succeeds. The downloaded installer is temporary. If in-app installation is unavailable, choose **Open GitHub** to install manually.

Settings and profiles are stored in `%APPDATA%\DShock\config.json`. Updates preserve that file. Startup options are in **Settings**.
