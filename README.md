# Retail Sales Analysis Dashboard

A Power BI dashboard analysing ~1,000 retail transactions: revenue, orders, customer segments and product performance.

## Pipeline
Excel (data cleaning) → MySQL (`retail_sales` table) → Power BI (via ODBC connector)

## Dataset
Columns: Transaction_ID, Date, Customer_ID, Gender, Age, Product_Category, Quantity, Price_per_Unit, Revenue, Age_Group. A separate Date_Table is related to the Date column.

## Dashboard Pages
1. Sales Overview
2. Customer Analysis (gender and category slicers)
3. Product Analysis (month slicer)

## Key DAX Measures
- **Total Revenue:** sum of the Revenue column
- **Total Orders:** distinct count of Transaction_ID
- **AOV:** Total Revenue ÷ Total Orders
- **Monthly Growth %:** (current month revenue − previous month revenue) ÷ previous month revenue

## Key Insights
- Total revenue: 456K across ~1K orders (AOV 456)
- Electronics contributed 34.41% of revenue
- Seniors were the highest-revenue age group
- Latest month growth: 27.98%

## Screenshots
![Sales Overview](screenshots/Screenshot%202026-10-13%20170406.png)
![Customer Analysis](screenshots/Screenshot%202026-10-13%20170544.png)
![Product Analysis](screenshots/Screenshot%202026-10-13%20170613.png)

## Tools
Excel, MySQL, Power BI, DAX
