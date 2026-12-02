#!/bin/bash
verif_ip() {
    answer=$(nslookup -type=a "$1" "$3" 2>/dev/null | tail -n +4)
    if ! echo "$answer" | grep -qw "$2"; then
       echo "Bogus IP for $1 in /etc/hosts"
    fi
}

cat /etc/hosts | while read ip nume rest || [ -n "$ip" ]
do
    if [ -z "$ip" ] || [[ "$ip" == \#* ]]; then
       continue
    fi

    if [[ "$ip" == *:* ]] || [[ "$ip" == 127.* ]]; then
       continue
    fi

    verif_ip "$nume" "$ip" 8.8.8.8
done
echo "Student A: milcurobert29"
