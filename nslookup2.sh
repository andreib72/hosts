#!/bin/bash

function check_ip() {
    name="$1"
    ip="$2"
    dns_server="$3"

    ns_ip=$(nslookup "$name" "$dns_server" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

    if [ -n "$ns_ip" ] && [ "$ns_ip" != "$ip" ]; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip names
do
    for name in $names
    do
        check_ip "$name" "$ip" "8.8.8.8"
    done
done
