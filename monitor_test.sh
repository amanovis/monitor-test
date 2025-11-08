#!/bin/bash

# Конфигурация
PROCESS_NAME="test"
MONITOR_URL="https://test.com/monitoring/test/api"
LOG_FILE="/var/log/monitoring.log"
STATE_FILE="/var/run/${PROCESS_NAME}_pid"

# Проверка доступности сервера мониторинга
check_server() {
  curl -fs -o /dev/null "$MONITOR_URL"
  return $?
}

# Основная логика
main() {
  pid=$(pgrep -x "$PROCESS_NAME")

  # Если процесс запущен
  if [[ -n "$pid" ]]; then
    # Проверяем, не был ли он перезапущен
    if [[ -f "$STATE_FILE" ]]; then
      old_pid=$(cat "$STATE_FILE")
      if [[ "$pid" != "$old_pid" ]]; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') | Процесс $PROCESS_NAME был перезапущен (PID: $pid)" >> "$LOG_FILE"
      fi
    fi

    echo "$pid" > "$STATE_FILE"

    # Пингуем сервер мониторинга
    if ! check_server; then
      echo "$(date '+%Y-%m-%d %H:%M:%S') | Сервер мониторинга недоступен" >> "$LOG_FILE"
    fi

  else
    # Процесс не запущен — ничего не делаем
    exit 0
  fi
}

main
