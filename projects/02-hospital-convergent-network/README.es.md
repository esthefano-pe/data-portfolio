[← Volver al portafolio](../../README.es.md) · [English](README.md) | **Español**

# 02 · Red convergente, seguridad y telefonía IP: caso Hospital HH

**Investigación formativa · Universidad César Vallejo**

| | |
|---|---|
| **Rol** | Diseño y configuración de red |
| **Periodo** | 2026 |
| **Contexto** | Proyecto académico en laboratorio simulado |

## Red y segmentación

- VLANs para urgencias, consultorios, farmacia, administración, voz, impresoras, cámaras y servidores.
- Enrutamiento inter-VLAN con SVIs en un switch de capa 3 y enlaces troncales.
- Acceso inalámbrico con WPA2-Enterprise.

## Servicios convergentes

- Servidores DHCP, FTP, web y Syslog.
- Central telefónica Elastix en máquinas virtuales (SIP y RTP).
- Cámaras IP integradas a la red.

## Seguridad y monitoreo

- Port Security con MAC sticky y administración por SSH.
- Firewall Cisco con ACLs, NAT y DMZ.
- Registros con Syslog, hora con NTP y flujos con NetFlow.

## Diseño

![Topología en Cisco Packet Tracer](docs/topologia.png)

![Plano de la red](docs/plano.png)

> Entorno simulado (Cisco Packet Tracer y máquinas virtuales). No es una red desplegada en un hospital real.
