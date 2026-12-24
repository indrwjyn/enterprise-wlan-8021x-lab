# RouterOS 7.23.7 CHR + wireless package. ether2 = trunk, ether3 = NAT
/system identity set name=Router-Synergy
/ip dhcp-client add interface=ether3 disabled=no
/ip firewall nat add chain=srcnat out-interface=ether3 action=masquerade
/interface vlan
add name=vlan10-corp vlan-id=10 interface=ether2
add name=vlan20-server vlan-id=20 interface=ether2
add name=vlan30-guest vlan-id=30 interface=ether2
/ip address
add address=192.168.10.1/24 interface=vlan10-corp
add address=192.168.20.1/24 interface=vlan20-server
add address=192.168.30.1/24 interface=vlan30-guest
/ip pool
add name=pool10 ranges=192.168.10.100-192.168.10.200
add name=pool20 ranges=192.168.20.100-192.168.20.200
/ip dhcp-server
add name=dhcp10 interface=vlan10-corp address-pool=pool10 disabled=no
add name=dhcp20 interface=vlan20-server address-pool=pool20 disabled=no
/ip dhcp-server network
add address=192.168.10.0/24 gateway=192.168.10.1 dns-server=192.168.10.1
add address=192.168.20.0/24 gateway=192.168.20.1 dns-server=192.168.20.1
/ip firewall filter
add chain=forward src-address=192.168.30.0/24 dst-address=192.168.10.0/24 action=drop
add chain=forward src-address=192.168.30.0/24 dst-address=192.168.20.0/24 action=drop
/radius add service=wireless address=192.168.20.10 secret=<RADIUS_SECRET> authentication-port=1812 accounting-port=1813 src-address=192.168.20.1 timeout=3s

# CAPsMAN (controller only, no CAP in this lab)
/caps-man channel
add name=ch-2g band=2ghz-g/n frequency=2412,2437,2462 control-channel-width=20mhz
add name=ch-5g band=5ghz-a/n/ac frequency=5180,5200 control-channel-width=20mhz
/caps-man security
add name=sec-8021x authentication-types=wpa2-eap encryption=aes-ccm eap-methods=passthrough tls-mode=dont-verify-certificate
/caps-man datapath
add name=dp-corp vlan-mode=use-tag vlan-id=10 local-forwarding=yes
add name=dp-guest vlan-mode=use-tag vlan-id=30 local-forwarding=yes
/caps-man configuration
add name=cfg-corp-2g ssid="Synergy-Corp" mode=ap country=indonesia channel=ch-2g security=sec-8021x datapath=dp-corp
add name=cfg-corp-5g ssid="Synergy-Corp" mode=ap country=indonesia channel=ch-5g security=sec-8021x datapath=dp-corp
add name=cfg-guest ssid="Synergy-Guest" mode=ap country=indonesia datapath=dp-guest
/caps-man provisioning
add hw-supported-modes=gn action=create-dynamic-enabled master-configuration=cfg-corp-2g slave-configurations=cfg-guest
add hw-supported-modes=an,ac action=create-dynamic-enabled master-configuration=cfg-corp-5g slave-configurations=cfg-guest
/caps-man manager set enabled=yes

# Hotspot: run "/ip hotspot setup" interactively first
#   interface=vlan30-guest address=192.168.30.1/24 masquerade=no
#   pool=192.168.30.100-192.168.30.200 dns-name=hotspot.synergy.internal user=tamu
/ip hotspot user profile add name=prof-guest rate-limit=1M/2M shared-users=1
/ip hotspot user set [find name=tamu] profile=prof-guest
/ip hotspot walled-garden add dst-host=www.synergy.co.id action=allow
