# Enterprise Network Lab: VLAN, CAPsMAN, 802.1X/RADIUS and Captive Portal

[Bahasa Indonesia](README.md)

A virtual lab built for a Computer Network Administration course. This is not a production configuration.

## Simulated problem
A shared office Wi-Fi password is hard to revoke when someone leaves. This lab gives each staff member an account, separates staff, server and guest networks, and limits guest bandwidth.

## Topology
![topology](screenshots/topology.png)

| VM | Role | IP |
|---|---|---|
| MikroTik CHR 7.23.7 | Router, hotspot, CAPsMAN | 192.168.10.1, 20.1, 30.1 |
| Debian 12 | FreeRADIUS 3.0 | 192.168.20.10 |
| Debian 12 XFCE | Test client | DHCP |

## Results
| Test | Result |
|---|---|
| Routing from VLAN 10 to server | Passed, 0% loss |
| radtest, PEAP-MSCHAPv2 (eapol_test) | Access-Accept / SUCCESS, VLAN 10 |
| Captive portal | Login page shown |
| 2 Mbps download limit | 1.73 Mbps |
| 1 Mbps upload limit | 0.89 Mbps |
| CAPsMAN | Controller configuration only, no CAP |
| Walled garden, guest isolation, intern account, roaming | Not tested |

VirtualBox has no Wi-Fi radio, so a real WPA2-Enterprise association was not tested.

## How to use
1. Copy the files in `configs/debian-server`, then run `scripts/01-radius-server.sh`.
2. Paste `scripts/02-router.rsc` into the MikroTik terminal section by section.
3. Test with `scripts/03-client-tests.sh staff` or `guest`.

Replace every `<...>` with your own values.

## Real obstacles
| Problem | Fix |
|---|---|
| Wireless package did not install | Upload only the needed .npk to the Files root |
| VLAN 10 ping failed | Disable the old untagged IP |
| Portal did not appear | Disable the client NAT adapter |
| Free CHR license caps at 1 Mbps | Use the P1 trial |

## Repository layout
`configs/` `scripts/` `screenshots/` `docs/`

## Security notes
Passwords visible in screenshots are lab dummies and must not be reused. The test client does not verify the server certificate, so this is not suitable for production. Account data is masked.

## References
- IEEE 802.1X-2020, IEEE 802.1Q-2022
- [RFC 2865](https://www.rfc-editor.org/rfc/rfc2865), [RFC 3579](https://www.rfc-editor.org/rfc/rfc3579), [RFC 3580](https://www.rfc-editor.org/rfc/rfc3580), [RFC 8952](https://www.rfc-editor.org/rfc/rfc8952)
- [MikroTik Documentation](https://help.mikrotik.com/docs/), [FreeRADIUS Documentation](https://www.freeradius.org/documentation/)

## Evidence
[docs/evidence.md](docs/evidence.md)
