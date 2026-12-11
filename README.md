# Hatsune Miku Theme for Pear Desktop

🩵 Тёмная бирюзовая CSS-тема YouTube Music в стиле **Хатсуне Мику** для кастомного клиента [Pear Desktop](https://github.com/pear-devs/pear-desktop) (форк YouTube Music Desktop).

[⬇️ Скачать тему](https://github.com/ErrorkaYT/hatsune-miku-pear-theme/releases/latest)

## 📸 Превью

Так выглядит тема в Pear Desktop:

![Hatsune Miku theme preview](screenshots/preview.jpg)

## Установка

1. Открой **Pear Desktop**
2. **Options → Visual Tweaks → Themes → Import Custom CSS**
3. Выбери файл `miku-theme.css`
4. Перезапусти клиент, если тема не применилась сразу

## Палитра

| Цвет | HEX | Где используется |
|---|---|---|
| MIKU Teal | `#39C5BB` | Play/Pause, прогресс-бар, акценты |
| Stage Dark | `#0A1220` | Основной фон |
| Panel | `#0F2233` / `#0C2F33` | Панели, навигация, плеер |
| Pink Accent | `#FF6FA5` | Кнопка «Лайк» |

Все цвета вынесены в CSS-переменные (`--cust-ytmusic-*`) в начале файла —
меняешь одну строку и перекрашивается вся тема.

## Фон с картинкой (опционально)

В конце файла есть раздел `ФОНОВАЯ КАРТИНКА` с ДВУМЯ отдельными
закомментированными блоками: **Вариант A** (картинка по `https://`-ссылке)
и **Вариант B** (base64, работает офлайн). Раскомментируй только один —
нужный тебе блок.

> ⚠️ Локальный путь `file:///...` **не работает** — YouTube Music загружается
> с `music.youtube.com` и CSP-политика блокирует локальные файлы.
> В блоке есть готовая PowerShell-команда, которая сама конвертирует
> картинку и сама подставляет её в CSS (см. «Как поставить фон» ниже).

## Как поставить фон

**Вариант A — по ссылке (проще всего):**
1. Раскомментируй блок «Вариант A» (убери `/*` в начале и `*/` в конце)
2. Замени адрес в `url("...")` на свою картинку, которая открывается по `https://`
3. Перезапусти Pear Desktop

**Вариант B — base64 из локального файла (работает офлайн):**
1. Раскомментируй блок «Вариант B»
2. В PowerShell выполни (подставь путь к своей картинке):

```powershell
$k = Get-ChildItem "C:\Users\<ты>\Pictures\miku.jpg"   # путь к картинке
$b = [Convert]::ToBase64String([IO.File]::ReadAllBytes($k.FullName))
$ext = $k.Extension.TrimStart('.'); if ($ext -eq 'jpg') { $ext = 'jpeg' }
$f = "<путь до miku-theme.css>"                        # путь к css-файлу темы
$c = [IO.File]::ReadAllText($f)
$c = $c -replace 'CHANGEME', $b
$c = $c -replace [regex]::Escape("image/$($k.Extension.TrimStart('.'))"), "image/$ext"
[IO.File]::WriteAllText($f, $c, (New-Object Text.UTF8Encoding($false)))
```

3. Перезапусти Pear Desktop

> Команда заменяет `CHANGEME` на твою base64-строку и сама исправляет
> `image/jpeg` ↔ `image/png`. Если картинка большая (> ~2 МБ) — сожми её,
> иначе тема будет грузиться медленно.

## Что перекрашено

- навигация, сайдбар, вкладки
- панель плеера, прогресс-бар, громкость, кнопки управления
- списки треков, карусели, обложки, меню, диалоги
- полосы прокрутки, индикатор загрузки

## Совместимость

- Pear Desktop (учтена текущая Bauhaus-вёрстка сайдбара)
- Подойдёт и для YTMDesktop-инъекторов, и для юзерскриптов,
  применяющих CSS к `music.youtube.com`

## Лицензия

[MIT](LICENSE)
