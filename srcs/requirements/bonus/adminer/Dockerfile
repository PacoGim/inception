FROM alpine:3.21.5

RUN apk add --no-cache php83 php83-session php83-mysqli wget tini


RUN mkdir -p /var/www/html \
 && wget https://github.com/vrana/adminer/releases/download/v5.2.0/adminer-5.2.0.php -O index.php

EXPOSE 3363

CMD ["/sbin/tini", "php83", "-S", "0.0.0.0:3363", "-t", "/"]