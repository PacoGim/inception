FROM alpine:3.21.5

RUN apk add --no-cache nginx openssl tini

RUN mkdir -p /etc/nginx/ssl /var/run/nginx /var/www/wordpress

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout /etc/nginx/ssl/certificate.key -out /etc/nginx/ssl/certificate.crt -subj "/C=FR/ST=Paris/L=Paris/O=42/OU=Student/CN=pgimeno/UID=pgimeno.42.fr"

RUN chmod 400 /etc/nginx/ssl/certificate.crt /etc/nginx/ssl/certificate.key

RUN apk del openssl

COPY conf/nginx.conf /etc/nginx/nginx.conf

RUN chmod -R 755 /etc/nginx

EXPOSE 443

CMD ["/sbin/tini", "nginx", "-g", "daemon off;"]
