# my-sql-fundamentals

This repository showcases practical SQL queries developed in **Microsoft SQL Server (T-SQL)** using the **AdventureWorks2022** sample database. 
The goal is to demonstrate core data querying, filtering, aggregation, and relational analysis skills for Data Analyst roles.

## Tools & Environment
* **Database:** Microsoft SQL Server (`AdventureWorks2022`)
* **SQL Client:** SQL Server Management Studio (SSMS 22.5.0)

## Repository Structure
* `README.md` — Project overview and covered SQL concepts
* `queries/01_basic_queries.sql` — Fundamental queries and primary aggregations
* `queries/02_intermediate_queries.sql` — Filtering, date and string functions, and grouped aggregations
* `queries/03_joins_and_window_functions.sql` — Conditional logic, table joins, set operations, and window functions

## Covered Topics

### `01_basic_queries.sql` — Fundamental Queries & Primary Aggregations
* Column selection and conditional filtering (`SELECT`, `WHERE`)
* Result sorting (`ORDER BY`)
* Duplicate removal (`DISTINCT`)
* Summary statistics and record counts (`COUNT`, `MIN`, `MAX`, `AVG`)

### `02_intermediate_queries.sql` — Filtering, Functions & Grouped Aggregations
* Date range and list/pattern filtering (`BETWEEN`, `IN`, `LIKE`, `IS NULL`)
* String and date functions (`LEN`, `DATEDIFF`, `YEAR`, `GETDATE`)
* Grouped aggregations and group filtering (`GROUP BY`, `HAVING`)

### `03_joins_and_window_functions.sql` — Joins, Set Operations & Window Functions
* Conditional classification (`CASE`) and exact age calculation (`DATEADD`, `DATEDIFF`)
* Multi-table queries (`INNER JOIN`, `LEFT JOIN`)
* String formatting (`CONCAT_WS`) and deduplicated set operations (`UNION`)
* Analytical ranking within partitions (`DENSE_RANK() OVER (PARTITION BY ... ORDER BY ...)`)
