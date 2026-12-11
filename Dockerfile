FROM docker.io/openresty/openresty:1.31.9.1-2-bookworm-fat@sha256:f77827c945031dd652cf02bb69ba478f7a3c71a6c12e71db7c6df6e943134c23

COPY openresty.conf.template /etc/nginx/templates/default.conf.template
COPY environment.main /etc/nginx/conf.d/environment.main
COPY start-openresty.sh /usr/local/bin/start-openresty
COPY lua/ /app/lua/
COPY public/ /app/public/

RUN chmod 0555 /usr/local/bin/start-openresty

ENV PORT=8080
ENV APP_NAME="OpenResty on Railway"
ENV GREETING="Hello from OpenResty"

EXPOSE 8080

ENTRYPOINT ["/usr/local/bin/start-openresty"]
