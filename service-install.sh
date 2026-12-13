#!/bin/bash

set -eu

SCRIPT_DIR="$(cd -- "$(dirname -- "$(readlink -f -- "$0")")" && pwd)"

sudo cp "${SCRIPT_DIR}/server-stack-router.service" /etc/systemd/system/server-stack-router.service

sudo chown -R root:root /etc/systemd/system/server-stack-router.service
sudo chmod 755 /etc/systemd/system/server-stack-router.service

sudo systemctl daemon-reload

sudo systemctl disable server-stack-router.service

sudo systemctl stop server-stack-router.service

sudo systemctl status server-stack-router.service --no-pager
