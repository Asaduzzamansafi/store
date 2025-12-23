# 🛒 SQL Analytics Project – Store Dataset

## 📂 Overview
This repository contains SQL scripts designed to analyze a retail store dataset.  
The queries cover **sales performance, profitability, customer insights, discount analysis, and forecasting** using SQL techniques.

## 🗂 Files Included
- **store_analysis.sql** → Collection of SQL queries for business analysis
- **README.md** → Documentation and usage guide

## ⚙️ Requirements
- MySQL (recommended) or any SQL-compatible database
- A dataset named `store` with columns:
  - `Order_ID`, `Product_ID`, `Category`, `Region`, `Quantity`, `Discount`, `Sales`, `Profit`, `Customer_ID`, `Customer_Name`, `Segment`, `Order_Date`

## 📂 Overview This repository contains SQL scripts designed to analyze a retail store dataset. The queries cover **sales performance, profitability, customer insights, discount analysis, forecasting, and customer lifetime value** using SQL. 

## 📊 Cases / Queries Included 
- **Total sales by category** → Aggregate sales grouped by product category
- **Total profit by region** → Regional profitability comparison
- **Top 10 customers by sales** → Identify highest-value customers
- **Loss-making products** → Products with negative profit
- **Discount vs. Profit correlation** → Grouped by discount ranges
- **Profitability by customer segment** → Consumer, Corporate, Home Office analysis
- **Regression-ready dataset** → Sales/profit vs. discount, quantity, category, region
- **Monthly sales forecast** → Rolling averages using SQL window functions
- **Customer lifetime value (CLV)** → Aggregate sales/profit per customer across time
