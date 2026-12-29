[← Volver al portafolio](../../README.es.md) · [English](README.md) | **Español**

# 03 · Red corporativa y cableado estructurado: TECMEC Ingenieros

**Proyecto final de curso · Redes inalámbricas y Telefonía IP · Universidad César Vallejo**

| | |
|---|---|
| **Rol** | Diseño de red y cableado |
| **Periodo** | 2026 (8 semanas) |
| **Contexto** | Proyecto académico: propuesta para la nueva sede de la empresa |

## Objetivo

Diseñar una red segura y escalable para la nueva sede, con segmentación por áreas y Wi-Fi, considerando el crecimiento proyectado a 3 años.

## Qué incluye

- Topología jerárquica simulada en Cisco Packet Tracer: router de borde, firewall, switch core multicapa y switches de acceso.
- Plano de cableado en AutoCAD y cableado Cat6 según TIA/EIA-568.
- 35 puntos de red, incluidos los de expansión, y 875 m de cable UTP con 25 % de margen.
- Servidores DHCP/DNS, web y FTP; NAT/PAT para la salida a Internet.
- Diseño de seguridad: ACLs, WPA2 y firewall perimetral.
- Presupuesto y plan de mantenimiento preventivo.

## Topología

![Topología en Cisco Packet Tracer](docs/topologia.png)

## Segmentación

| VLAN | Área | Red |
|---|---|---|
| 10 | Costos y Presupuestos | 192.168.10.0/24 |
| 20 | Contabilidad | 192.168.20.0/24 |
| 30 | Sala de Reuniones | 192.168.30.0/24 |
| 40 | Trámite y Diseño | 192.168.40.0/24 |
| 50 | Sistemas | 192.168.50.0/24 |
| 60 | Dirección de Proyectos | 192.168.60.0/24 |
| 70 | Gerencia General | 192.168.70.0/24 |
| 80 | Impresoras | 192.168.80.0/24 |
| 90 | Servidores | 192.168.90.0/24 |
| 99 | Recepción | 192.168.99.0/24 |

## Presupuesto estimado

| Concepto | S/ |
|---|---|
| Dispositivos de red | 43 636 |
| Materiales de cableado | 13 694 |
| Mano de obra | 4 660 |
| **Implementación** | **61 990** |
| Mantenimiento anual | 36 520 |

> Propuesta de diseño y simulación. No se presenta como una red instalada.
