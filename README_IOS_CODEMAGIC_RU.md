# HappyGram для iOS через Codemagic

Это обёртка на SwiftUI + WKWebView: приложение открывает ваш веб-мессенджер `https://app.happygram.online/`.
Нужен работающий сервер (health.php отвечает ok, HTTPS выпущен). Нативных функций v39 тут нет — всё, что умеет веб-клиент.

Что умеет обёртка: полноэкранный режим, камера/микрофон/галерея, голосовые, внешние ссылки в Safari, pull-to-refresh,
жесты «назад», экран «нет соединения». **Нет:** push-уведомлений (нужны APNs-ключи и доработка сервера), фоновых звонков.

## 1. Залить проект в Git
Содержимое этой папки (`codemagic.yaml` должен лежать в **корне** репозитория) загрузите в новый репозиторий GitHub / GitLab / Bitbucket (можно приватный).

## 2. Подключить Codemagic
codemagic.io → войти через GitHub/GitLab → **Add application** → выбрать репозиторий → тип проекта **Other** → в настройках выбрать
**Configuration file: codemagic.yaml**.

## 3. Запустить по порядку
1. **«1. Проверка сборки»** — без аккаунта Apple. Если зелёная — проект собирается.
2. **«2. Неподписанный IPA»** — скачайте `HappyGram-unsigned.ipa` из Artifacts. Установка на свой iPhone: **Sideloadly** (sideloadly.io, Windows/Mac) с вашим Apple ID. Бесплатный ID — приложение живёт 7 дней, потом переустановить.
3. **«3. Релиз»** — TestFlight/App Store. Для этого нужно:
   * Apple Developer Program (≈99 $/год);
   * в App Store Connect создать приложение с Bundle ID `online.happygram.app` (если меняете — поменяйте в `project.yml` и `codemagic.yaml`);
   * App Store Connect → Users and Access → Integrations → создать API-ключ (роль App Manager или Admin);
   * Codemagic → Teams → Integrations → App Store Connect → добавить ключ с именем **HappyGram** (как в `codemagic.yaml`).
   После сборки билд появится в TestFlight, там установите на iPhone через приложение TestFlight.

## 4. Смена адреса сервера
`HappyGram/AppConfig.swift` → `startURL` и `internalHosts`.

## ⚠ Важно
* Код не собирался на Mac — проверьте workflow 1 и пришлите лог, если красный.
* Apple часто отклоняет в App Store приложения, которые лишь «обёртка сайта» (правило 4.2). Для TestFlight/личного использования это не мешает; для публичного релиза нужны нативные функции (push, виджеты и т.п.).
* Иконка — временная (буква H). Замените `HappyGram/Assets.xcassets/AppIcon.appiconset/icon-1024.png` (1024×1024, без прозрачности).
