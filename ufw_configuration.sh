#!/bin/bash

# UFW Firewall Configuration
# Task 2 - Cybersecurity Practical

set -e

echo "Setting default firewall policies..."
ufw default deny incoming
ufw default allow outgoing

echo "Configuring firewall rules..."
ufw allow 22/tcp
ufw deny 80/tcp
ufw allow 443/tcp
ufw deny 23/tcp

echo "Enabling UFW..."
ufw --force enable

echo "Displaying firewall status..."
ufw status verbose

echo "UFW configuration completed."

