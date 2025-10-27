# 🌐 Подключение GitHub к VeeamBot

## 📋 Шаг 1: Создание репозитория на GitHub

1. **Перейдите на GitHub:** https://github.com
2. **Войдите в аккаунт** или создайте новый
3. **Нажмите "New repository"** (зеленая кнопка)
4. **Заполните данные:**
   - Repository name: `VeeamBot`
   - Description: `Мониторинг событий Veeam Backup с уведомлениями в Telegram`
   - Visibility: `Private` (рекомендуется, т.к. есть токены)
   - ❌ **НЕ** добавляйте README, .gitignore, license (у нас уже есть)
5. **Нажмите "Create repository"**

## 🔐 Шаг 2: Безопасность (ВАЖНО!)

**⚠️ ПЕРЕД ЗАГРУЗКОЙ НА GITHUB:**

### Удалите токены из VeeamBot.ps1:

```powershell
# Вместо реальных токенов укажите:
$Telegramtoken = "YOUR_BOT_TOKEN_HERE"
$Telegramchatid = "YOUR_CHAT_ID_HERE"
```

### Или создайте конфигурационный файл:

```powershell
# Создайте VeeamBot.config.ps1 (НЕ коммитить!)
$Telegramtoken = "8213431191:AAH1aIHG3QtkfvUtINDmGyHKtl0-EwLGXlQ"
$Telegramchatid = "-1003184730317"
```

### Добавьте в .gitignore:
```
*config.ps1
secrets.ps1
```

## 🚀 Шаг 3: Подключение к GitHub

### Вариант 1: HTTPS (проще)

```powershell
# Добавить удалённый репозиторий
git remote add origin https://github.com/YOUR_USERNAME/VeeamBot.git

# Переименовать ветку в main
git branch -M main

# Загрузить код
git push -u origin main
```

### Вариант 2: SSH (безопаснее)

```powershell
# 1. Сгенерировать SSH ключ
ssh-keygen -t ed25519 -C "your_email@example.com"

# 2. Добавить ключ в GitHub:
# Settings -> SSH and GPG keys -> New SSH key
# Скопировать содержимое ~/.ssh/id_ed25519.pub

# 3. Добавить удалённый репозиторий
git remote add origin git@github.com:YOUR_USERNAME/VeeamBot.git

# 4. Переименовать ветку в main
git branch -M main

# 5. Загрузить код
git push -u origin main
```

## 📝 Шаг 4: Работа с репозиторием

```powershell
# Проверить удалённый репозиторий
git remote -v

# Загрузить изменения
git push

# Скачать изменения
git pull

# Создать ветку для новой функции
git checkout -b feature/new-feature

# Отправить ветку на GitHub
git push -u origin feature/new-feature
```

## 🔄 Шаг 5: Workflow

```powershell
# 1. Внести изменения в код
# Отредактируйте VeeamBot.ps1

# 2. Проверить изменения
git status
git diff

# 3. Добавить изменения
git add VeeamBot.ps1

# 4. Создать коммит
git commit -m "fix: Исправлена обработка уровня 3"

# 5. Загрузить на GitHub
git push
```

## 📋 Рекомендуемая структура коммитов

```
feat: Новая функция
fix: Исправление ошибки
docs: Документация
refactor: Рефакторинг
test: Тесты
chore: Обслуживание
```

**Примеры:**
- `feat: Добавлена поддержка нескольких чатов`
- `fix: Исправлена ошибка извлечения имени сервера`
- `docs: Обновлена инструкция по установке`
- `refactor: Улучшена обработка событий`

## 🔐 Работа с токенами

### Вариант 1: Переменные окружения

```powershell
# Установить переменные
$env:VEEAM_BOT_TOKEN = "ваш_токен"
$env:VEEAM_CHAT_ID = "ваш_chat_id"

# В скрипте использовать:
$Telegramtoken = $env:VEEAM_BOT_TOKEN
$Telegramchatid = $env:VEEAM_CHAT_ID
```

### Вариант 2: Отдельный config файл

```powershell
# VeeamBot.config.ps1 (добавить в .gitignore)
$Telegramtoken = "реальный_токен"
$Telegramchatid = "реальный_chat_id"

# В VeeamBot.ps1:
. .\VeeamBot.config.ps1
```

## 📦 Структура репозитория

```
VeeamBot/
├── VeeamBot.ps1              # Основной скрипт
├── .gitignore                # Игнорируемые файлы
├── GIT_SETUP.md              # Инструкция по Git
├── GITHUB_SETUP.md           # Эта инструкция
└── README.md                 # Описание проекта (создать)
```

## ✅ Готово!

После настройки ваш код будет на GitHub и вы сможете:
- 📊 Отслеживать изменения
- 🔄 Работать из разных мест
- 👥 Делиться кодом с командой
- 📝 Вести документацию
- 🐛 Отслеживать Issues

**Репозиторий готов к работе!** 🎉

