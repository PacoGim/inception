FROM alpine:3.21.5

RUN apk update && apk upgrade

RUN apk add --no-cache vsftpd tini

RUN adduser -D ftpuser && echo "ftpuser:ftpuser" | chpasswd && mkdir -p /home/ftpuser/ftp && chown -R ftpuser:ftpuser /home/ftpuser
RUN chmod a-w /home/ftpuser && chmod u+w /home/ftpuser/ftp

RUN touch /home/ftpuser/ftp/file_test.txt

COPY conf/vsftpd.conf /etc/vsftpd/vsftpd.conf

EXPOSE 2121
EXPOSE 30000-30009

CMD ["/sbin/tini", "/usr/sbin/vsftpd", "/etc/vsftpd/vsftpd.conf"]
