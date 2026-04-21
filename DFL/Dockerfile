FROM deathwalker66/golang AS builder

WORKDIR /APP

RUN set -ex ;\ 
### Install Git
    apk --no-cache add \
    git \
    gcc \
    musl-dev ;\ 
### Git RClone
    git clone https://github.com/rclone/rclone.git ;\
### Make RClone
    cd rclone ;\
    export PATH=$PATH:/usr/local/go/bin ;\
    # go build ;\
    go build -ldflags="-s -w" . 
    # ./rclone version

FROM deathwalker66/alpine

LABEL Maintainer="CatDEV <dev.catnet@gmail.com>"

### COPY
COPY ./PRC/profile /etc/profile
COPY --from=builder /APP/rclone/rclone /usr/bin/
COPY SCP /SCP

### [ RUN ]
RUN set -eux ;\ 
### Install Packages
    apk --no-cache add \
### fuse
    fuse ;\
### Set RClone 
    chown root:root /usr/bin/rclone ;\
    chmod 755 /usr/bin/rclone ;\
    rclone version ;\
### Crontab
    crontab -l | { cat; echo "* *    *   *   *	run-parts /etc/periodic/1min"; } | crontab - ;\
    crontab -l | { cat; echo "*/30   *    *   *   *	run-parts /etc/periodic/30min"; } | crontab - ;\
### Set Data Dir
    mkdir /DAT ;\
    chmod -R 777 /DAT ;\
### Set Config Dir
    mkdir /CFG ;\
    chmod -R 777 /CFG ;\
### Set Script Dir
    chmod +x /SCP/* ;\
### Set COM Dir
    chmod -R 777 /COM ;\   
### Clean [!]
    /SCP/clean.sh

### [ EXPOSE ]
EXPOSE 22 5572

### [ ENTRYPOINT ]
ENTRYPOINT ["/usr/bin/dumb-init", "--"]

### [ CMD ]
CMD ["/SCP/entrypoint.sh"]
