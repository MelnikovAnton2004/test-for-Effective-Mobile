# test-for-Effective-Mobile

# Monitor Test Process

Скрипт и systemd-юниты для мониторинга процесса `test` в Linux.  
Функционал:
- Проверяет процесс `test` каждую минуту.
- Если процесс запущен — делает запрос к `https://test.com/monitoring/test/api`.
- Если процесс был перезапущен — пишет сообщение в `/var/log/monitoring.log`.
- Если сервер мониторинга недоступен — пишет сообщение в `/var/log/monitoring.log`.

## Установка

1. Скопировать скрипт:
   sudo cp test.sh /usr/local/bin/test.sh
   sudo chmod +x /usr/local/bin/test.sh

2. Скопировать unit и timer:
    sudo cp test.service /etc/systemd/system/test.service
    sudo cp test.timer /etc/systemd/system/test.timer
3. Перезагрузить systemd:
    sudo systemctl daemon-reload
4. Включить и запустить таймер:
    sudo systemctl enable test.timer
    sudo systemctl start test.timer
5. Проверить логи:
    tail -f /var/log/monitoring.log
