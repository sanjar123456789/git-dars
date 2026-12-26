#!/bin/bash
if [ -z "$1" ]; then
    echo "Manzil yozing: ./tarmoq.sh google.com"
    exit 1
fi
echo "Tekshiruv boshlandi"
if ping -c 4 $1 > /dev/null; then
    echo "OK"
else 
    echo "XATO"
fi
echo "Mening IP manzilim:"
ip -4 a show eth0 | grep inet
