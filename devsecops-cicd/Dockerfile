FROM nginx/nginx-unprivileged:1.30.9-alpine3.24

# Refresh Alpine packages so the image includes available security fixes.
USER root
RUN apk upgrade --no-cache
USER nginx

COPY app/ /usr/share/nginx/html/

EXPOSE 8080
