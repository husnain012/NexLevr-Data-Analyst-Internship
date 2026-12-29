# Olist E-Commerce Business Analysis Using SQL

## Project Overview

This project presents an end-to-end SQL analysis of the Olist Brazilian E-Commerce dataset, completed as part of my Data Analyst Internship at NexLevr.

The objective was to transform raw relational data into actionable business insights through database setup, data quality assessment, data cleaning, and SQL-based business analysis.

The analysis addresses 10 business questions covering sales performance, customer behavior, product categories, payment preferences, geographical performance, customer inactivity, delivery efficiency, and order cancellations.

## Tools & Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

- Total source records across six tables: 448,440
- Total tables: 6
- Data period: September 2016 – October 2018
- Market: Brazil
- Currency: Brazilian Real (BRL)

| Table | Source Records |
|---|---:|
| Customers | 99,441 |
| Category Translation | 71 |
| Products | 32,951 |
| Orders | 99,441 |
| Order Items | 112,650 |
| Order Payments | 103,886 |
| **Total** | **448,440** |

Two missing category translations were added during data cleaning, increasing the category translation table to 73 records.

## Project Workflow

### 1. Database Setup

- Created a relational PostgreSQL database with six tables.
- Defined appropriate data types and column constraints.
- Implemented primary keys, composite primary keys, and foreign keys.
- Imported source CSV files using pgAdmin 4.

### 2. Data Validation

Performed eight data quality checks:

- Record count verification
- Missing values assessment
- Duplicate records assessment
- Referential integrity validation
- Data consistency and formatting
- Numerical value validation
- Date and timestamp validation
- Business rule validation

### 3. Data Cleaning

- Added two missing English category translations covering 13 products.
- Retained missing values without artificial imputation.
- Handled missing product categories using `coalesce()`.
- Applied metric-specific filters to handle timestamp and payment anomalies.
- Preserved original source records and documented data limitations.

### 4. Business Analysis

Developed 10 SQL queries to answer business questions using joins, aggregate functions, conditional aggregation, common table expressions, window functions, and date manipulation.

## Business Questions

| No. | Business Question |
|---|---|
| 01 | What is the overall business performance in terms of revenue, delivered orders, unique customers, and average order value? |
| 02 | How does monthly sales revenue change over time, and what is the month-over-month growth rate? |
| 03 | Who are the top 10 customers based on total recorded spending? |
| 04 | Which product categories generate the highest sales revenue? |
| 05 | Which customer states contribute the most to overall sales revenue? |
| 06 | Which payment methods are most frequently used? |
| 07 | What proportion of customers make repeat purchases? |
| 08 | How many customers are inactive based on a 90-day purchase inactivity threshold? |
| 09 | How efficiently are orders delivered in terms of delivery duration and on-time delivery rates? |
| 10 | What is the overall order cancellation rate, and which states have the highest cancellation rates? |

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Product Sales Revenue | BRL 13.22M |
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Unique Purchasing Customers | 93,358 |
| Average Order Value | BRL 137.04 |
| Repeat Purchase Rate | 3.00% |
| Customer Inactivity Rate (90-Day Proxy) | 80.16% |
| Average Delivery Duration | 12.50 Days |
| On-Time Delivery Rate | 93.23% |
| Late Delivery Rate | 6.77% |
| Order Cancellation Rate | 0.63% |

## Key Business Insights

### Sales Performance

- Delivered orders generated approximately BRL 13.22 million in product sales revenue.
- November 2017 recorded the highest monthly revenue of BRL 987,765.37.
- December 2017 experienced a month-over-month revenue decline of 26.50%.

### Product and Geographical Performance

- Health and Beauty was the highest revenue-generating product category, contributing approximately BRL 1.23 million.
- São Paulo generated approximately BRL 5.07 million, representing 38.33% of total product sales revenue.
- The top three customer states contributed approximately 63.38% of overall sales revenue.

### Customer Behavior

- Only 2,801 out of 93,358 purchasing customers placed multiple delivered orders, resulting in a repeat purchase rate of 3.00%.
- Approximately 80.16% of customers were classified as inactive using a 90-day threshold and a historical reference date of August 29, 2018.
- Eight of the top ten highest-spending customers placed only one delivered order.

### Payment Preferences

- Credit cards accounted for 75.31% of recorded positive-value order-method combinations.
- Credit cards and boleto together represented approximately 94.76% of payment method usage.

### Operational Performance

- Orders were delivered in an average of 12.50 calendar days.
- Of 96,470 analyzed deliveries, 93.23% arrived on or before their estimated delivery date.
- São Paulo recorded 327 cancellations, accounting for 52.32% of all canceled orders.

## Business Recommendations

- **Sales Planning:** Investigate the factors behind peak monthly sales and subsequent revenue declines to support better campaign and inventory planning.
- **Product Strategy:** Prioritize high-revenue product categories while considering sales volume, pricing, and profitability.
- **Customer Retention:** Test loyalty programs, personalized offers, and targeted re-engagement campaigns to encourage repeat purchases.
- **Payment Optimization:** Maintain a reliable credit card checkout experience while supporting boleto as an alternative payment method.
- **Logistics Improvement:** Investigate late deliveries across customer regions and sellers to identify potential operational bottlenecks.
- **Cancellation Reduction:** Prioritize investigating cancellations in São Paulo due to its high cancellation volume rather than focusing solely on cancellation percentages.

## SQL Concepts Applied

- Database creation and relational schema design
- Primary, foreign, and composite keys
- Inner and left joins
- Aggregate functions and grouping
- Conditional aggregation using `case when`
- Common table expressions (CTEs)
- Window functions using `lag()` and `sum() over()`
- Date manipulation using `date_trunc()`, `to_char()`, and intervals
- Type casting and date arithmetic
- Null handling using `coalesce()` and `nullif()`
- Data quality validation
- Business KPI calculations

## Analytical Assumptions & Limitations

- Product sales revenue excludes freight charges and does not represent net revenue or profit.
- Sales performance metrics are based on delivered orders.
- Customer spending is calculated using recorded payment values.
- Unique customers are identified using `customer_unique_id`.
- Payment usage percentages represent order-method combinations, as a single order may use multiple payment methods.
- The 90-day inactivity threshold is an analytical assumption and does not represent confirmed customer churn.
- Missing months are excluded from consecutive month growth comparisons.
- Eight delivered orders with missing delivery dates were excluded from delivery performance analysis.
- Delivery duration is measured in calendar days.
- Order cancellation analysis includes all order statuses in the denominator, but unavailable orders are not classified as canceled.
- Monetary differences and timestamp anomalies are documented without modifying original source records.

## Repository Structure

```text
03-Ecommerce-SQL-Analysis/
│
├── README.md
├── 01_database_setup.sql
├── 02_data_validation.sql
├── 03_data_cleaning.sql
└── 04_business_analysis.sql
```

## How to Run This Project

1. Download the original Olist dataset from Kaggle.
2. Create a PostgreSQL database named `olist_ecommerce`.
3. Execute `01_database_setup.sql` to create the six tables.
4. Import the corresponding CSV files in table creation order using pgAdmin 4.
5. Execute `02_data_validation.sql` to assess source data quality.
6. Execute `03_data_cleaning.sql` to add missing category translations.
7. Revalidate unmatched product categories.
8. Execute `04_business_analysis.sql` to reproduce the business analysis.

## Conclusion

This project demonstrates the application of SQL to a complete data analysis workflow, from relational database setup and data quality assessment to business KPI calculations and actionable recommendations.

It strengthened my practical understanding of complex joins, CTEs, window functions, conditional aggregation, and business-oriented analytical problem-solving.

## Author

**Muhammad Husnain**

Data Analyst Intern — NexLevr
