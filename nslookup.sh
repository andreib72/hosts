#!/bin/bash

cat /etc/hosts | while read ip names
do
    for name in $names
    do
        # Verificam IP-ul returnat de nslookup
        ns_ip=$(nslookup "$name" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

        if [ -n "$ns_ip" ] && [ "$ns_ip" != "$ip" ]; then
            echo "Bogus IP for $name in /etc/hosts!"
        fi
    done
    echo "Andrei"
done
