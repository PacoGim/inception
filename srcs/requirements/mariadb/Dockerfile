FROM alpine:3.21.5

RUN apk update && apk upgrade

COPY /scripts/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

COPY /conf/my.cnf /etc/my.cnf
RUN chmod a+rw /etc/my.cnf

COPY /conf/init.sql /usr/local/bin/init.sql

RUN apk add --no-cache nano mariadb mariadb-client tini gettext

RUN mkdir -p /run/mysqld
RUN chown -R mysql:mysql /run/mysqld
RUN mariadb-install-db --user=mysql --datadir=/var/lib/mysql

ENTRYPOINT ["/sbin/tini", "/usr/local/bin/entrypoint.sh"]
