
FROM nginx:1.28-alpine

LABEL maintainer="DevOps Intern Assessment"

ARG BUILD_SHA=local
ENV BUILD_SHA=${BUILD_SHA}

# Remove the default website
RUN rm -rf /usr/share/nginx/html/*

# Copy our application
COPY app/ /usr/share/nginx/html/

# Create the health endpoint
RUN printf 'healthy\n' > /usr/share/nginx/html/healthz

# Configure NGINX for non-root execution
RUN sed -i 's/listen       80;/listen       8080;/' /etc/nginx/conf.d/default.conf \
    && sed -i 's/listen  \[::\]:80;/listen  [::]:8080;/' /etc/nginx/conf.d/default.conf \
    && sed -i 's|pid        /run/nginx.pid;|pid        /tmp/nginx.pid;|' /etc/nginx/nginx.conf \
    && sed -i 's/user  nginx;/# user nginx;/' /etc/nginx/nginx.conf \
    && sed -i '/http {/a\
    client_body_temp_path /tmp/nginx-cache/client_temp;\
    proxy_temp_path /tmp/nginx-cache/proxy_temp;\
    fastcgi_temp_path /tmp/nginx-cache/fastcgi_temp;\
    uwsgi_temp_path /tmp/nginx-cache/uwsgi_temp;\
    scgi_temp_path /tmp/nginx-cache/scgi_temp;' /etc/nginx/nginx.conf \
    && mkdir -p /tmp/nginx-cache/client_temp \
                /tmp/nginx-cache/proxy_temp \
                /tmp/nginx-cache/fastcgi_temp \
                /tmp/nginx-cache/uwsgi_temp \
                /tmp/nginx-cache/scgi_temp \
    && chown -R nginx:nginx /tmp/nginx-cache

USER nginx

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1

CMD ["nginx", "-g", "daemon off;"]
