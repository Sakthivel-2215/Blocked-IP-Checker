#!/bin/bash

echo "Enter IP Address:"
read ip

# Check IP format

if [[ $ip =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]
then

    # Split IP into octets
    IFS='.' read -r o1 o2 o3 o4 <<< "$ip"

    # Check each octet is between 0 and 255
    if (( o1 <= 255 && o2 <= 255 && o3 <= 255 && o4 <= 255 ))
    then

        echo "Valid IP Address"

        # Private IP Check

        if [[ $ip == 10.* ]] || [[ $ip == 192.168.* ]] || \
           (( o1 == 172 && o2 >= 16 && o2 <= 31 ))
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

        if grep -Fxq "$ip" blocked_ips.txt
        then
            echo "Security Alert: Blocked IP detected"
            risk="HIGH"
        else
            echo "IP Safe"
            risk="LOW"
        fi

        # Report

        echo "----------------------"
        echo "IP Analysis Report"
        echo "----------------------"
        echo "IP Address : $ip"
        echo "Risk Level : $risk"
        echo "Checked On : $(date)"
        echo "----------------------"

        # Save log

        echo "$(date) - $ip - Risk:$risk" >> ip_logs.txt

    else
        echo "Invalid IP Address"
    fi

else
    echo "Invalid IP Address"
fi
