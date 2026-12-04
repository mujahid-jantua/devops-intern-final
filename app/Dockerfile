FROM nginx:1.27-alpine

ARG BUILD_SHA=local

# Replace the default NGINX server configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Configure NGINX to store its PID in a writable directory
RUN sed -i 's|pid        /run/nginx.pid;|pid /tmp/nginx.pid;|' /etc/nginx/nginx.conf

# Copy the application page
COPY index.html /usr/share/nginx/html/index.html

# Inject the build identifier into the HTML page
RUN sed -i "s/BUILD_ID_PLACEHOLDER/${BUILD_SHA}/g" /usr/share/nginx/html/index.html

# Create a non-root user
RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup && \
    chown -R appuser:appgroup /usr/share/nginx/html /var/cache/nginx /var/run

# Configure NGINX to use writable temporary directories
RUN mkdir -p /tmp/nginx/client_temp /tmp/nginx/proxy_temp \
    /tmp/nginx/fastcgi_temp /tmp/nginx/uwsgi_temp /tmp/nginx/scgi_temp && \
    chown -R appuser:appgroup /tmp/nginx

USER appuser

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/healthz || exit 1

CMD ["nginx", "-g", "daemon off;"]
