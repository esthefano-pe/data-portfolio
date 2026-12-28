[← Volver al portafolio](../../README.es.md) · [English](README.md) | **Español**

# 01 · Sistema de Gestión y Data Warehouse para Restaurante — Chifa Marand

**Legacy_Restaurante** · Microsoft SQL Server · T-SQL · ETL · Data Warehousing · Power BI

> De registros operativos a una única fuente de verdad: un **Data Warehouse de 13+ tablas** en SQL Server y **4 dashboards interactivos en Power BI** que sustentan las decisiones gerenciales de un restaurante real.

| | |
|---|---|
| **Rol** | [Tu Rol — ej. Analista BI / BI Developer / Desarrollador ETL] |
| **Periodo** | [Mes Año – Mes Año] |
| **Contexto** | [Proyecto académico / Proyecto personal / Proyecto para cliente] |
| **Stack** | Microsoft SQL Server · T-SQL · ETL (DDL/DML) · Data Warehousing · Power BI · Visual Studio · Git |

---

## 1. Contexto y objetivo

Chifa Marand es un *chifa* (restaurante de comida chino-peruana). Su operación diaria —pedidos, inventario, empleados y pagos— se registra en un sistema legacy (Legacy_Restaurante). Los datos existen, pero no están organizados para responder las preguntas que definen el margen de un restaurante.

**Objetivo:** construir la capa de datos que convierte esos registros en respuestas.

- **Centralizar** pedidos, inventario y personal en un **Data Warehouse en SQL Server (13+ tablas)**.
- **Garantizar la calidad de los datos** mediante scripts ETL (DDL/DML): integridad, deduplicación, estandarización de catálogos y tratamiento de nulos.
- **Entregar 4 dashboards interactivos en Power BI** e interpretar los datos para sustentar decisiones gerenciales.

---

## 2. Arquitectura de la solución

![Arquitectura de datos — de Legacy_Restaurante a Power BI](docs/architecture.svg)

1. **Origen:** el sistema operativo legacy (pedidos, inventario, empleados, pagos).
2. **Capa ETL:** scripts T-SQL — el DDL define el esquema; el DML extrae, transforma y carga aplicando reglas de calidad durante la carga.
3. **Data Warehouse:** SQL Server, 13+ tablas, una única fuente de verdad.
4. **BI y analítica:** 4 dashboards interactivos en Power BI para la gerencia.

---

## 3. Diseño del Data Warehouse

- **13+ tablas** organizadas por dominio de negocio: **Pedidos** (ventas), **Inventario** (stock y movimientos de insumos), **Empleados** (personal), más tablas de catálogo y apoyo.
- Modelado con **enfoque dimensional**: tablas de hechos para los eventos transaccionales y dimensiones (platos, medios de pago, empleados, fechas) para segmentarlos. [Ajusta esta línea si tu modelo es distinto]
- Una sola definición por KPI: cada métrica del dashboard se rastrea hasta el warehouse.

**Modelo de datos:**

![Modelo del Data Warehouse](docs/screenshots/00-dw-model.svg)

---

## 4. ETL y calidad de datos

Los scripts se publicarán en [`sql/`](sql/), para ejecutarse en este orden:

| Orden | Script | Propósito |
|---|---|---|
| 1 | `01_schema_ddl.sql` | DDL: crea tablas, claves y restricciones. |
| 2 | `02_etl_load_dml.sql` | DML: extrae, transforma y carga los datos. |
| 3 | `03_kpi_queries.sql` | Consultas de validación y KPIs para verificar resultados antes de publicar en Power BI. |

**Reglas de calidad aplicadas durante la carga**

- Integridad referencial entre tablas de hechos y dimensiones.
- Deduplicación y consolidación de catálogos — p. ej. medios de pago estandarizados como **Efectivo / Yape / POS**.
- Estandarización de campos de texto y tratamiento de valores nulos o desconocidos.
- Controles de consistencia antes de que los dashboards consuman los datos.

---

## 5. Dashboards (Power BI)

Cuatro vistas interactivas, cada una construida para responder una pregunta de la gerencia:

| # | Dashboard | Pregunta de negocio | Qué muestra |
|---|---|---|---|
| 1 | **Platos estrella** | ¿Qué platos impulsan el negocio? | Ranking de ventas, platos top y bottom, contribución a los ingresos |
| 2 | **Control de insumos críticos** | ¿Qué insumos requieren atención ahora? | Niveles de stock, insumos críticos, alertas de reposición |
| 3 | **Medios de pago** | ¿Cómo pagan los clientes? | Mix y comportamiento de Efectivo / Yape / POS |
| 4 | **[Cuarta vista]** | [Pregunta que responde] | [KPIs / visuales] |

**Dashboard 1 — Platos estrella**

![Dashboard 1 — Platos estrella](docs/screenshots/01-star-dishes.svg)

**Dashboard 2 — Control de insumos críticos**

![Dashboard 2 — Control de insumos críticos](docs/screenshots/02-critical-supplies.svg)

**Dashboard 3 — Medios de pago (Efectivo · Yape · POS)**

![Dashboard 3 — Medios de pago](docs/screenshots/03-payment-methods.svg)

**Dashboard 4 — [Cuarta vista]**

![Dashboard 4 — Cuarta vista](docs/screenshots/04-fourth-view.svg)

---

## 6. Resultados e impacto

- **Fuente única de verdad:** pedidos, inventario y personal centralizados en un solo Data Warehouse en SQL Server (13+ tablas).
- **Calidad de datos por diseño:** cada dashboard se alimenta de scripts ETL validados y estandarizados.
- **Decisiones sustentadas:** la gerencia puede ver qué platos se venden más, qué insumos críticos requieren reposición y cuánto pesan los pagos digitales (Yape, POS) frente al efectivo.
- **Documentado:** arquitectura y flujo ETL descritos en este repositorio.

---

## 7. Mapa del repositorio

```text
01-restaurant-dw-chifa-marand/
├── README.md / README.es.md   # este caso de estudio
├── docs/
│   ├── architecture.svg       # arquitectura de la solución (origen → ETL → DW → BI)
│   └── screenshots/           # modelo de datos + 4 capturas de dashboards
├── sql/                       # scripts ETL DDL / DML (se ejecutan en orden)
└── powerbi/                   # dashboards: export PDF / .pbix (datos de ejemplo)
```

---

## 8. Cómo explorar este proyecto

1. Lee la **arquitectura** (sección 2) y el **modelo de datos** (sección 3).
2. Revisa los **scripts ETL** en [`sql/`](sql/) — se ejecutan en orden en SQL Server (SSMS o Visual Studio).
3. Abre las **capturas de los dashboards** (sección 5) — o el PDF / .pbix en [`powerbi/`](powerbi/).
4. Revisa los **resultados** (sección 6).

> **Nota sobre datos:** todos los datos publicados están anonimizados o son sintéticos. No se incluye información real de clientes, empleados ni finanzas.
