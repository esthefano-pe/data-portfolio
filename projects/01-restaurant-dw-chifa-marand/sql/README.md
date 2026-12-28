# SQL — ETL scripts (DDL / DML)

Place your scripts here, named by execution order:

| File | Content |
|---|---|
| `01_schema_ddl.sql` | Database, tables, keys and constraints (DDL). |
| `02_etl_load_dml.sql` | Extract → transform → load with quality rules (DML). |
| `03_kpi_queries.sql` | Validation and KPI queries used before publishing to Power BI. |

## Checklist before uploading

- [ ] Remove server names, IPs, connection strings and credentials (`Data Source=`, `Server=`, `Password=`, `User Id=`).
- [ ] No real business data: keep the structure; if you include sample rows, use 5–10 synthetic rows.
- [ ] Add a short header comment to each script: purpose, inputs, outputs.
- [ ] Rename the files if you prefer — then update the table in `../README.md` and `../README.es.md`.

---

## En español

Coloca aquí tus scripts, nombrados por orden de ejecución (`01_schema_ddl.sql`, `02_etl_load_dml.sql`, `03_kpi_queries.sql`).

**Antes de subir:** elimina nombres de servidor, IPs, cadenas de conexión y credenciales; no incluyas datos reales del negocio (usa 5–10 filas sintéticas si necesitas ejemplos); añade un comentario de cabecera con propósito, entradas y salidas.
