FROM alpine:3.21.5

COPY /scripts/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY /conf/wp-config.php /usr/share/wp-config.php

RUN chmod +x /usr/local/bin/entrypoint.sh

RUN mkdir -p /run/php

RUN apk update && apk upgrade
RUN apk add --no-cache wget curl tini ca-certificates php-fpm php83 fcgi php83-cgi mariadb-client php83-mysqli php83-pdo_mysql

RUN update-ca-certificates

RUN sed -i 's|^listen = .*|listen = 0.0.0.0:9000|' /etc/php83/php-fpm.d/www.conf

ENTRYPOINT ["/sbin/tini", "/usr/local/bin/entrypoint.sh" ]
