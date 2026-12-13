#!/bin/bash

set -eu

sudo systemctl enable --now server-stack-router.service

sudo systemctl status server-stack-router.service --no-pager
