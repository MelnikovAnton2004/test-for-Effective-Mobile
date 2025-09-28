#!/bin/bash

LOG_FILE="/var/log/monitoring.log"
API_URL="https://test.com/monitoring/test/api"
PROCESS_NAME="test"

PID=$(pgrep -x "$PROCESS_NAME")

# Если процесс не запущен выходим
if [ -z "$PID" ]; then
    exit 0
fi

# Проверяем, был ли процесс перезапущен
LAST_PID_FILE="/var/run/${PROCESS_NAME}_last.pid"

if [ -f "$LAST_PID_FILE" ]; then
    LAST_PID=$(cat "$LAST_PID_FILE")
    if [ "$PID" != "$LAST_PID" ]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') — Процесс $PROCESS_NAME был перезапущен" >> "$LOG_FILE"
    fi
fi

echo "$PID" > "$LAST_PID_FILE"

# Проверяем доступность сервера мониторинга
curl -s -o /dev/null -w "%{http_code}" "$API_URL" --connect-timeout 5 | grep -q "200"
if [ $? -ne 0 ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') — Сервер мониторинга недоступен" >> "$LOG_FILE"
fi