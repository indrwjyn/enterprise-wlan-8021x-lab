#!/usr/bin/env bash
# Run as root on DebianServer. Copy the files in configs/debian-server first.
set -euo pipefail
apt update && apt install -y freeradius freeradius-utils vlan
hostnamectl set-hostname radius.synergy.internal
# Send VLAN attributes in the PEAP tunnel
sed -i '/use_tunneled_reply/,/if (0)/ s/if (0)/if (1)/' /etc/freeradius/3.0/sites-available/inner-tunnel
freeradius -CX | tail -n 3
systemctl enable freeradius
systemctl restart freeradius
# Test: radtest staf-niko <PASSWORD_STAF> 192.168.20.10 0 <RADIUS_SECRET>
