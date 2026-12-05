# Lost Island — Devlog Site

Сайт для игры Lost Island. Развёрнут на VPS в Docker-контейнере.

## Структура

```
site/
├── index.html          # Главная страница
├── craft.html          # Дерево крафта
├── style.css           # Стили в духе игры
├── assets/             # Скриншоты (pg_*.png)
├── Dockerfile          # Образ Nginx
├── nginx.conf          # Конфиг Nginx
├── docker-compose.yml  # Оркестрация
├── deploy.sh           # Скрипт деплоя
└── README.md           # Этот файл
```

## Быстрый старт

### 1. Скопируйте скриншоты

```bash
cd D:\SurvaivalGame
cp pg_*.png site/assets/
```

### 2. Запустите локально (для проверки)

```bash
cd site
docker-compose up
```

Сайт доступен на `http://localhost:8080`

### 3. Деплой на VPS

```bash
cd site
./deploy.sh
```

Сайт будет доступен на `https://lost.maxim-bv.ru`

## Настройка домена

1. Добавьте A-запись в DNS:
   ```
   lost → IP вашего VPS
   ```

2. Настройте SSL через Certbot:
   ```bash
   docker run -it --rm \
     -v /etc/letsencrypt:/etc/letsencrypt \
     -v /var/lib/letsencrypt:/var/lib/letsencrypt \
     certbot/certbot certonly --standalone \
     -d lost.maxim-bv.ru
   ```

3. Добавьте SSL в nginx.conf:
   ```nginx
   server {
       listen 443 ssl http2;
       server_name lost.maxim-bv.ru;
       
       ssl_certificate /etc/letsencrypt/live/lost.maxim-bv.ru/fullchain.pem;
       ssl_certificate_key /etc/letsencrypt/live/lost.maxim-bv.ru/privkey.pem;
       
       # ... остальной конфиг ...
   }
   ```

## Кастомизация

- **Логотип**: измените текст `.logo` в `index.html`
- **Цвета**: редактируйте `:root` в `style.css`
- **Контент**: правьте `index.html` и `craft.html`

## Технические детали

- **Фреймворк**: чистый HTML/CSS (без зависимостей)
- **Шрифты**: Inter + JetBrains Mono (Google Fonts)
- **Адаптивность**: мобильные устройства, планшеты, десктоп
- **Оптимизация**: gzip, кэширование статики, lazy-load для изображений

## Лицензия

Все материалы проекта Lost Island являются собственностью разработчика.
