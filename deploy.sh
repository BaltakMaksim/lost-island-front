#!/bin/bash

# Скрипт для деплоя сайта Lost Island на VPS
# Использование: ./deploy.sh

# Настройки
VPS_USER="root"
VPS_HOST="maxim-bv.ru"
REMOTE_DIR="/var/www/lost-island"
SITE_DIR="./"

echo "🚀 Деплой Lost Island Devlog на VPS..."

# 1. Создаём папку на VPS
echo "📁 Создаём папку на сервере..."
ssh ${VPS_USER}@${VPS_HOST} "mkdir -p ${REMOTE_DIR}"

# 2. Копируем файлы
echo "📤 Копируем файлы сайта..."
rsync -avz --delete \
    --exclude='.git' \
    --exclude='*.md' \
    --exclude='Dockerfile' \
    --exclude='docker-compose.yml' \
    ${SITE_DIR} ${VPS_USER}@${VPS_HOST}:${REMOTE_DIR}/

echo "✅ Файлы скопированы!"

# 3. Перезапускаем контейнер (если используется Docker)
echo "🔄 Перезапускаем контейнер..."
ssh ${VPS_USER}@${VPS_HOST} "cd ${REMOTE_DIR} && docker-compose down && docker-compose up -d"

echo "🎉 Деплой завершён! Сайт доступен по адресу:"
echo "   https://lost.maxim-bv.ru"
