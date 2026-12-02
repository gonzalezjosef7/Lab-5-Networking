#!/bin/bash
# Author: Josef Gonzalez
# Purpose: Provide network troubleshooting suggestions

# Ask the user which server they are troubleshooting
echo 'Select your server version:'
echo '1. Ubuntu Server 26.04 LTS'
echo '2. CentOS Stream 10'
read -r -p 'Enter 1 or 2: ' choice

# Display suggestions based on the selected server
case "$choice" in
    1)
        echo 'Ubuntu Server troubleshooting'
        echo 'No internet: Run ip -br address, ip route, and ping -c 4 8.8.8.8'
        echo 'Static IP: Review sudo cat /etc/netplan/*.yaml'
        echo 'Edit the appropriate Netplan YAML file with your assigned IP, prefix, gateway and DNS.'
        echo 'Validate with sudo netplan generate and test with sudo netplan try from the VM console.'
        echo 'DNS: Run resolvectl status and nslookup google.com'
        echo 'Trace: Run traceroute -m 10 google.com'
        ;;
    2)
        echo 'CentOS Stream 10 troubleshooting'
        echo 'No internet: Run nmcli device status, ip route, and ping -c 4 8.8.8.8'
        echo 'Static IP: Run nmcli connection show to identify the connection.'
        echo 'Use sudo nmtui to edit the connection and enter the assigned IP, prefix, gateway and DNS.'
        echo 'Apply changes from the VM console to avoid losing SSH access.'
        echo 'DNS: Run nmcli device show and nslookup google.com'
        echo 'Trace: Run traceroute -m 10 google.com'
        ;;
    *)
        echo 'Invalid selection. Please run the script again and enter 1 or 2.'
        exit 1
        ;;
esac
