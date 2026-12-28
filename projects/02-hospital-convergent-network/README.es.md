[← Volver al portafolio](../../README.es.md) · [English](README.md) | **Español**

# 02 · Infraestructura de Red Convergente para Entorno Hospitalario

**Investigación aplicada · Universidad César Vallejo (UCV)**

> Diseño de una red convergente —voz, datos y video— para un entorno hospitalario, con segmentación WLAN, seguridad perimetral y monitoreo de tráfico.

| | |
|---|---|
| **Rol** | [Tu Rol — ej. Coautor / Investigador] |
| **Periodo** | [Mes Año – Mes Año] |
| **Institución** | Universidad César Vallejo (UCV) |
| **Contexto** | [Proyecto de investigación / Proyecto de curso] |

---

## 1. Contexto y objetivo

Un hospital concentra servicios críticos —datos clínicos, comunicaciones por voz y videovigilancia— sobre una infraestructura compartida. El diseño debe garantizar disponibilidad, aislar la información sensible y hacer medible el desempeño.

**Objetivo:** diseñar una arquitectura de red convergente para un entorno hospitalario, cubriendo segmentación, seguridad y monitoreo.

---

## 2. Qué se diseñó

- **WLAN segmentada** — controladora inalámbrica (WLC) y VLANs por área funcional.
- **Telefonía IP** — central telefónica Elastix sobre la infraestructura convergente.
- **Videovigilancia IP** — cámaras IP integradas sobre la misma red.
- **Seguridad perimetral** — firewalls, Port Security y administración de dispositivos solo por SSH.
- **Monitoreo** — políticas de QoS y análisis de tráfico con Wireshark.

---

## 3. Capas del diseño

![Capas del diseño de red](docs/network-layers.svg)

1. **Servicios:** qué corre sobre la red — VoIP, videovigilancia, estaciones clínicas/administrativas y clientes inalámbricos.
2. **Segmentación:** cómo se aísla el tráfico — VLANs por área funcional, WLAN gestionada desde la WLC.
3. **Seguridad perimetral:** cómo se protege la red — firewall, Port Security, administración por SSH y hardening de dispositivos.
4. **Monitoreo y QoS:** cómo se asegura el desempeño — políticas de QoS que priorizan la voz y análisis de tráfico con Wireshark.

---

## 4. Decisiones de diseño y sustento

| Decisión | Por qué |
|---|---|
| VLANs por área funcional | Aíslan voz, video y tráfico clínico; contienen fallas y limitan el movimiento lateral. |
| WLC para la red inalámbrica | Gestión centralizada: políticas de seguridad y QoS consistentes en todos los puntos de acceso. |
| Port Security + SSH | Controla qué dispositivos se conectan a qué puertos y cifra toda la administración. |
| QoS con prioridad de voz | Protege la calidad de las llamadas en enlaces compartidos — el servicio más sensible a la latencia. |
| Análisis de tráfico con Wireshark | Valida el diseño con evidencia, no con supuestos. |

---

## 5. De las redes a los datos

Este proyecto me formó en hábitos que aplico al trabajo con datos:

- **Trazabilidad y monitoreo** → observabilidad y controles de calidad en pipelines ETL.
- **Control de acceso** → gobierno de datos: quién puede ver y usar cada dataset.
- **Documentación rigurosa** → diccionarios de datos y documentación de pipelines.
- **Traducir hallazgos técnicos** en decisiones para audiencias no técnicas.

---

## 6. Entregables

- Informe de investigación (PDF) — [agrega tu informe en `docs/` y actualiza este enlace]
- Diagrama de diseño en [`docs/`](docs/)

> **Nota de alcance:** diseño académico conceptual. No se incluye información real de pacientes.
