# Pipeline DBT Project

## Overview
This project demonstrates an end-to-end data pipeline using **SQLite**, **CSV data sources**, and **dbt** for data transformations.

### Pipeline Flow
1. **Raw CSVs** (`data/` folder) →  
2. **Load into SQLite** (`load_data.py`) →  
3. **Validate outputs** (`validate_data.py`).
4. **Transform with dbt** (`models/staging/*`, `models/marts/*`) →  
5. **Validate outputs** (`Manual queries).

- * if you need csv's to run the pipeline, please connect with me via email : tajender.singh4021@gmail.com
- https://www.linkedin.com/in/tajender-singh-katal-83084291/

---

## Setup Instructions

### 1. Create Python Environment (Optional)
```bash
python -m venv venv
venv\Scripts\activate    # On Windows
```

### 2. Install Dependencies
```bash
pip install -r requirements.txt
# If no requirements.txt, install manually:
pip install dbt-core dbt-sqlite pandas sqlalchemy
```

### 3. Run Full Pipeline in One Command
Run:
```bash
python run_pipeline.py
```

---

## Validation Queries (SQLite)
After the pipeline runs, you can open `pipeline.db` in SQLite or DB Browser and run:

# run sqlite3 pipeline.db

*.tables #To see the 

```sql
-- Inspect staging tables

.headers on
.mode column

SELECT * FROM stg_customers LIMIT 10;
SELECT * FROM stg_subscriptions LIMIT 10;
SELECT * FROM stg_costs LIMIT 10;

-- Inspect final mart table
SELECT * FROM customer_subscriptionCount_summary LIMIT 10;

-- Quick counts
SELECT COUNT(*) AS total_customers FROM stg_customers;
SELECT COUNT(*) AS total_subscriptions FROM stg_subscriptions;
```

---

## Project Structure
```
pipeline_dbt_project/
├── data/                         # Raw CSV data
├── models/
│   ├── staging/                  # Staging transformations
│   └── marts/                    # Final marts
├── load_data.py                  # Loads CSVs into SQLite
├── validate_data.py              # Basic validation checks
├── run_pipeline.py               # Run full pipeline
├── dbt_project.yml               # dbt project config
├── profiles.yml                  # dbt profiles
├── requirements.txt              # libraries to be installed/used -- PIP File
└── README.md                     # Documentation
```
