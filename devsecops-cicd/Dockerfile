FROM nginxinc/nginx-unprivileged:stable-alpine

# Refresh Alpine packages so the image includes available security fixes.
USER root
RUN apk upgrade --no-cache
USER nginx

COPY app/ /usr/share/nginx/html/

EXPOSE 8080
