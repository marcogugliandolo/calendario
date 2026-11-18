FROM nginx:alpine
RUN apk add --no-cache tzdata
ENV TZ=Europe/Madrid \
    PREVIEW_KEY=""
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY . /usr/share/nginx/html/
