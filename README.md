# Process Monitoring Script

Bash script for monitoring process "test" in Linux environment.

## Features
- Starts automatically on system boot (systemd timer)
- Runs every minute  
- Monitors process "test" status using `pgrep -x`
- Sends HTTPS requests to `https://test.com/monitoring/test/api` when process is running
- Logs process restarts to `/var/log/monitoring.log`
- Logs monitoring server availability issues

## Files
- `monitoring.sh` - main monitoring script
- `monitoring.service` - systemd service unit
- `monitoring.timer` - systemd timer unit (autostart + runs every minute)
- `install.sh` - installation script

## Installation
```bash
sudo ./install.sh

## Возможности
- Автоматический запуск при загрузке системы (таймер systemd)
- Запускается каждую минуту
- Отслеживает состояние процесса «test» с помощью `pgrep -x`
- Отправляет HTTPS-запросы на `https://test.com/monitoring/test/api` во время работы процесса
- Регистрирует перезапуски процесса в `/var/log/monitoring.log`
- Регистрирует проблемы с доступностью сервера мониторинга

## Файлы
- `monitoring.sh` - основной скрипт мониторинга
- `monitoring.service` - сервисный модуль systemd
- `monitoring.timer` - таймер systemd (автозапуск + запуск каждую минуту)
- `install.sh` - скрипт установки

## Установка
```bash
sudo ./install.sh
