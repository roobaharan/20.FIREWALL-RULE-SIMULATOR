#!/bin/bash

# Firewall Rule Simulator

echo "=================================="
echo "       FIREWALL RULE SIMULATOR"
echo "=================================="

# Function to check firewall rules
check_firewall() {
    local ip=$1
    local port=$2
    local protocol=$3

    # Rule 1: Allow HTTP traffic
    if [[ "$ip" == 192.168.1.* && "$port" == "80" && "$protocol" == "TCP" ]]; then
        echo "RESULT: TRAFFIC ALLOWED"
        echo "Reason: HTTP traffic is permitted."
    
    # Rule 2: Allow HTTPS traffic
    elif [[ "$ip" == 192.168.1.* && "$port" == "443" && "$protocol" == "TCP" ]]; then
        echo "RESULT: TRAFFIC ALLOWED"
        echo "Reason: HTTPS traffic is permitted."

    # Rule 3: Block Telnet traffic
    elif [[ "$port" == "23" ]]; then
        echo "RESULT: TRAFFIC BLOCKED"
        echo "Reason: Telnet traffic is prohibited."

    # Rule 4: Block SSH traffic
    elif [[ "$port" == "22" ]]; then
        echo "RESULT: TRAFFIC BLOCKED"
        echo "Reason: SSH traffic is prohibited."

    # Default rule
    else
        echo "RESULT: TRAFFIC BLOCKED"
        echo "Reason: No matching allow rule found."
    fi
}

# Get user input
read -p "Enter Source IP Address: " ip
read -p "Enter Destination Port: " port
read -p "Enter Protocol (TCP/UDP): " protocol

# Convert protocol to uppercase
protocol=$(echo "$protocol" | tr '[:lower:]' '[:upper:]')

echo ""
echo "Checking Firewall Rules..."
echo "----------------------------------"

# Validate input
if [[ ! "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] ||
   [[ ! "$port" =~ ^[0-9]+$ ]] ||
   (( port < 1 || port > 65535 )) ||
   [[ "$protocol" != "TCP" && "$protocol" != "UDP" ]]; then
    echo "Invalid input!"
    exit 1
fi

# Check firewall
check_firewall "$ip" "$port" "$protocol"

echo "----------------------------------"
echo "Firewall Inspection Completed."
