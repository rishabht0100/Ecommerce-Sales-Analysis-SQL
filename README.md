# E-commerce Sales Performance Analysis (SQL)

## 📌 Project Overview
This project involves a deep-dive analysis of an E-commerce dataset containing **31,000+ transactions**. The objective was to perform data cleaning, identify seasonal sales trends, and segment customers to provide actionable business insights for growth.

## 🛠️ Tech Stack
- **Database:** MySQL (Workbench)
- **Concepts:** CTEs, Window Functions (Ranking), Stored Procedures, CASE Statements, Data Aggregation, and Data Cleaning.

## 📊 Key Business Questions Answered
1. **Sales Trends:** Which months and states drive the maximum revenue?
2. **Customer Behavior:** How can we segment customers into 'Premium', 'Gold', and 'Silver' based on spending?
3. **Category Performance:** Which product categories (Kurta, Set, etc.) are the best-sellers?
4. **Automation:** How to generate instant state-wise reports using Stored Procedures?

## 🚀 SQL Highlights
- **Ranking:** Used `DENSE_RANK()` to find top 3 spenders in every product category.
- **Segmentation:** Applied `CASE` logic to categorize 31,000+ customers based on order value.
- **Cleaning:** Handled NULL values and standardized column formats for accurate reporting.

## 📈 Key Insights
- **Top State:** Maharashtra is the leading state in terms of total order volume.
- **Peak Season:** December showed a significant revenue spike compared to other months.
- **Top Category:** 'Set' and 'Kurta' contribute to over 70% of the total sales.
