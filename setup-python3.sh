#!/usr/bin/env sh

set -e
set -x

HELPERSPATH="/helpers"

${HELPERSPATH}/apt-retry-install.sh python3-full
${HELPERSPATH}/apt-retry-install.sh python3-apt
${HELPERSPATH}/apt-retry-install.sh python3-pip
${HELPERSPATH}/apt-retry-install.sh python3-paramiko
${HELPERSPATH}/apt-retry-install.sh python3-requests
${HELPERSPATH}/apt-retry-install.sh python3-cryptography
${HELPERSPATH}/apt-retry-install.sh python3-icmplib
${HELPERSPATH}/apt-retry-install.sh python3-netifaces2
${HELPERSPATH}/apt-retry-install.sh python3-pycurl
${HELPERSPATH}/apt-retry-install.sh python3-dnspython
${HELPERSPATH}/apt-retry-install.sh python3-dateutil
${HELPERSPATH}/apt-retry-install.sh python3-mechanize
${HELPERSPATH}/apt-retry-install.sh python3-dateparser
${HELPERSPATH}/apt-retry-install.sh python3-py7zr
${HELPERSPATH}/apt-retry-install.sh python3-bs4
${HELPERSPATH}/apt-retry-install.sh python3-lxml
${HELPERSPATH}/apt-retry-install.sh python3-packaging
${HELPERSPATH}/apt-retry-install.sh python3-setuptools
${HELPERSPATH}/apt-retry-install.sh python3-secretstorage
${HELPERSPATH}/apt-retry-install.sh python3-aiofiles
${HELPERSPATH}/apt-retry-install.sh python3-cysignals-bare
${HELPERSPATH}/apt-retry-install.sh python3-aiohttp
${HELPERSPATH}/apt-retry-install.sh python3-aiohttp-socks
${HELPERSPATH}/apt-retry-install.sh python3-aiosmtplib
${HELPERSPATH}/apt-retry-install.sh python3-aiofiles
${HELPERSPATH}/apt-retry-install.sh python3-asyncssh
${HELPERSPATH}/apt-retry-install.sh python3-aioimaplib
${HELPERSPATH}/apt-retry-install.sh python3-aiosqlite
${HELPERSPATH}/apt-retry-install.sh python3-aiocsv
${HELPERSPATH}/apt-retry-install.sh python3-kubernetes

${HELPERSPATH}/pip-retry-install.sh nodriver
${HELPERSPATH}/pip-retry-install.sh dateparser
${HELPERSPATH}/pip-retry-install.sh price-parser

/usr/bin/python3 --version
