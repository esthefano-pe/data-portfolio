[← Back to portfolio](../../README.md) · **English** | [Español](README.es.md)

# 01 · Restaurant Management System & Data Warehouse — Chifa Marand

**Legacy_Restaurante** · Microsoft SQL Server · T-SQL · ETL · Data Warehousing · Power BI

> From operational records to a single source of truth: a **13+ table data warehouse** in SQL Server and **4 interactive Power BI dashboards** that support management decisions in a real restaurant.

| | |
|---|---|
| **Role** | [Your Role — e.g. Data Analyst / BI Developer / ETL Developer] |
| **Period** | [Month Year – Month Year] |
| **Context** | [Academic project / Personal project / Client project] |
| **Stack** | Microsoft SQL Server · T-SQL · ETL (DDL/DML) · Data Warehousing · Power BI · Visual Studio · Git |

---

## 1. Context & objective

Chifa Marand is a *chifa* (Chinese-Peruvian restaurant). Its daily operation — orders, inventory, employees and payments — is recorded in a legacy system (Legacy_Restaurante). The data exists, but it is not organized to answer the questions that drive a restaurant's margin.

**Objective:** build the data layer that turns those records into answers.

- **Centralize** orders, inventory and staff data in a SQL Server **data warehouse (13+ tables)**.
- **Guarantee data quality** through ETL scripts (DDL/DML): integrity, deduplication, catalog standardization and handling of null values.
- **Deliver 4 interactive Power BI dashboards** and interpret the data to support management decisions.

---

## 2. Solution architecture

![Data architecture — from Legacy_Restaurante to Power BI](docs/architecture.svg)

1. **Source:** the legacy operational system (orders, inventory, employees, payments).
2. **ETL layer:** T-SQL scripts — DDL defines the schema; DML extracts, transforms and loads, applying quality rules during the load.
3. **Data warehouse:** SQL Server, 13+ tables, one single source of truth.
4. **BI & analytics:** 4 interactive Power BI dashboards for management.

---

## 3. Data warehouse design

- **13+ tables** organized by business domain: **Orders** (sales), **Inventory** (stock and supply movements), **Employees** (staff), plus supporting catalog tables.
- Modeled with a **dimensional approach**: fact tables for transactional events and dimensions (dishes, payment methods, employees, dates) to slice them. [Adjust this line if your model is different]
- One definition per KPI: every dashboard metric traces back to the warehouse.

**Data model:**

![Data warehouse model](docs/screenshots/00-dw-model.svg)

---

## 4. ETL & data quality

The scripts will be published in [`sql/`](sql/), to be run in this order:

| Order | Script | Purpose |
|---|---|---|
| 1 | `01_schema_ddl.sql` | DDL: creates tables, keys and constraints. |
| 2 | `02_etl_load_dml.sql` | DML: extracts, transforms and loads the data. |
| 3 | `03_kpi_queries.sql` | Validation and KPI queries to verify results before publishing to Power BI. |

**Quality rules applied during the load**

- Referential integrity between fact and dimension tables.
- Deduplication and consolidation of catalogs — e.g. payment methods standardized as **Efectivo / Yape / POS**.
- Standardization of text fields and handling of null or unknown values.
- Consistency checks before the dashboards consume the data.

---

## 5. Dashboards (Power BI)

Four interactive views, each built to answer one management question:

| # | Dashboard | Business question | What it shows |
|---|---|---|---|
| 1 | **Star dishes** | Which dishes drive the business? | Sales ranking, top and bottom dishes, revenue contribution |
| 2 | **Critical supplies control** | Which inputs need attention now? | Stock levels, critical supplies, replenishment alerts |
| 3 | **Payment methods** | How do customers pay? | Mix and behaviour of Efectivo / Yape / POS |
| 4 | **[Fourth view]** | [Question it answers] | [KPIs / visuals] |

**Dashboard 1 — Star dishes**

![Dashboard 1 — Star dishes](docs/screenshots/01-star-dishes.svg)

**Dashboard 2 — Critical supplies control**

![Dashboard 2 — Critical supplies control](docs/screenshots/02-critical-supplies.svg)

**Dashboard 3 — Payment methods (Efectivo · Yape · POS)**

![Dashboard 3 — Payment methods](docs/screenshots/03-payment-methods.svg)

**Dashboard 4 — [Fourth view]**

![Dashboard 4 — Fourth view](docs/screenshots/04-fourth-view.svg)

---

## 6. Results & impact

- **Single source of truth:** orders, inventory and staff data centralized in one SQL Server warehouse (13+ tables).
- **Data quality by design:** every dashboard is fed through validated, standardized ETL scripts.
- **Decisions supported:** management can see which dishes sell best, which critical supplies need replenishment and how digital payments (Yape, POS) compare with cash.
- **Documented:** architecture and ETL flow described in this repository.

---

## 7. Repository map

```text
01-restaurant-dw-chifa-marand/
├── README.md / README.es.md   # this case study
├── docs/
│   ├── architecture.svg       # solution architecture (source → ETL → DW → BI)
│   └── screenshots/           # data model + 4 dashboard screenshots
├── sql/                       # DDL / DML ETL scripts (run in order)
└── powerbi/                   # dashboards: PDF export / .pbix (sample data)
```

---

## 8. How to explore this project

1. Read the **architecture** (section 2) and the **data model** (section 3).
2. Review the **ETL scripts** in [`sql/`](sql/) — they run in order in SQL Server (SSMS or Visual Studio).
3. Open the **dashboard screenshots** (section 5) — or the PDF / .pbix in [`powerbi/`](powerbi/).
4. Check the **results** (section 6).

> **Data note:** all published data is anonymized or synthetic. No real customer, employee or financial records are included.
