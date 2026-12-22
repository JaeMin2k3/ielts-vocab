FROM nginx:alpine

# Render passes the port to listen on in $PORT (default 10000)
ENV PORT=10000

COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html stories.json words.json /usr/share/nginx/html/

EXPOSE 10000
