[← Back to portfolio](../../README.md) · **English** | [Español](README.es.md)

# 02 · Convergent Network Infrastructure for a Hospital Environment

**Applied research · Universidad César Vallejo (UCV)**

> Design of a convergent network — voice, data and video — for a hospital environment, with WLAN segmentation, perimeter security and traffic monitoring.

| | |
|---|---|
| **Role** | [Your Role — e.g. Co-author / Researcher] |
| **Period** | [Month Year – Month Year] |
| **Institution** | Universidad César Vallejo (UCV) |
| **Context** | [Undergraduate research project / Course project] |

---

## 1. Context & objective

A hospital concentrates critical services — clinical data, voice communications and video surveillance — on a shared infrastructure. The design must guarantee availability, isolate sensitive information and make performance measurable.

**Objective:** design a convergent network architecture for a hospital environment, covering segmentation, security and monitoring.

---

## 2. What was designed

- **Segmented WLAN** — a wireless LAN controller (WLC) and VLANs per functional area.
- **VoIP telephony** — an Elastix PBX on the converged infrastructure.
- **IP video surveillance** — IP cameras integrated over the same network.
- **Perimeter security** — firewalls, Port Security and SSH-only device management.
- **Monitoring** — QoS policies and traffic analysis with Wireshark.

---

## 3. Design layers

![Network design layers](docs/network-layers.svg)

1. **Services:** what runs on the network — VoIP, CCTV, clinical/admin workstations and wireless clients.
2. **Segmentation:** how traffic is isolated — VLANs per functional area, WLAN managed through the WLC.
3. **Perimeter security:** how the network is protected — firewall, Port Security, SSH management, device hardening.
4. **Monitoring & QoS:** how performance is assured — QoS policies that prioritise voice, traffic analysis with Wireshark.

---

## 4. Design decisions & rationale

| Decision | Why |
|---|---|
| VLANs per functional area | Isolate voice, video and clinical traffic; contain failures and limit lateral movement. |
| WLC for the wireless LAN | Centralised management: consistent security and QoS policies across access points. |
| Port Security + SSH | Control which devices can connect to which ports and encrypt all administration. |
| QoS with voice priority | Protect call quality on shared links — the most latency-sensitive service. |
| Wireshark traffic analysis | Validate the design with evidence, not assumptions. |

---

## 5. From networks to data

This project built habits I bring to data work:

- **Traceability and monitoring** → observability and data quality checks in ETL pipelines.
- **Access control** → data governance: who can see and use each dataset.
- **Rigorous documentation** → data dictionaries and pipeline documentation.
- **Translating technical findings** into decisions for non-technical audiences.

---

## 6. Deliverables

- Research report (PDF) — [add your report to `docs/` and update this link]
- Design diagram in [`docs/`](docs/)

> **Scope note:** conceptual academic design. No real patient data is included.
