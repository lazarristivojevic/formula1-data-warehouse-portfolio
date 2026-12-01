# Formula 1 Data Warehouse and Analytics

[English](README.md) | [Srpski](README.sr.md)

University project developed at the University of Novi Sad in 2026. The aim was to integrate historical Formula 1 data and build a dimensional model for SQL analysis and reporting.

## Architecture

F1DB (2015–2025) + OpenF1 (2023–2025) → Oracle OLTP → Pentaho ETL → Oracle Data Warehouse → SQL and Pentaho reports.

The original project covers 11 seasons and 233 races, with 14 source tables, 7 dimensions and 5 fact tables. The lap fact contains 77,373 records.


```mermaid
flowchart LR
 A[F1DB] --> C[Oracle OLTP]
 B[OpenF1] --> C
 C --> D[Pentaho ETL]
 D --> E[Oracle DW]
 E --> F[SQL analytics]
 E --> G[Pentaho reports]
```

## Implementation

- Oracle SQL scripts for source tables, dimensional modelling and analytical queries.
- Pentaho ETL transformations for dimensions and facts.
- SQL ranking, LAG, cumulative sums and a materialized view for driver-season aggregates.
- Original analyses covered championship points, pit-stop duration and tyre compound usage.

## Project visuals

### Database models

![OLTP model](images/oltp-model.png)

![Data warehouse model](images/warehouse-model.jpg)

### ETL transformations

![Year dimension](images/etl-year.png)

![Pit stops](images/etl-pit-stops.png)

### Analytical results

![SQL ranking](images/sql-rank.png)

![Championship points](images/championship-points.png)

![Pit-stop duration](images/pit-stop-duration.png)

![Tyre compounds](images/tyre-compounds.png)

## Running the project

Use Oracle Database, SQL Developer and Pentaho Data Integration with an Oracle JDBC driver. Review the SQL scripts before executing them in a dedicated schema. Configure your own database connection and obtain the required source data separately. Load dimensions before facts.

This public portfolio edition excludes the original datasets and executable Pentaho reports. It is not a standalone installer and has not been tested against a live database.

## Sources

[F1DB](https://github.com/f1db/f1db) and [OpenF1](https://openf1.org/). See [data attribution](DATA_SOURCES.md).

Lazar Ristivojević
