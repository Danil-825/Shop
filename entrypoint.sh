#!/bin/bash
set -e

# Удаляем pid файл если есть
rm -f /app/tmp/pids/server.pid

# Создаем и мигрируем базу данных
bundle exec rails db:create
bundle exec rails db:migrate

# Запускаем команду
exec "$@"