#!/bin/bash

verify-IP() {
    local file_ip="$1"
    local hostname="$2"

    if [[ -z "$file_ip" || -z "$hostname" ]]; then
        return 2
    fi

    local real_ip
    real_ip=$(nslookup "$hostname")

    if [[ -z "$real_ip" ]]; then
        return 3
    fi

    if [[ "$file_ip" != "$real_ip" ]]; then
        return 1
    fi

    return 0
}

HOSTS_FILE="$HOME/etc/hosts"

if [[ ! -f "$HOSTS_FILE" ]]; then
    exit 1
fi

while read -r line; do
    if [[ -z "$line" || "$line" =~ ^# ]]; then
        continue
    fi

    read -r ip name <<< "$line"
    if [[ -n "$ip" && -n "$name" ]]; then
        verify-IP "$ip" "$name"
    fi

done < "$HOSTS_FILE"