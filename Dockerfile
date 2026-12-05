FROM nginx:alpine

# Копируем файлы сайта
COPY . /usr/share/nginx/html/

# Копируем конфиг Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Открываем порт 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
