#!/bin/bash

echo "Enter IP Address:"
read ip

# Check Valid IP Format

if [[ $ip =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]
then
    echo "Valid IP Address"

    # Private IP Check

    if [[ $ip == 192.168.* ]] || [[ $ip == 10.* ]] || [[ $ip == 172.16.* ]]
    then
        echo "Private IP Address"

    # Loopback Check

    elif [[ $ip == 127.* ]]
    then
        echo "Loopback IP Address"

    # Public IP

    else
        echo "Public IP Address"
    fi

    # Blocked IP Check

    if grep -q "$ip" blocked_ips.txt
    then
        echo "Security Alert: Blocked IP detected"
    else
        echo "IP Safe"
    fi

else
    echo "Invalid IP Address"
fi
