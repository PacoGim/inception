FROM alpine:3.21.5

RUN apk update && apk upgrade

COPY "./conf/redis.conf" "/etc/redis.conf"

RUN apk add --no-cache redis tini

CMD ["redis-server" , "/etc/redis.conf"]
