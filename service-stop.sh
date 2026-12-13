#!/bin/bash

set -eu

sudo systemctl disable server-stack-router.service

sudo systemctl stop server-stack-router.service

sudo systemctl status server-stack-router.service --no-pager
