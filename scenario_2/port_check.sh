#!/bin/bash

check_port() {
    if timeout 3 telnet "$1" "$2" 2>&1 | grep -q "Connected"; then
        echo "$1 port $2: OPEN"
    else
        echo "$1 port $2: CLOSED"
    fi
}

echo "Checking Web Server (Port 80)..."
check_port localhost 80

echo "Checking SSH (Port 22)..."
check_port localhost 22

echo "Checking MySQL (Port 3306)..."
check_port localhost 3306

# Test MySQL with the network IP (not localhost)
IP=$(hostname -I | awk '{print $1}')
echo "Checking MySQL on network IP..."
check_port "$IP" 3306

echo "MySQL listening address:"
ss -tln | grep ":3306 " || echo "Nothing is listening on port 3306"
