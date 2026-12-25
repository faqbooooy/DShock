# DShock 1.4.0

[Русский](README.ru.md) · **[Download for Windows x64](https://github.com/faqbooooy/DShock/releases/download/v1.4.0/DShock-Setup-x64.exe)** · [Release notes](https://github.com/faqbooooy/DShock/releases/tag/v1.4.0) · [Install & uninstall](docs/install.md)

DShock lets you use a DualShock 4 on Windows over USB or Bluetooth. Open the tray panel to check battery life, switch emulation modes or select a controller. Each game can have its own controller mode and lightbar color.

| Dark theme | Light theme |
| :---: | :---: |
| [![Main panel · dark](docs/screenshots/home-en-dark.png)](docs/screenshots/home-en-dark.png) | [![Main panel · light](docs/screenshots/home-en-light.png)](docs/screenshots/home-en-light.png) |

> [!IMPORTANT]
> If upgrading from 1.2.x or earlier, quit DShock and back up `%APPDATA%\DShock\config.json`. Version 1.3.0+ removed button remapping, keyboard bindings and game covers.

## First run

1. Run **DShock-Setup-x64.exe** on Windows 10 version 1809 or later, or Windows 11 (x64). Setup includes .NET 8 and offers to install ViGEmBus if it is missing.
2. Connect your DualShock 4 and open DShock from the tray. Choose **Off** if your game supports the physical controller directly. The controller must be visible to the game.
3. Choose **Xbox** for XInput games or **DS4** for a virtual DualShock 4. Both modes require ViGEmBus. If a button press registers twice, check HidHide under **App settings → Drivers & diagnostics**.

## Controller setup

- **Sticks & triggers.** Set a response curve, sensitivity and deadzone for each stick. Adjust the L2 and R2 ranges independently.
- **Gyro & touchpad.** Check movement on the 3D model. Enable pointer control with the touchpad or hold L2 to aim with the gyro.
- **Lightbar & vibration.** Pick a color and brightness, show battery status or turn the light off. Adjust and test each motor individually.
- **Game profiles.** Open the layers icon at the top of the panel. Link a running process or an `.exe` file. Profiles override only emulation and lightbar settings. DShock restores your defaults when you exit the game.
- **App settings.** Choose the theme, language, startup behavior, idle timeout and battery alerts. Use up to four controllers.

## Themes & Comic FX

DShock 1.4.0 includes five live-switchable themes available from **App settings** and the system tray menu:

- **Dark** & **Light** — classic clean themes.
- **Sin City** — stark ink, bone white and crimson accents.
- **Gotham Rain** — moody slate-blue night palette with amber accents.
- **Newsprint** — warm vintage pulp paper with ink shadows.

When a noir theme is active, the **Comic effects** panel lets you toggle Ben-Day halftone shading, hover speedlines, comic action bursts (`POW` / `BZZT` / `SNAP!`) and animated rain independently.

## Screenshots

Expand a section and click an image for a closer look.

<details>
<summary>Sticks & triggers</summary>

| Dark theme | Light theme |
| :---: | :---: |
| [![Sticks & triggers · dark](docs/screenshots/sticks-en-dark.png)](docs/screenshots/sticks-en-dark.png) | [![Sticks & triggers · light](docs/screenshots/sticks-en-light.png)](docs/screenshots/sticks-en-light.png) |

</details>

<details>
<summary>Gyro & touchpad</summary>

| Dark theme | Light theme |
| :---: | :---: |
| [![Gyro & touchpad · dark](docs/screenshots/motion-en-dark.png)](docs/screenshots/motion-en-dark.png) | [![Gyro & touchpad · light](docs/screenshots/motion-en-light.png)](docs/screenshots/motion-en-light.png) |

</details>

<details>
<summary>Lightbar & vibration</summary>

| Dark theme | Light theme |
| :---: | :---: |
| [![Lightbar & vibration · dark](docs/screenshots/feedback-en-dark.png)](docs/screenshots/feedback-en-dark.png) | [![Lightbar & vibration · light](docs/screenshots/feedback-en-light.png)](docs/screenshots/feedback-en-light.png) |

</details>

<details>
<summary>Game profiles</summary>

| Dark theme | Light theme |
| :---: | :---: |
| [![Game profiles · dark](docs/screenshots/profiles-en-dark.png)](docs/screenshots/profiles-en-dark.png) | [![Game profiles · light](docs/screenshots/profiles-en-light.png)](docs/screenshots/profiles-en-light.png) |

</details>

<details>
<summary>App settings</summary>

| Dark theme | Light theme |
| :---: | :---: |
| [![App settings · dark](docs/screenshots/settings-en-dark.png)](docs/screenshots/settings-en-dark.png) | [![App settings · light](docs/screenshots/settings-en-light.png)](docs/screenshots/settings-en-light.png) |

</details>

## Updates

Click **Update** at the bottom of the panel to check for a new version. The DShock installer is unsigned. For manual downloads, verify the SHA-256 against the release notes.

[ViGEmBus license](installer/notices/ViGEmBus-LICENSE.txt) · [ViGEm Client license](installer/notices/ViGEmClient-LICENSE.txt)
