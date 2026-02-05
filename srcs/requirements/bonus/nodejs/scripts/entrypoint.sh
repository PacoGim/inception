#! bin/sh

mkdir -p /var/www
cd /var/www
npm init -y
npm i express
cp -rf /usr/local/website/** ./

exec node /var/www/index.js
