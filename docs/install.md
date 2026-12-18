# Installing and removing DShock

[Русский](install.ru.md) · [Releases](https://github.com/faqbooooy/DShock/releases)

## What setup installs

The Windows x64 setup includes DShock and the .NET Desktop Runtime 8 it needs. It checks for ViGEmBus, which lets games see a virtual DualShock 4 or Xbox 360 controller. If the driver is missing, setup asks before installing it and tells you if Windows needs a restart.

DShock setup is unsigned. The bundled [ViGEmBus driver installer](https://github.com/nefarius/ViGEmBus/releases/tag/v1.22.0) is signed by Nefarius. The [Inno Setup script](../installer/DShock.iss) shows what setup and uninstall do. Creating setup also requires a published DShock build and the ViGEmBus installer. The application source code is private.

## Verify the download

Download `DShock-Setup-x64.exe` from the official [releases](https://github.com/faqbooooy/DShock/releases). In the download folder, run this PowerShell command and compare the result with the SHA-256 in the release notes.

```powershell
Get-FileHash .\DShock-Setup-x64.exe -Algorithm SHA256
```

## Uninstall

1. Exit with **App settings → Quit DShock**.
2. In Windows **Settings → Apps**, find **DShock** under **Installed apps** (Windows 11) or **Apps & features** (Windows 10) and select **Uninstall**.
3. If you also want to remove your settings and profiles, delete the `%APPDATA%\DShock` folder separately. ViGEmBus remains installed and may be used by other apps.
