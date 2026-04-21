#!/bin/bash

/usr/sbin/sshd -D &
rclone --config /CFG/rclone/rclone.conf rcd --rc-web-gui --rc-addr :5572 --rc-user lfvasquez --rc-pass password  &
crond -f