FROM alpine:3.21.5

RUN apk update && apk upgrade

RUN apk add --no-cache bash curl docker-cli tini && rm -rf /var/cache/apk/*

RUN wget https://github.com/portainer/portainer/releases/download/2.27.4/portainer-2.27.4-linux-amd64.tar.gz

RUN tar -xf portainer-2.27.4-linux-amd64.tar.gz

RUN mkdir /data

EXPOSE 9000

CMD ["./portainer/portainer", "--no-analytics", "--bind", "0.0.0.0:9000", "--data", "/data"]
