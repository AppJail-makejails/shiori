#!/bin/sh

set -e

. /lib.subr

create_user

chown -R noroot:noroot /var/db/shiori

if [ $# -eq 0 ]; then
    set -- shiori server
fi

if [ "$1" = "shiori" ]; then
    set -- su-exec noroot "$@"
fi

exec "$@"
