# 🔧 Настройка Git для VeeamBot

## 📋 Установка Git

### Windows:
```powershell
# Скачайте и установите Git с официального сайта:
# https://git-scm.com/download/win

# Или через Chocolatey:
choco install git -y

# Или через winget:
winget install Git.Git
```

## 🚀 Инициализация репозитория

```powershell
# Перейдите в папку проекта
cd D:\Project\PS1

# Инициализируйте Git
git init

# Настройте имя и email
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Добавьте файлы
git add .

# Создайте первый коммит
git commit -m "Initial commit: VeeamBot monitoring script"
```

## 📁 Структура репозитория

```
PS1/
├── VeeamBot.ps1              # Основной скрипт
├── VeeamBot.config.json      # Конфигурация (опционально)
├── .gitignore                # Игнорируемые файлы
├── GIT_SETUP.md              # Эта инструкция
└── README.md                 # Описание проекта
```

## 🔐 Безопасность

**⚠️ ВАЖНО:** Не коммитьте файлы с токенами и секретами!

Перед коммитом удалите из `VeeamBot.ps1`:
- Telegram токен
- Chat ID

Или используйте отдельный конфигурационный файл.

## 📝 Полезные команды

```powershell
# Проверить статус
git status

# Добавить файлы
git add VeeamBot.ps1

# Создать коммит
git commit -m "Update: описание изменений"

# Посмотреть историю
git log

# Создать ветку
git branch feature/new-feature
git checkout feature/new-feature

# Или одной командой:
git checkout -b feature/new-feature
```

## 🌐 Подключение к удалённому репозиторию

```powershell
# GitHub
git remote add origin https://github.com/username/veeambot.git
git branch -M main
git push -u origin main

# GitLab
git remote add origin https://gitlab.com/username/veeambot.git
git branch -M main
git push -u origin main
```

## 📋 Рекомендуемая структура коммитов

```
feat: Добавлена новая функция
fix: Исправлена ошибка
docs: Обновлена документация
refactor: Рефакторинг кода
test: Добавлены тесты
```

**Примеры:**
- `feat: Добавлена поддержка нескольких чатов`
- `fix: Исправлена ошибка при отсутствии событий`
- `docs: Обновлена инструкция по установке`

## 🎯 Готово!

После установки Git выполните:
```powershell
git init
git add .
git commit -m "Initial commit: VeeamBot v1.0"
```

