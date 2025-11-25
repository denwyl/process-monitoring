#!/bin/bash
# Скрипт для мониторинга процесса test

LOG_FILE="/var/log/monitoring.log"
PROCESS_NAME="test"  # ВОЗВРАЩАЕМ: мониторим процесс test
STATUS_FILE="/var/run/monitoring_status"
MONITORING_URL="https://test.com/monitoring/test/api"  # ТЕСТОВЫЙ URL (работающий)

# Функция для записи в лог
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Функция для отправки HTTPS запроса
send_monitoring_request() {
    # Используем curl для отправки HTTPS запроса
    local response_code
    response_code=$(curl -s -o /dev/null -w "%{http_code}" \
        -H "User-Agent: MonitoringScript" \
        "$MONITORING_URL" \
        --connect-timeout 10 \
        --max-time 30)
    
    if [ "$response_code" -eq 200 ]; then
        log_message "УСПЕХ: Запрос к серверу мониторинга выполнен"
    else
        log_message "ОШИБКА: Сервер мониторинга недоступен. Код: $response_code"
    fi
}

# Определяем текущий статус
if pgrep -x "$PROCESS_NAME" > /dev/null; then
    CURRENT_STATUS="running"
else
    CURRENT_STATUS="stopped"
fi

# Читаем предыдущий статус
if [ -f "$STATUS_FILE" ]; then
    PREVIOUS_STATUS=$(cat "$STATUS_FILE")
else
    PREVIOUS_STATUS="unknown"
fi

# Логируем если статус изменился
if [ "$PREVIOUS_STATUS" = "running" ] && [ "$CURRENT_STATUS" = "stopped" ]; then
    log_message "ПЕРЕЗАПУСК: Процесс $PROCESS_NAME был остановлен"
elif [ "$PREVIOUS_STATUS" = "stopped" ] && [ "$CURRENT_STATUS" = "running" ]; then
    log_message "ПЕРЕЗАПУСК: Процесс $PROCESS_NAME был запущен"
fi

# Если процесс запущен - отправляем запрос на сервер мониторинга
if [ "$CURRENT_STATUS" = "running" ]; then
    send_monitoring_request
fi

# Сохраняем текущий статус для следующей проверки
echo "$CURRENT_STATUS" > "$STATUS_FILE"
