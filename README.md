# Megamart Analytics — Data Engineering Pipeline

A production-style data engineering project built to simulate a real retail analytics workflow. The goal was to go beyond tutorials and build something that reflects how data actually moves through a modern stack — raw ingestion, transformation, business logic, and a clean analytical layer ready for reporting.

## What This Project Does

Megamart is a fictional retail chain. This pipeline takes raw transactional data across six domains — sales, customers, products, stores, returns, and dates — and transforms it into analytics-ready models using a **medallion architecture** (Bronze → Silver → Gold) on **Databricks** with **dbt** as the transformation framework.

The idea was to build it the way you'd actually build it at a company: structured layers, reusable logic, data quality tests, and a dev-to-prod deployment setup.

## Architecture Overview

```
Raw Data (CSV/Seeds)
      |
   [Bronze]
   - Raw ingestion, type casting, surrogate keys
   - Models: sales, customers, products, stores, returns, dates
      |
   [Silver]
   - Business logic applied
   - Multi-table joins (sales + products + customers)
   - Custom macro: gross amount calculation (unit_price x quantity)
   - Aggregated sales by category and gender
      |
   [Gold]
   - SCD Type 2 implementation for item dimension history
   - Deduplication logic using ROW_NUMBER() window functions
   - Analytics-ready output
```

## Tech Stack

| Tool | Purpose |
|---|---|
| **Python** | Project setup and orchestration |
| **SQL / dbt** | Data transformation and modeling |
| **Databricks** | Cloud compute and execution environment |
| **Azure** | Underlying cloud infrastructure |
| **dbt tests + seeds** | Data quality validation and test data |

## Key Technical Highlights

**SCD Type 2 (Slowly Changing Dimensions)**
Implemented in the Gold layer to track historical changes to the items dimension. Uses `ROW_NUMBER()` window functions partitioned by item ID, ordered by update date, to maintain current and historical records cleanly.

**Custom dbt Macros**
Built a reusable macro for gross amount calculation (`unit_price x quantity`) applied in the Silver layer — keeps the logic DRY and easy to update if business rules change.

**Data Quality with dbt Tests**
Added schema tests on Bronze models to catch nulls and uniqueness violations early in the pipeline before bad data propagates downstream.

**Dev → Prod Workflow**
Structured the project with separate dev and prod targets in dbt, mirroring how you'd manage environment separation in a real data team.

## Project Structure

```
Megamart_analytics_dev/
├── models/
│   ├── bronze/          # Raw ingestion models (6 entities)
│   ├── silver/          # Joined and aggregated business logic
│   ├── gold/            # SCD2 dimension models
│   └── source/          # Source definitions
├── macros/              # Custom reusable dbt macros
├── seeds/               # Test datasets
└── dbt_project.yml      # Project config
```

## Why I Built This

I wanted hands-on experience with the tools data engineering teams actually use in production. Most learning resources stop at "run dbt run" — this project pushed me to implement real patterns like SCD2, macro abstraction, and multi-environment deployments. It's a work in progress and I plan to add more Gold layer models and connect it to a BI layer.

## Getting Started

If you want to run this locally with your own Databricks workspace:

```bash
# Install dependencies
pip install -r requirements.txt

# Run dbt models
dbt run

# Run tests
dbt test
```

Make sure your `profiles.yml` is configured with your Databricks connection details before running.

---

Feedback and suggestions welcome — always looking to improve.
