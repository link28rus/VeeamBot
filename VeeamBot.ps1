Function Send-Telegram {
Param([Parameter(Mandatory=$true)][String]$Message)
# Заполнить токен бота
$Telegramtoken = "8213431191:AAH1aIHG3QtkfvUtINDmGyHKtl0-EwLGXlQ"
# Заполнить ID группы или чата
$Telegramchatid = "-1003184730317"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Response = Invoke-RestMethod -Uri "https://api.telegram.org/bot$($Telegramtoken)/sendMessage?chat_id=$($Telegramchatid)&text=$($Message)"
}

# Пытаемся получить события Veeam
try {
    $A = Get-WinEvent -MaxEvents 1 -FilterHashTable @{Logname = "Veeam Backup"}
    
    if ($A) {
        # Получаем текст сообщения из данных события
        $EventMessage = ""
        
        # Пробуем несколько вариантов получения текста
        if ($A.Message) {
            $EventMessage = $A.Message
        } elseif ($A.Properties -and $A.Properties.Count -gt 0) {
            # Берём последний непустой Property (обычно там сообщение)
            for ($i = $A.Properties.Count - 1; $i -ge 0; $i--) {
                if ($A.Properties[$i].Value -and $A.Properties[$i].Value.ToString().Trim() -ne "") {
                    $EventMessage = $A.Properties[$i].Value.ToString()
                    break
                }
            }
        }
        
        Write-Host "Уровень события: $($A.LevelDisplayName)" -ForegroundColor Yellow
        Write-Host "Текст события: $EventMessage" -ForegroundColor Yellow
        
        # Отправляем только уровни, отличные от 4 (Information) и 3 (Warning)
        if ($A.Level -ne 4 -and $A.Level -ne 3) {
            # Получаем название задания (всё до первой скобки)
            $JobName = "Неизвестное задание"
            if ($EventMessage -match "^([^(]+)") {
                $JobName = $matches[1].Trim()
            }
            
            # Получаем имя сервера из поля Computer
            $ServerName = $A.MachineName
            if ([string]::IsNullOrEmpty($ServerName)) {
                $ServerName = "Неизвестный сервер"
            }
            
            # Формируем текст уведомления
            $Status = [char]0x274C  # ❌
            $FinalMessage = "$Status $JobName Failed`nServer: $ServerName"
            
            Write-Host "Отправка сообщения: $FinalMessage" -ForegroundColor Green
            Send-Telegram $FinalMessage
        } else {
            Write-Host "Уровень 4 (Information) или 3 (Warning). Сообщение пропущено." -ForegroundColor Red
        }
    }
} catch {
    # Если журнал Veeam не найден, отправляем тестовое сообщение
    $TestMessage = "$([char]0x2139) Тест VeeamBot — журнал Veeam не найден"
    Send-Telegram $TestMessage
}