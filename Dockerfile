FROM nginx:1.27-alpine
ARG MODULE
COPY apps/${MODULE}/ /usr/share/nginx/html/
COPY shared/ /usr/share/nginx/html/assets/
EXPOSE 80
