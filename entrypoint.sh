#!/bin/sh

stop () {
    awg-quick down wg0
    exit 0
}
trap stop SIGTERM SIGINT SIGQUIT

# kill daemons in case of restart
awg-quick down /etc/amneziawg/wg0.conf

# start daemons if configured
if [ -f /etc/amneziawg/wg0.conf ]; then (awg-quick up /etc/amneziawg/wg0.conf); fi

echo "Public key '$(sudo cat /etc/amneziawg/wg0.conf | sed -n 's/^PrivateKey = //p' | awg pubkey)'"
sleep infinity &
wait $!
