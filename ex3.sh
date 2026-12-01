#! /bin/bash

cat /etc/hosts | while read ip nume rest || [ -n "$ip" ]
do
    if [ -z "$ip" ] || [[ "$ip" == \#* ]]; then
        continue
    fi

    if [[ "$ip" == *:* ]] || [[ "$ip" == 127.* ]]; then
        continue
    fi

    answer=$(nslookup -type=a "$nume" 8.8.8.8 2>/dev/null | tail -n +4)

    if ! echo "$answer" | grep -qw "$ip"; then
       echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
