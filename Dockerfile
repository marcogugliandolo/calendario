FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/
COPY fotos/ /usr/share/nginx/html/fotos/
COPY musica.mp3* /usr/share/nginx/html/
