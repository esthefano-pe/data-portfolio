[← Volver al portafolio](../../README.es.md) · [English](README.md) | **Español**

# 01 · Sistema de Gestión y Data Warehouse para Restaurante — Chifa Marand

**Legacy_Restaurante** · Microsoft SQL Server · T-SQL · ETL · Data Warehousing · Power BI

> De registros operativos a una única fuente de verdad: un **Data Warehouse de 34 tablas** en SQL Server y **un dashboard de 5 páginas en Power BI** que sustentan las decisiones gerenciales de un restaurante real.

| | |
|---|---|
| **Rol** | Desarrollador BI y ETL |
| **Periodo** | Agosto 2026 – December 2026 |
| **Contexto** | Proyecto académico / Proyecto para un cliente |
| **Stack** | Microsoft SQL Server · T-SQL · ETL (DDL/DML) · Data Warehousing · Power BI · Visual Studio · Git |

---

## 1. Contexto y objetivo

Chifa Marand es un *chifa* (restaurante de comida chino-peruana). Su operación diaria —pedidos, inventario, empleados y pagos— se registra en un sistema legacy (Legacy_Restaurante). Los datos existen, pero no están organizados para responder las preguntas que definen el margen de un restaurante.

**Objetivo:** construir la capa de datos que convierte esos registros en respuestas.

- **Centralizar** pedidos, inventario y personal en un **Data Warehouse en SQL Server (34 tablas)**.
- **Garantizar la calidad de los datos** mediante scripts ETL (DDL/DML): integridad, deduplicación, estandarización de catálogos y tratamiento de nulos.
- **Entregar un dashboard interactivo de 5 páginas en Power BI** e interpretar los datos para sustentar decisiones gerenciales.

---

**Antecedente:** el proyecto incluyó el análisis y diseño del sistema de gestión y un MVP web (HTML, CSS y JavaScript) con roles de mozo, cocina, caja y administrador.

## 2. Arquitectura de la solución

![Arquitectura de datos — de Legacy_Restaurante a Power BI](docs/architecture.svg)

1. **Origen:** el sistema operativo legacy (pedidos, inventario, empleados, pagos).
2. **Capa ETL:** scripts T-SQL — el DDL define el esquema; el DML extrae, transforma y carga aplicando reglas de calidad durante la carga.
3. **Data Warehouse:** SQL Server, 34 tablas, una única fuente de verdad.
4. **BI y analítica:** un dashboard interactivo de 5 páginas en Power BI para la gerencia.

---

## 3. Diseño del Data Warehouse

- Base `Legacy_Restaurante` con **34 tablas**: operativas, de control y del modelo analítico.
- Modelo dimensional con **4 tablas de hechos** (ventas, pagos, inventario, personal) y dimensiones compartidas.
- Vistas en el esquema `bi` para ventas, pagos, inventario y personal.

**Modelo de datos** (relaciones de las tablas de hechos):

```mermaid
erDiagram
    Dim_Cliente ||--o{ Fact_Ventas : "id_cliente_dim"
    Dim_Comprobante ||--o{ Fact_Pagos : "id_comprobante_dim"
    Dim_Comprobante ||--o{ Fact_Ventas : "id_comprobante_dim"
    Dim_Empleado ||--o{ Fact_Empleados : "id_empleado_dim"
    Dim_Empleado ||--o{ Fact_Ventas : "id_empleado_dim"
    Dim_Hora ||--o{ Fact_Pagos : "id_hora"
    Dim_Hora ||--o{ Fact_Ventas : "id_hora"
    Dim_Ingrediente ||--o{ Fact_Inventario : "id_ingrediente_dim"
    Dim_Mesa ||--o{ Fact_Ventas : "id_mesa_dim"
    Dim_MetodoPago ||--o{ Fact_Pagos : "id_metodo_pago_dim"
    Dim_MetodoPago ||--o{ Fact_Ventas : "id_metodo_pago_dim"
    Dim_Producto ||--o{ Fact_Ventas : "id_producto_dim"
    Dim_Rol ||--o{ Fact_Empleados : "id_rol_dim"
    Dim_Tiempo ||--o{ Fact_Empleados : "id_tiempo"
    Dim_Tiempo ||--o{ Fact_Inventario : "id_tiempo"
    Dim_Tiempo ||--o{ Fact_Pagos : "id_tiempo"
    Dim_Tiempo ||--o{ Fact_Ventas : "id_tiempo"
    Dim_Turno ||--o{ Fact_Empleados : "id_turno_dim"
    Dim_Ubicacion ||--o{ Fact_Inventario : "id_ubicacion_dim"
```

---

## 4. ETL y calidad de datos

El ETL está escrito como procedimientos almacenados en T-SQL, incluidos junto al esquema en [`sql/01_schema_ddl.sql`](sql/01_schema_ddl.sql).

- `usp_ETL_Dimensiones` carga las dimensiones y los procedimientos `usp_ETL_Cargar*` cargan ventas, pagos, inventario y personal.
- Miembros especiales (`-1`) para no perder registros con datos faltantes.
- Limpieza de espacios en textos y tratamiento de nulos.
- Manejo de errores con transacciones y registro de cargas en `ETL_Log`.

---

### Controles de calidad

- Fuente de 16 tablas operativas; modelo de 3 Data Marts con 4 tablas de hechos y 12 dimensiones.
- 10 consultas de control: ventas conciliadas entre origen y Data Mart (S/ 1 357, diferencia 0).
- Importes de cabecera cargados una sola vez para no inflar totales.
- Detección de comprobantes y cobros duplicados (S/ 231) y de pedidos entregados sin cobro (S/ 271,50).
- DNI y salario de empleados excluidos del modelo analítico.

**Limitaciones:** solo 20 pedidos, por lo que los resultados son descriptivos; no hay registro de asistencia, mermas ni movimientos de inventario.

---

## 5. Dashboard (Power BI)

Un dashboard interactivo de 5 páginas:

**1. Resumen Gerencial**

![Resumen Gerencial](docs/screenshots/01-resumen-gerencial.png)

**2. Análisis de Ventas**

![Análisis de Ventas](docs/screenshots/02-analisis-ventas.png)

**3. Inventario y Stock**

![Inventario y Stock](docs/screenshots/03-inventario-stock.png)

**4. Personal y Turnos**

![Personal y Turnos](docs/screenshots/04-personal-turnos.png)

**5. Clientes y Comprobantes**

![Clientes y Comprobantes](docs/screenshots/05-clientes-comprobantes.png)

---

## 6. Resultados

- Ventas, pagos, inventario y personal integrados en un modelo dimensional en SQL Server.
- Un dashboard de 5 páginas para consultar ventas, productos más vendidos, medios de pago, stock, personal y comprobantes ([ver PDF](powerbi/Dashboard_ChifaMarand.pdf)).

---

## 7. Mapa del repositorio

```text
01-restaurant-dw-chifa-marand/
├── README.md / README.es.md   # este caso de estudio
├── docs/
│   ├── architecture.svg       # arquitectura de la solución (origen → ETL → DW → BI)
│   └── screenshots/           # modelo de datos + 5 capturas del dashboard
├── sql/                       # scripts ETL DDL / DML (se ejecutan en orden)
└── powerbi/                   # dashboards: export PDF / .pbix (datos de ejemplo)
```

---

## 8. Cómo explorar este proyecto

1. Lee la **arquitectura** (sección 2) y el **modelo de datos** (sección 3).
2. Revisa los **scripts ETL** en [`sql/`](sql/) — se ejecutan en orden en SQL Server (SSMS o Visual Studio).
3. Abre las **capturas de los dashboards** (sección 5) — o el PDF / .pbix en [`powerbi/`](powerbi/).
4. Revisa los **resultados** (sección 6).

> **Nota sobre datos:** no se publican datos personales de clientes ni empleados.
