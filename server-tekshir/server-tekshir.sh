#!/bin/bash

if [ ! -f "$1" ]; then
    echo "Xato: fayl topilmadi"
    exit 1
fi

ok=0
xato=0

while read host; do
    ip=$(dig +short $host)
    if [ -n "$ip" ]; then
        dns_natija="OK"
    else
        dns_natija="XATO"
    fi

    if ping -c 1 -W 2 $host > /dev/null 2>&1; then
        ping_natija="OK"
    else
        ping_natija="XATO"
    fi

    kod=$(curl -s -L -o /dev/null -w "%{http_code}" $host)
    echo "$host | dns: $dns_natija | ping: $ping_natija | http: $kod"

    if [ "$kod" = "200" ]; then
        ok=$((ok+1))
    else
        xato=$((xato+1))
    fi
done < "$1"

echo "Jami: $((ok+xato)) ta host | ishladi: $ok | xato: $xato"
