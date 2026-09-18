FROM nginx:1.27-alpine

# Remove default nginx config
RUN rm /etc/nginx/conf.d/default.conf

# Copy custom config
COPY nginx.conf /etc/nginx/conf.d/site.conf

# Copy static site and assets
COPY index.html /usr/share/nginx/html/index.html
COPY imágenes /usr/share/nginx/html/imágenes

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
