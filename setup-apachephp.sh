#!/usr/bin/env sh

set -e
set -x

HELPERSPATH="/helpers"

${HELPERSPATH}/apt-retry-install.sh php-fpm
/usr/sbin/a2enmod proxy_fcgi
/usr/sbin/a2enmod setenvif
PHPMODULE=$(for item in $(ls /etc/apache2/conf-available/php*-fpm.conf) ; do basename $item ; done | sort --version-sort | tail -n 1)
[ "$PHPMODULE" != "" ]
/usr/sbin/a2enconf $(echo $PHPMODULE | awk '{print substr($0,1,length($0)-5)}')

${HELPERSPATH}/apt-retry-install.sh php-sqlite3
${HELPERSPATH}/apt-retry-install.sh php-gd
/usr/bin/php -m
