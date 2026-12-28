[← Back to portfolio](../../README.md) · **English** | [Español](README.es.md)

# 01 · Restaurant Management System & Data Warehouse — Chifa Marand

**Legacy_Restaurante** · Microsoft SQL Server · T-SQL · ETL · Data Warehousing · Power BI

> From operational records to a single source of truth: a **34-table data warehouse** in SQL Server and **a 5-page Power BI dashboard** that support management decisions in a real restaurant.

| | |
|---|---|
| **Role** | BI & ETL Developer |
| **Period** | August 2025 – December 2026 |
| **Context** | Academic project / Client project |
| **Stack** | Microsoft SQL Server · T-SQL · ETL (DDL/DML) · Data Warehousing · Power BI · Visual Studio · Git |

---

## 1. Context & objective

Chifa Marand is a *chifa* (Chinese-Peruvian restaurant). Its daily operation — orders, inventory, employees and payments — is recorded in a legacy system (Legacy_Restaurante). The data exists, but it is not organized to answer the questions that drive a restaurant's margin.

**Objective:** build the data layer that turns those records into answers.

- **Centralize** orders, inventory and staff data in a SQL Server **data warehouse (34-tables)**.
- **Guarantee data quality** through ETL scripts (DDL/DML): integrity, deduplication, catalog standardization and handling of null values.
- **Deliver a 5-page interactive Power BI dashboard** and interpret the data to support management decisions.

---

**Background:** the project included the analysis and design of the management system and a web MVP (HTML, CSS, JavaScript) with waiter, kitchen, cashier and administrator roles.

## 2. Solution architecture

![Data architecture — from Legacy_Restaurante to Power BI](docs/architecture.svg)

1. **Source:** the legacy operational system (orders, inventory, employees, payments).
2. **ETL layer:** T-SQL scripts — DDL defines the schema; DML extracts, transforms and loads, applying quality rules during the load.
3. **Data warehouse:** SQL Server, 34-tables, one single source of truth.
4. **BI & analytics:** a 5-page interactive Power BI dashboard for management.

---

## 3. Data warehouse design

- `Legacy_Restaurante` database with **34 tables**: operational, control and analytical model.
- Dimensional model with **4 fact tables** (sales, payments, inventory, staff) and shared dimensions.
- Views in the `bi` schema for sales, payments, inventory and staff.

**Data model** (fact table relationships):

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

## 4. ETL & data quality

The ETL is written as T-SQL stored procedures, included with the schema in [`sql/01_schema_ddl.sql`](sql/01_schema_ddl.sql).

- `usp_ETL_Dimensiones` loads the dimensions and the `usp_ETL_Cargar*` procedures load sales, payments, inventory and staff.
- Special members (`-1`) so rows with missing data are not lost.
- Text trimming and null handling.
- Error handling with transactions and load logging in `ETL_Log`.

---

### Quality controls

- Source with 16 operational tables; 3 data marts with 4 fact tables and 12 dimensions.
- 10 control queries: sales reconciled between source and data mart (S/ 1,357, zero difference).
- Header amounts loaded only once to avoid inflated totals.
- Duplicate receipts and payments detected (S/ 231), plus delivered but unpaid orders (S/ 271.50).
- Employee ID numbers and salaries excluded from the analytical model.

**Limitations:** only 20 orders, so results are descriptive; there are no attendance, waste or stock movement records.

---

## 5. Dashboard (Power BI)

One interactive dashboard with 5 pages (page names in Spanish):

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

## 6. Results

- Sales, payments, inventory and staff integrated in a dimensional model in SQL Server.
- A 5-page dashboard covering sales, best sellers, payment methods, stock, staff and receipts ([see PDF](powerbi/Dashboard_ChifaMarand.pdf)).

---

## 7. Repository map

```text
01-restaurant-dw-chifa-marand/
├── README.md / README.es.md   # this case study
├── docs/
│   ├── architecture.svg       # solution architecture (source → ETL → DW → BI)
│   └── screenshots/           # data model + 5 dashboard screenshots
├── sql/                       # DDL / DML ETL scripts (run in order)
└── powerbi/                   # dashboards: PDF export / .pbix (sample data)
```

---

## 8. How to explore this project

1. Read the **architecture** (section 2) and the **data model** (section 3).
2. Review the **ETL scripts** in [`sql/`](sql/) — they run in order in SQL Server (SSMS or Visual Studio).
3. Open the **dashboard screenshots** (section 5) — or the PDF / .pbix in [`powerbi/`](powerbi/).
4. Check the **results** (section 6).

> **Data note:** no customer or employee personal data is published.
