# SQL Data Analysis Project

## Overview
This project demonstrates end-to-end **data analysis using PostgreSQL** on a sample sales dataset.  
It covers database exploration, dimensional analysis, sales metrics, and customer reporting. The analysis is structured for clarity, scalability, and business insights.

---

## Dataset
The project uses the following datasets stored in `dataset/CSV file/`:

- `gold.dim_customers.csv` – Customer dimension table  
- `gold.dim_products.csv` – Product dimension table  
- `gold.fact_sales.csv` – Sales fact table  

These datasets are modeled in a **star schema** for efficient analysis.

---

## Folder Structure

first_git_project/
│
├── dataset/CSV file/ # CSV source files
├── script/ # SQL scripts
│ ├── 00_init_table.sql # Create tables
│ ├── 01_database_exploration.sql # Explore database structure
│ ├── 02_dimensions_exploration.sql # Analyze dimension tables
│ ├── 03_date_range_exploration.sql # Explore time ranges
│ ├── 04_measure_exploration.sql # Analyze measures (sales, quantity)
│ ├── 05_magnitude_analysis.sql # Large/small value analysis
│ ├── 06_ranking_analytics.sql # Rank products/customers
│ ├── 07_change_over_time_analysis.sql# Trend analysis over time
│ ├── 08_cumulative_analysis.sql # Cumulative metrics
│ ├── 09_performance_analysis.sql # KPI and performance insights
│ ├── 10_data_sagmentation.sql # Data segmentation
│ ├── 11_part_to_whole_analysis.sql # Proportion analysis
│ └── 12_report_customer.sql # Customer report view (VIP/Regular/New)
├── dosc/ # Documentation / diagrams
└── README.md # Project overview


---

## Key Analyses

### 1. Database & Dimension Exploration
- Understand tables, columns, and relationships.
- Identify primary and foreign keys.

### 2. Sales & Customer Metrics
- Total orders, total sales, total quantity, total products per customer.
- Customer segmentation: `VIP`, `Regular`, `New`.
- Age groups and lifespan calculations in months.
- Recency, average order value, and average monthly spend.

### 3. Time-based Analysis
- Trends over time: daily, monthly, yearly.
- Cumulative and ranking analytics.

### 4. Reporting
- `report_customers` view consolidates:
  - Customer demographic info
  - Transaction metrics
  - KPIs like recency, AOV, monthly spend

---

## Tools & Technologies
- **PostgreSQL** – Database engine and SQL queries  
- **CSV files** – Source data  
- **SQL scripts** – Automated, repeatable analysis  

---

Author

Rafjan Shawon – Data Analyst

Specializes in PostgreSQL, Python, Power BI

Experience in sales & marketing data analysist




















