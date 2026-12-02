# Установка и удаление DShock

[English](install.md) · [Релизы](https://github.com/faqbooooy/DShock/releases)

## Что устанавливается

Установщик для Windows x64 включает DShock и необходимую среду .NET Desktop Runtime 8. Он проверяет наличие ViGEmBus. Этот драйвер нужен, чтобы игры видели виртуальный DualShock 4 или Xbox 360. Если драйвера нет, установщик спросит, нужно ли его поставить, и сообщит, если требуется перезагрузка.

Установщик DShock не подписан. Включённый в него [установщик драйвера ViGEmBus](https://github.com/nefarius/ViGEmBus/releases/tag/v1.22.0) подписан Nefarius. В [сценарии Inno Setup](../installer/DShock.iss) видно, что происходит при установке и удалении. Для сборки установщика также нужны готовая сборка DShock и установщик ViGEmBus. Исходный код приложения закрыт.

## Как проверить загрузку

Скачай `DShock-Setup-x64.exe` из официальных [релизов](https://github.com/faqbooooy/DShock/releases). Запусти эту команду PowerShell в папке загрузки и сравни результат с SHA-256 в описании релиза.

```powershell
Get-FileHash .\DShock-Setup-x64.exe -Algorithm SHA256
```

## Как удалить DShock

1. Закрой DShock через **Settings → Quit DShock**.
2. В Windows открой **Параметры → Приложения**, найди **DShock** в списке **Установленные приложения** (Windows 11) или **Приложения и возможности** (Windows 10) и выбери **Удалить**.
3. Если хочешь убрать настройки и профили, удали папку `%APPDATA%\DShock` отдельно. ViGEmBus остаётся в системе и может использоваться другими приложениями.
