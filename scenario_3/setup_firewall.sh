#!/bin/bash

# Default rules
sudo ufw default deny incoming
sudo ufw default allow outgoing

# Allow SSH only from local network
sudo ufw allow from 192.168.1.0/24 to any port 22 proto tcp

# Allow HTTP and HTTPS from everywhere
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# Enable firewall after adding the rules
sudo ufw --force enable

# Save firewall rules
sudo ufw status numbered > firewall_rules.txt

echo "Firewall configured successfully."
echo "Rules saved in firewall_rules.txt"
