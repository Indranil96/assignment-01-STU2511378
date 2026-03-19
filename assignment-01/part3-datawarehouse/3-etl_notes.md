# ETL Process Explanation

The ETL (Extract, Transform, Load) process is used to move data from the source system to the data warehouse.

## Extract
Data is extracted from the source file retail_transactions.csv, which contains transaction-level data such as product, store, date, quantity, and sales amount.

## Transform
During transformation, the data is cleaned and structured. Duplicate records are removed, missing values are handled, and fields are standardized. The data is also split into different entities such as product, store, and date to fit into the star schema design.

## Load
The transformed data is loaded into the data warehouse tables. Dimension tables (dim_date, dim_store, dim_product) are populated first, followed by the fact table (fact_sales). Relationships are maintained using foreign keys.

This ETL process ensures that the data is organized, consistent, and optimized for analytical queries.