# The project is based on Microsoft SQL Server Management Studio
# 🛒 E-Commerce Performance & Customer Retention Analytics (Advanced SQL)

## 🏢 Project Overview
This project serves as a comprehensive E-Commerce Analytics Suite. Using raw transaction data, I built a database in Microsoft SQL Server to extract high-level business metrics. The project is divided into two core analytical components: 
1. **RFM Customer Segmentation:** Categorizing customers based on their purchasing behavior to drive targeted marketing campaigns.
2. **Month-over-Month (MoM) Growth:** Tracking macro-level business performance and revenue momentum.

## 🛠️ Advanced SQL Techniques Utilized
* **Database Management:** Flat File raw data ingestion (`.csv` to T-SQL).
* **Multiple CTEs (Common Table Expressions):** Chained temporary tables to break down complexS logic into readable, modular code pipelines.
* **Window Functions (`NTILE`, `LAG`, `OVER`):** * Used `NTILE(4)` to dynamically calculate quartiles for Recency, Frequency, and Monetary scores.
  * Used `LAG()` and a sliding window (`OVER`) to pull historical revenue data into current rows for exact MoM percentage comparisons without collapsing the dataset.
* **Advanced Logic (`CASE WHEN`):** Translated raw numerical scores into actionable English business labels (e.g., "At Risk", "Champions").
* **Data Type Casting:** Dynamically casted floats to clean decimals (`DECIMAL(10,1)`) and concatenated numerical strings into front-end ready text (e.g., `101.5%`).

## 🎯 Analytical Output

### 1. RFM (Recency, Frequency, Monetary) Segmentation
Instead of treating all customers equally, the code evaluates every user on a 1-to-4 scale across three dimensions, generating a unique "RFM Cell". Based on this cell, users are automatically grouped into marketing tiers:
* **Champions 🏆:** High spenders who buy often and recently.
* **At Risk ⚠️:** High spenders who used to buy often, but haven't returned recently.
* **New / Recent 👋:** First-time buyers.
* **Churned ❌:** Low value customers who haven't returned.

### 2. Time-Series Revenue Growth
By utilizing the `LAG()` function, the script calculates exact month-over-month revenue variances. For example, tracking the jump from January to February revealed a **+101.5%** increase in total revenue, providing the executive team with immediate momentum metrics, while easily identifying contraction months (e.g., **-14.8%** in March).

## 🗄️ Reproducibility
The raw dataset (`ecommerce_orders.csv`) and the complete T-SQL script (`ecommerce_advanced_analytics.sql`) are included in this repository.
