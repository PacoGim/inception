#! /bin/sh

mkdir -p /var/www
cd /var/www
curl https://wordpress.org/latest.tar.gz --output latest.tar.gz
tar -xzvf latest.tar.gz
rm latest.tar.gz
cp /usr/share/wp-config.php /var/www/wordpress/wp-config.php
chown -R nobody:nogroup /var/www/wordpress

exec php-fpm83 -F
