# 🛒 E-Commerce Sales & Business Data Analysis (SQL)

![SQL](https://img.shields.io/badge/Database-SQL%20%2F%20MySQL-blue?style=flat-square&logo=mysql)
![Status](https://img.shields.io/badge/Status-Completed-success?style=flat-square)
![Data Analysis](https://img.shields.io/badge/Focus-Data%20Analysis%20%26%20BI-orange?style=flat-square)

An end-to-end SQL data analysis project exploring an e-commerce platform's operational, sales, customer, and return data. Using 25 structured business queries across 5 relational tables, this project uncovers actionable insights to optimize revenue, reduce return rates, and improve customer retention.

---

## 📌 Project Overview

E-commerce businesses generate massive amounts of transactional data daily. The goal of this project is to transform raw relational data into meaningful business intelligence by answering **25 real-world business questions**—ranging from foundational aggregations and joins to advanced window functions, CTEs, and database optimization.

### Key Deliverables
- **`SQL Project(E-commerce orders & returns).sql`** – Complete database schema, sample dataset, and SQL queries.
- **`Ecommerce_SQL_Project_Presentation.pptx`** – A 36-slide executive presentation summarizing methodology, queries, findings, and recommendations.

---

## 🗄️ Database Schema

The database consists of **5 normalized relational tables** connected via primary and foreign keys:

| Table Name | Description | Key Columns |
| :--- | :--- | :--- |
| **`ecm_customers`** | Stores customer demographic and registration details. | `customer_id` (PK), name, email, city/region, signup date |
| **`ecm_orders`** | Contains order-level transaction metadata. | `order_id` (PK), `customer_id` (FK), order date, status |
| **`ecm_order_items`** | Line-item breakdown for every order placed. | `order_item_id` (PK), `order_id` (FK), `product_id` (FK), quantity, price |
| **`ecm_products`** | Product catalog including categories and pricing. | `product_id` (PK), product name, category, unit price |
| **`ecm_returns`** | Tracks returned items, dates, and return reasons. | `return_id` (PK), `order_id` / `order_item_id` (FK), return reason, refund status |

---

## 🔍 Business Questions & Analysis Scope

The **25 SQL business questions** are organized across core analytical pillars:

1. **Sales & Revenue Performance**
   - Total revenue, order volume, and Average Order Value (AOV) calculations.
   - Monthly and seasonal sales trends, identifying peak revenue periods.
   - Best-selling and highest-grossing products and categories.
2. **Customer Behavior & Retention**
   - Identifying top-spending and high-frequency (VIP) customers.
   - New vs. repeat customer analysis and customer lifetime value (CLV) estimation.
   - Geographic sales distribution by city/region.
3. **Returns & Refund Analytics**
   - Overall return rate calculation and return volume by product category.
   - Root-cause analysis of common return reasons.
   - Revenue impact of refunds and identifying high-return SKUs.
4. **Advanced SQL & Database Engineering**
   - Ranking and running totals using **Window Functions** (`RANK()`, `DENSE_RANK()`, `SUM() OVER()`).
   - Modular and readable query design using **CTEs (Common Table Expressions)**.
   - Database automation, indexing, views, triggers, and access control concepts.

---

## 🛠️ SQL Skills & Concepts Demonstrated

- **Data Retrieval & Filtering:** `SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`, `LIMIT`
- **Aggregations & Grouping:** `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `GROUP BY`, `HAVING`
- **Joins:** `INNER JOIN`, `LEFT JOIN`, multi-table joins
- **Subqueries & CTEs:** Nested queries and `WITH` clauses for complex logic
- **Window Functions:** `ROW_NUMBER()`, `RANK()`, `LAG()`, `LEAD()`, running totals
- **Conditional Logic:** `CASE WHEN` statements for customer/product segmentation
- **Date & Time Functions:** Extracting year/month, calculating time differences between orders and returns

---

## 🚀 How to Run This Project

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/ecommerce-sql-analysis.git
   cd ecommerce-sql-analysis
   ```
2. **Set up the database:**
   - Open your preferred SQL environment (e.g., **MySQL Workbench**, **DBeaver**, or **phpMyAdmin**).
   - Create a new database:
     ```sql
     CREATE DATABASE ecommerce_analysis;
     USE ecommerce_analysis;
     ```
3. **Import and run the script:**
   - Open `SQL Project(E-commerce orders & returns).sql` in your SQL editor.
   - Execute the script to create the 5 tables, populate the sample data, and run the analytical queries.
4. **Review the presentation:**
   - Open `Ecommerce_SQL_Project_Presentation.pptx` to view the structured visual walkthrough of all 25 business questions and takeaways.

---

## 💡 Strategic Recommendations

Based on the analytical framework of this project, key focus areas for e-commerce stakeholders include:
- **Reduce Return Rates:** Audit products and categories with above-average return rates to fix quality, sizing, or description mismatches.
- **Boost Retention:** Launch targeted loyalty offers for repeat buyers and re-engagement campaigns for dormant customers.
- **Optimize Inventory:** Align stock levels with seasonal demand peaks and prioritize high-margin, high-velocity products.

---

## 📂 Repository Structure

```text
├── README.md                                  # Project documentation
├── SQL Project(E-commerce orders & returns).sql # Database schema, data & queries
└── Ecommerce_SQL_Project_Presentation.pptx    # 36-slide project presentation
```

---

## 📬 Connect & Contribute

Feel free to fork this repository, suggest query optimizations, or add visualizations (e.g., Power BI / Tableau dashboards built on top of this schema).