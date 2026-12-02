#!/bin/bash

# Author: Josef Gonzalez
# Purpose: Collect and save network information

# Create a folder for network reports
mkdir -p ~/NetworkingLab/reports

# Create a filename containing my name, date, and purpose
report=~/NetworkingLab/reports/Josef_Gonzalez_$(date +%Y-%m-%d)_$(hostname)_Network_Info.txt

{
    # Display system information
    echo "===== SYSTEM INFORMATION ====="
    date
    hostnamectl

    # Display network interfaces and IP addresses
    echo
    echo "===== NETWORK INTERFACES ====="
    ip -br address

    # Display routing information
    echo
    echo "===== ROUTING INFORMATION ====="
    ip route

    # Display DNS configuration
    echo
    echo "===== DNS CONFIGURATION ====="
    cat /etc/resolv.conf

    # Display additional DNS information on Ubuntu
    if command -v resolvectl >/dev/null 2>&1; then
        resolvectl status
    fi

    # Display network connections and listening ports
    echo
    echo "===== NETWORK CONNECTIONS ====="
    ss -tun
    ss -tuln

    # Test internet connectivity
    echo
    echo "===== CONNECTIVITY TEST ====="
    ping -c 4 -W 2 8.8.8.8

    # Test DNS resolution
    echo
    echo "===== DNS TEST ====="
    nslookup google.com

} 2>&1 | tee "$report"

echo
echo "Network report saved to: $report"
