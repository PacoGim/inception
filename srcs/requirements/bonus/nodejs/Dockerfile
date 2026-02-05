FROM alpine:3.21.5

RUN apk update && apk upgrade

COPY ./website /usr/local/website
COPY ./scripts/entrypoint.sh /usr/local/entrypoint.sh

RUN chmod +x /usr/local/entrypoint.sh

RUN apk add --no-cache nodejs nano npm tini

ENTRYPOINT ["/sbin/tini", "/usr/local/entrypoint.sh" ]
