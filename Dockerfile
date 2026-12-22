# Trang tĩnh chạy bằng nginx, dùng cho Render Web Service (Docker)
FROM nginx:alpine
ENV PORT=10000
COPY default.conf.template /etc/nginx/templates/default.conf.template
COPY index.html words.json stories.json extra.json /usr/share/nginx/html/
EXPOSE 10000
