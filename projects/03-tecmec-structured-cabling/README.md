[← Back to portfolio](../../README.md) · **English** | [Español](README.es.md)

# 03 · Corporate network and structured cabling: TECMEC Ingenieros

**Course final project · Wireless Networks and IP Telephony · Universidad César Vallejo**

| | |
|---|---|
| **Role** | Network and cabling design |
| **Period** | 2026 (8 weeks) |
| **Context** | Academic project: proposal for the company’s new site |

## Objective

Design a secure, scalable network for the new site, segmented by area, with Wi-Fi and room for the projected 3-year growth.

## Scope

- Hierarchical topology simulated in Cisco Packet Tracer: edge router, firewall, multilayer core switch and access switches.
- AutoCAD cabling plan and Cat6 cabling following TIA/EIA-568.
- 35 network points, including expansion, and 875 m of UTP cable with a 25% margin.
- DHCP/DNS, web and FTP servers; NAT/PAT for Internet access.
- Security design: ACLs, WPA2 and perimeter firewall.
- Budget and preventive maintenance plan.

## Topology

![Cisco Packet Tracer topology](docs/topologia.png)

## Segmentation

| VLAN | Area | Network |
|---|---|---|
| 10 | Costs and Budgets | 192.168.10.0/24 |
| 20 | Accounting | 192.168.20.0/24 |
| 30 | Meeting Room | 192.168.30.0/24 |
| 40 | Paperwork and Design | 192.168.40.0/24 |
| 50 | IT | 192.168.50.0/24 |
| 60 | Project Management | 192.168.60.0/24 |
| 70 | General Management | 192.168.70.0/24 |
| 80 | Printers | 192.168.80.0/24 |
| 90 | Servers | 192.168.90.0/24 |
| 99 | Reception | 192.168.99.0/24 |

## Estimated budget

| Item | S/ |
|---|---|
| Network devices | 43,636 |
| Cabling materials | 13,694 |
| Labor | 4,660 |
| **Implementation** | **61,990** |
| Annual maintenance | 36,520 |

> Design proposal and simulation. Not presented as an installed network.
