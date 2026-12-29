[← Back to portfolio](../../README.md) · **English** | [Español](README.es.md)

# 02 · Converged network, security and IP telephony: Hospital HH case study

**Formative research · Universidad César Vallejo**

| | |
|---|---|
| **Role** | Network design and configuration |
| **Period** | 2026 |
| **Context** | Academic project in a simulated lab |

## Network and segmentation

- VLANs for emergency, consulting rooms, pharmacy, administration, voice, printers, cameras and servers.
- Inter-VLAN routing with SVIs on a layer 3 switch, plus trunk links.
- Wireless access with WPA2-Enterprise.

## Converged services

- DHCP, FTP, web and Syslog servers.
- Elastix IP-PBX on virtual machines (SIP and RTP).
- IP cameras integrated into the network.

## Security and monitoring

- Port Security with sticky MAC and SSH administration.
- Cisco firewall with ACLs, NAT and DMZ.
- Syslog logging, NTP time sync and NetFlow.

## Design

![Cisco Packet Tracer topology](docs/topologia.png)

![Network floor plan](docs/plano.png)

> Simulated environment (Cisco Packet Tracer and virtual machines). Not a network deployed in a real hospital.
