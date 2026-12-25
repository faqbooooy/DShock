# DShock 1.3.0

[English](README.md) · **[Скачать для Windows x64](https://github.com/faqbooooy/DShock/releases/download/v1.3.0/DShock-Setup-x64.exe)** · [Что нового](https://github.com/faqbooooy/DShock/releases/tag/v1.3.0) · [Установка и удаление](docs/install.ru.md)

DShock управляет DualShock 4 в Windows через USB или Bluetooth. Открой панель из трея, чтобы проверить заряд, сменить режим эмуляции или выбрать геймпад. Для каждой игры можно задать свой режим и цвет подсветки.

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Главная панель · тёмная](docs/screenshots/home-ru-dark.png)](docs/screenshots/home-ru-dark.png) | [![Главная панель · светлая](docs/screenshots/home-ru-light.png)](docs/screenshots/home-ru-light.png) |

> [!IMPORTANT]
> Перед обновлением с предыдущей версии закрой DShock и сохрани копию `%APPDATA%\DShock\config.json`. В 1.3.0 убраны переназначение кнопок, привязки клавиатуры и обложки игр. При следующем сохранении их данные исчезнут из конфигурации.

## Первый запуск

1. Запусти **DShock-Setup-x64.exe** в Windows 10 версии 1809 или новее либо в Windows 11 (x64). Среда .NET 8 входит в комплект. Если ViGEmBus отсутствует, установщик предложит его установить.
2. Подключи DualShock 4 и открой DShock из трея. Если игра сама распознаёт геймпад, выбери **Выкл**. Игра должна видеть физический контроллер.
3. Для игр с XInput выбери **Xbox**. Для виртуального DualShock 4 выбери **DS4**. В обоих случаях нужен ViGEmBus. Если одно нажатие срабатывает дважды, открой **Настройки приложения → Драйверы и диагностика** и проверь HidHide.

## Настройка геймпада

- **Стики и триггеры.** Подбери кривую отклика, чувствительность и мёртвую зону для каждого стика. Настрой диапазоны L2 и R2 по отдельности.
- **Гиро и тачпад.** Проверь наклон на 3D-модели. Включи управление курсором с тачпада или гироскопом при удержании L2.
- **Подсветка и вибрация.** Выбери цвет и яркость, индикацию заряда или отключи свет. Настрой и проверь каждый мотор отдельно.
- **Игровые профили.** Нажми значок слоёв вверху панели. Выбери запущенный процесс или файл `.exe`. При запуске игры меняются только эмуляция и подсветка. После выхода возвращаются стандартные настройки.
- **Настройки приложения.** Выбери тему и язык, настрой запуск, отключение при простое и уведомления о заряде. Можно подключить до четырёх геймпадов.

## Темы оформления (исходный код)

В дополнение к классическим темам **Тёмная** и **Светлая** в исходном коде добавлены три нуарные комикс-темы с переключением на лету в **Настройках приложения** и меню трея:

- **Sin City** — жёсткая тушь, костяно-белый и алые акценты.
- **Gotham Rain** — ночная сине-графитовая палитра с янтарными акцентами.
- **Газета (Newsprint)** — тёплая журнальная бумага с типографскими тенями.

При выборе любой нуарной темы появляется панель **Эффекты комикса**, где можно отдельно включать и выключать полутоновую сетку (halftone), линии скорости при наведении, комикс-надписи (`POW` / `BZZT` / `SNAP!`) и дождь.

## Скриншоты

Открой раздел и нажми на изображение для увеличения. Окна DShock 1.3.0 показаны с демонстрационными данными контроллера, драйверов и игр.

<details>
<summary>Стики и триггеры</summary>

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Стики и триггеры · тёмная](docs/screenshots/sticks-ru-dark.png)](docs/screenshots/sticks-ru-dark.png) | [![Стики и триггеры · светлая](docs/screenshots/sticks-ru-light.png)](docs/screenshots/sticks-ru-light.png) |

</details>

<details>
<summary>Гиро и тачпад</summary>

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Гиро и тачпад · тёмная](docs/screenshots/motion-ru-dark.png)](docs/screenshots/motion-ru-dark.png) | [![Гиро и тачпад · светлая](docs/screenshots/motion-ru-light.png)](docs/screenshots/motion-ru-light.png) |

</details>

<details>
<summary>Подсветка и вибрация</summary>

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Подсветка и вибрация · тёмная](docs/screenshots/feedback-ru-dark.png)](docs/screenshots/feedback-ru-dark.png) | [![Подсветка и вибрация · светлая](docs/screenshots/feedback-ru-light.png)](docs/screenshots/feedback-ru-light.png) |

</details>

<details>
<summary>Игровые профили</summary>

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Игровые профили · тёмная](docs/screenshots/profiles-ru-dark.png)](docs/screenshots/profiles-ru-dark.png) | [![Игровые профили · светлая](docs/screenshots/profiles-ru-light.png)](docs/screenshots/profiles-ru-light.png) |

</details>

<details>
<summary>Настройки приложения</summary>

| Тёмная тема | Светлая тема |
| :---: | :---: |
| [![Настройки приложения · тёмная](docs/screenshots/settings-ru-dark.png)](docs/screenshots/settings-ru-dark.png) | [![Настройки приложения · светлая](docs/screenshots/settings-ru-light.png)](docs/screenshots/settings-ru-light.png) |

</details>

## Обновления

Нажми **Обновить** внизу панели для проверки новой версии. Установщик DShock не подписан. При ручной загрузке сверь SHA-256 файла с суммой на странице релиза.

[ViGEmBus license](installer/notices/ViGEmBus-LICENSE.txt) · [ViGEm Client license](installer/notices/ViGEmClient-LICENSE.txt)
