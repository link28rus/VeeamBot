# 🤖 VeeamBot - Мониторинг Veeam Backup

Автоматический мониторинг событий Veeam Backup & Replication с уведомлениями в Telegram при возникновении ошибок.

## 📋 Описание

VeeamBot - это PowerShell скрипт для отслеживания событий из журнала Windows "Veeam Backup" и отправки уведомлений в Telegram при возникновении критических ошибок.

## 🎯 Возможности

- ✅ Мониторинг событий Veeam Backup в реальном времени
- ✅ Отправка уведомлений только при ошибках (Level 1, 2, 5)
- ✅ Игнорирование информационных сообщений (Level 4) и предупреждений (Level 3)
- ✅ Автоматическое извлечение названия задачи
- ✅ Отображение имени сервера
- ✅ Простая настройка через планировщик задач

## 📱 Формат уведомлений

```
❌ Session CHR-SRV Failed
Server: VeeamBackup206.simgroup.local
```

## 🔧 Требования

- Windows Server с Veeam Backup & Replication
- PowerShell 5.0+
- Доступ к интернету для Telegram API
- Права на чтение журналов Windows Event Log

## 🚀 Быстрая установка

### 1. Создайте Telegram бота

1. Найдите @BotFather в Telegram
2. Отправьте `/newbot`
3. Следуйте инструкциям и сохраните токен
4. Добавьте бота в группу или начните личный чат
5. Получите Chat ID через API: `https://api.telegram.org/bot[TOKEN]/getUpdates`

### 2. Настройте скрипт

```powershell
# Отредактируйте VeeamBot.ps1
$Telegramtoken = "ВАШ_ТОКЕН_БОТА"
$Telegramchatid = "ВАШ_CHAT_ID"
```

### 3. Установите на сервер Veeam

```powershell
# Скопируйте VeeamBot.ps1 в папку
Copy-Item VeeamBot.ps1 -Destination "C:\Scripts\"
```

### 4. Создайте задачу в планировщике

```powershell
# Запустите PowerShell от имени администратора
$Action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-ExecutionPolicy Bypass -File `"C:\Scripts\VeeamBot.ps1`""
$Trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) -RepetitionInterval (New-TimeSpan -Minutes 5) -RepetitionDuration (New-TimeSpan -Days 365)
$Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable
$Principal = New-ScheduledTaskPrincipal -UserId "SYSTEM" -LogonType ServiceAccount -RunLevel Highest

Register-ScheduledTask -TaskName "VeeamBot Monitor" -Action $Action -Trigger $Trigger -Settings $Settings -Principal $Principal -Description "VeeamBot - Мониторинг событий Veeam Backup"
```

## 📊 Уровни событий

| Уровень | Название | Действие |
|---------|----------|----------|
| 1 | Critical | ❌ Отправляется |
| 2 | Error | ❌ Отправляется |
| 3 | Warning | ✅ Игнорируется |
| 4 | Information | ✅ Игнорируется |
| 5 | Verbose | ❌ Отправляется |

## 🧪 Тестирование

```powershell
# Запустите вручную
powershell -ExecutionPolicy Bypass -File "C:\Scripts\VeeamBot.ps1"

# Проверьте задачу
Get-ScheduledTask -TaskName "VeeamBot Monitor"

# Запустите задачу
Start-ScheduledTask -TaskName "VeeamBot Monitor"
```

## 📁 Структура проекта

```
VeeamBot/
├── VeeamBot.ps1              # Основной скрипт
├── .gitignore                # Игнорируемые файлы
├── GIT_SETUP.md              # Инструкция по Git
├── GITHUB_SETUP.md           # Инструкция по GitHub
└── README.md                 # Этот файл
```

## 🔐 Безопасность

**⚠️ ВАЖНО:** Не коммитьте токены и секреты в репозиторий!

Используйте один из вариантов:
- Переменные окружения
- Отдельный конфигурационный файл (добавить в .gitignore)
- Замените токены на плейсхолдеры перед коммитом

## 🐛 Устранение проблем

### Ошибка "No Veeam events found"
- Убедитесь, что Veeam установлен
- Проверьте права доступа к логам
- Запустите от имени администратора

### Ошибка Telegram API
- Проверьте токен бота
- Убедитесь, что бот активирован (нажмите START)
- Проверьте Chat ID

### Задача не запускается
- Проверьте права SYSTEM на выполнение скриптов
- Убедитесь, что путь к скрипту корректный
- Проверьте логи в планировщике задач

## 📝 Примеры событий

### Событие с ошибкой (Level = 2):
```xml
<Level>2</Level>
<Computer>VeeamBackup206.simgroup.local</Computer>
<Data>Session CHR-SRV (Incremental) has been failed.</Data>
```

**Результат в Telegram:**
```
❌ Session CHR-SRV Failed
Server: VeeamBackup206.simgroup.local
```

### Информационное событие (Level = 4):
```xml
<Level>4</Level>
<Computer>VeeamBackup206.simgroup.local</Computer>
<Data>Session CHR-SRV (Incremental) has been completed.</Data>
```

**Результат:** Игнорируется

## 📋 Changelog

### v1.0 (2025-10-27)
- ✅ Начальный релиз
- ✅ Мониторинг событий Veeam Backup
- ✅ Отправка уведомлений в Telegram
- ✅ Фильтрация по уровням событий
- ✅ Извлечение названия задачи и сервера

## 📞 Поддержка

При возникновении проблем:
1. Проверьте логи в планировщике задач
2. Запустите скрипт вручную для диагностики
3. Убедитесь, что все настройки корректны
4. Создайте Issue в GitHub

## 📜 Лицензия

Этот проект распространяется свободно для использования в корпоративных средах.

## 🤝 Вклад в проект

Pull requests приветствуются! Для значительных изменений сначала откройте issue для обсуждения.

---

**Создано с ❤️ для администраторов Veeam Backup**

