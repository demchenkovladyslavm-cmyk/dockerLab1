# Використання готового образу Nginx
FROM nginx:latest

# Видалення стандартної сторінки Nginx
RUN rm -rf /usr/share/nginx/html/*

# Копіювання файлів сайту в контейнер
COPY nginx-site/ /usr/share/nginx/html/

# Відкриття порту вебсервера
EXPOSE 80

# Запуск Nginx у режимі переднього плану
CMD ["nginx", "-g", "daemon off;"]
