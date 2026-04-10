# Swiggy SQL Case Study 📊

A comprehensive SQL-based analysis of Swiggy's delivery and customer data. This project explores customer behavior, restaurant performance, and revenue trends using advanced SQL queries.

## 📁 Project Structure

```text
├── analysis/
│   ├── customer_analytics/      # Customer segmentation, retention, and churn
│   ├── product_analytics/       # Item performance and popularity
│   └── revenue_analytics/       # Sales and revenue trends
├── schema/
│   ├── create_tables.sql        # Database schema definition
│   ├── insert_data.sql          # Sample data population
│   └── schema.webp              # Visual entity-relationship diagram
└── README.md
```

## 🚀 Overview

This repository contains a deep dive into Swiggy's transactional data. The analysis is divided into three main pillars:

### 1. Customer Analytics 👥
- **Segmentation**: Identifying power users and dormant customers.
- **Retention & Churn**: Analyzing month-on-month retention rates.
- **New vs Repeat**: Comparing the growth of new customers against loyalty.

### 2. Product Analytics 🍕
- **Order Patterns**: Understanding which food categories dominate.
- **Item Affinity**: Identifying items frequently ordered together.

### 3. Revenue Analytics 💰
- **Sales Trends**: Daily and monthly revenue growth analysis.
- **Restaurant Performance**: Ranking restaurants based on revenue and order volume.

## 🛠️ Getting Started

1.  **Schema Setup**: Execute `schema/create_tables.sql` to build the database.
2.  **Data Population**: Run `schema/insert_data.sql` to populate sample records.
3.  **Run Queries**: Navigate to `analysis/` to explore specific business insights.

## 📊 Visual Schema

![Database Schema](schema/schema.webp)

---
*Created as part of the SQL Analytics Case Study series.*
