#!/usr/bin/env bash
# Run as root on DebianOS. Usage: ./03-client-tests.sh staff | guest
set -euo pipefail
case "${1:-}" in
staff)
  nmcli con add type vlan con-name vlan10 ifname enp0s8.10 dev enp0s8 id 10 ipv4.method auto
  nmcli con mod vlan10 +ipv4.routes "192.168.20.0/24 192.168.10.1"
  nmcli con up vlan10
  eapol_test -c ../configs/client/peap.conf -a 192.168.20.10 -p 1812 -s "${RADIUS_SECRET:?set RADIUS_SECRET}" | tail -n 4
  ;;
guest)
  ip link set enp0s3 down   # no NAT bypass
  nmcli con add type vlan con-name vlan30 ifname enp0s8.30 dev enp0s8 id 30 ipv4.method auto
  nmcli con up vlan30
  echo "nameserver 8.8.8.8" > /etc/resolv.conf
  ip route
  ;;
*) echo "usage: $0 staff|guest"; exit 1 ;;
esac
