
🚀 Enterprise Data Warehouse – E-commerce Analytics

Snowflake | dbt | Power BI

This project demonstrates an end-to-end Enterprise Data Warehouse (DWH) implementation using the Modern Data Stack.
The solution analyzes Brazilian e-commerce sales data to deliver clean, business-ready analytics and interactive dashboards.

Snowflake was used as the cloud data warehouse during development and modeling.


The project follows the Medallion Architecture (Bronze, Silver, Gold) and focuses on data quality, scalability, and analytical usability.

🏗️ Architecture Overview

Data Flow:

Raw E-commerce Data
→ Snowflake (Bronze Layer)
→ dbt Transformations (Silver & Gold)
→ Power BI Dashboards

Tools Used:

Snowflake for scalable cloud data storage

dbt for transformations, modeling, and testing

Power BI for reporting and visualization

📁 Project Structure
Enterprise-DWH-Project/
│
├── models/                 # dbt models
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/                  # dbt data quality tests
├── seeds/                  # Static reference data
├── snapshots/              # Slowly changing dimensions
├── macros/                 # dbt reusable logic
│
├── Power bi/
│   └── final DWH project.pbix
│
├── Images/                 # Architecture & data model diagrams
├── dbt_project.yml
├── readme.md
└── .gitignore

🧠 Data Warehouse Design
Source Tables (Bronze Layer)

Customers

Sellers

Products

Orders

Order_Items

Order_Payments

Order_Review_Ratings

Geo_Location

Gold Layer (Business Models)

Fact Table

FACT_ORDERS

Dimension Tables

DIM_CUSTOMERS

DIM_PRODUCTS

DIM_SELLERS

DIM_DATE

The Gold layer is optimized for BI consumption and performance.

🔄 Data Transformation (dbt)

All transformations are implemented using dbt on Snowflake.

Silver Layer (Data Cleaning)

Handle NULL values

Standardize text (UPPER / TRIM)

Validate data ranges (dates, prices, ratings)

Remove duplicates

Filter invalid records

Example: GEO_LOCATION

Before: 19,015 records

After: 19,006 records

Gold Layer (Business Logic)

Star Schema modeling

Business-friendly naming

Metrics-ready fact and dimension tables

dbt tests:

Not Null

Unique

Relationships

📊 Analytics & Visualization (Power BI)

Power BI dashboards were built on top of the Gold models produced in Snowflake during development.


Dashboards include:

Sales & revenue KPIs

Order trends over time

Customer behavior analysis

Product and seller performance

Interactive filters and slicers

▶️ How to Run the Project

Clone the repository:

git clone https://github.com/Esraa-680/Enterprise-DWH-Project.git

Note: Snowflake was used during development. The warehouse is not required to review the project structure or logic.


Run transformations:

dbt run
dbt test


Open Power BI report:

Power bi/final DWH project.pbix

🛠️ Tools & Technologies

Snowflake – Cloud Data Warehouse

dbt – Data Transformation & Modeling

Power BI – Data Visualization

SQL – Analytics & Modeling

Git & GitHub – Version Control

🚀 Future Enhancements

Automate ingestion using Airflow

Incremental dbt models

Data freshness monitoring

Advanced analytical KPIs

👤 Author

Esraa Ramadan
GitHub: https://github.com/Esraa-680

⭐ Notes

This project is designed as an Enterprise-level Data Warehouse and showcases best practices in modern data engineering and analytics.

### ⚠️ Note on Snowflake Usage
Snowflake was used during the development phase for data modeling and transformations.
The project is shared for educational and portfolio purposes and does not require an active Snowflake account to review.
