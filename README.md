# Sales Analytics with dbt and Databricks

## Overview
This project turns raw e-commerce sales data into clean, tested tables
that answer common business questions. It uses **dbt** to transform data
inside **Databricks**.

## Business Questions
- Which product categories bring the most revenue?
- How do sales change month by month?
- Which regions perform best, and how do delivery time and customer rating compare?

## How It Works

```
Raw table (sales.sales.sales_table)
        |
        v
Staging: stg_sales (view) - cleans names, data types, and text
        |
        +--> sales_by_category (table)
        +--> sales_by_month    (table)
        +--> sales_by_region   (table)
```

| Layer | What it does | Type |
|---|---|---|
| Source | Raw sales data, 5,000 orders | Table |
| Staging | Cleans and standardizes the raw data | View |
| Marts | Final tables ready for reports and dashboards | Table |

## Data Quality
Automated tests run on every build:
- `order_id` is unique and not empty
- Key fields (date, category, region, revenue) are never empty
- Each mart has one row per category, month, or region

## Tools
- dbt Core (dbt-databricks adapter)
- Databricks (SQL Warehouse, Unity Catalog)
- Python virtual environment

## How to Run
1. Install the tools:
   ```
   pip install dbt-databricks
   ```
2. Add your Databricks connection details to `~/.dbt/profiles.yml`
   (host, http_path, token, catalog, schema). Never commit this file.
3. Check the connection:
   ```
   dbt debug
   ```
4. Build and test everything:
   ```
   dbt build
   ```
5. Open the documentation:
   ```
   dbt docs generate
   dbt docs serve
   ```

## Lineage
Add a screenshot of the dbt docs lineage graph here.

## Next Steps
- Add a dashboard on top of the marts
- Add a model on the effect of delivery time on customer rating