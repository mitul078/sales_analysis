# Sales Analysis – Excel, PostgreSQL & Power BI

## 1. Project Overview

This project focuses on analysing retail sales data to understand sales performance, profitability and regional performance.

Excel was used for data cleaning and preparation, PostgreSQL for SQL-based analysis, and Power BI for building interactive dashboards.

The objective is to transform raw sales data into meaningful business insights that can support better decision-making.

## 2. Business Objectives

- Analyse overall revenue and profit performance.
- Identify the highest-performing regions.
- Understand revenue contribution by product category.
- Identify top-performing products.
- Analyse monthly revenue and profit trends.
- Compare profitability across regions.
- Understand the relationship between discounts and profit.
- Identify opportunities to improve business performance.

## 3. Dataset Description

The dataset contains retail sales transaction records.

**columns:**
- Order ID, Order Date, Ship Date
- Customer ID, Customer Name, Segment
- City, State, Region
- Product ID, Category, Sub-Category, Product Name
- Sales, Quantity, Discount, Profit
- Ship Mode, Payment Mode

## 4. Data Cleaning & Preparation

Data cleaning was performed using Microsoft Excel Power Query.

Operations performed:
- Removed exact duplicate records.
- Handled missing values in descriptive columns using `N/A`.
- Standardised inconsistent text formatting.
- Checked and corrected column data types.
- Prepared the cleaned dataset for SQL analysis and Power BI reporting.

## 5. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning using Power Query |
| PostgreSQL | SQL queries and data analysis |
| Power BI | Interactive dashboards and visualisation |
| DAX | Calculated measures and KPIs |
| GitHub | Project documentation and version control |

## 6. SQL Analysis

SQL analysis was performed using PostgreSQL.

### Business questions analysed

1. What is the total revenue and profit?
2. How many unique orders and customers are there?
3. What is the average order value?
4. Which region generates the highest revenue?
5. Which category generates the highest profit?
6. Which products generate the highest revenue?
7. Which customers spend the most?
8. Which products have negative total profit?
9. How does revenue change monthly?
10. Which regions have the highest profit margins?
11. Which customers place more than three orders?
12. What is the cumulative monthly revenue?
13. Which customers spend above average?
14. Which products perform best within each category?
15. Which month performs best in each region?
And so more...


## 7. Power BI Dashboard

An interactive Power BI report was developed with two pages.

Visualisations:
- Monthly Revenue Trend
- Revenue by Region
- Revenue by Category
- Top 10 Products by Revenue
- Monthly Profit Trend
- Revenue vs Profit by Category
- Discount vs Profit Analysis
- Profit Margin by Region


## 8. Key Business Insights

Initial observations from the Power BI dashboard:

1. **Regional Performance:** West generates the highest revenue among the regions.
2. **Category Performance:** Furniture is the highest-revenue category.
3. **Regional Profitability:** North has the highest regional profit margin.
4. **Product Performance:** Ergonomic Chair is the highest-revenue product.
5. **Overall Profitability:** Overall profit margin will be reported after validation using PostgreSQL.

## 9. Business Recommendations

- Study the sales strategies used in the West region and identify practices that could benefit other regions.
- Maintain appropriate inventory levels for high-revenue categories.
- Investigate the pricing, discount and cost factors contributing to North's higher profit margin.
- Monitor high-revenue products to reduce stock availability issues.
- Analyse discount levels alongside profitability before making discount decisions.
