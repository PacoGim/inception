#!/bin/sh

export DB_ADMINER_READ_PASSWORD=$(cat /run/secrets/adminer_read)
export DB_ADMIN_PASSWORD=$(cat /run/secrets/db_admin)
export DB_WORDPRESS_ADMIN_PASSWORD=$(cat /run/secrets/wordpress_admin)

mariadb-install-db --user=mysql --datadir=/var/lib/mysql > /dev/null 2>&1

envsubst < /usr/local/bin/init.sql > /tmp/init.sql

exec mariadbd --user=mysql --datadir=/var/lib/mysql --init-file=/tmp/init.sql
