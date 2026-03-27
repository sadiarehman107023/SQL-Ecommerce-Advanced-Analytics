/*
===============================================================================
PROJECT: E-Commerce Advanced Analytics
AUTHOR: [Your Name]
DESCRIPTION: This script performs two senior-level analytical queries:
             1. Customer RFM (Recency, Frequency, Monetary) Segmentation
             2. Month-over-Month (MoM) Revenue Growth utilizing Window Functions
===============================================================================
*/

-- ============================================================================
-- PART 1: RFM CUSTOMER SEGMENTATION
-- ============================================================================

WITH RFM_Base AS (
    SELECT 
        customer_id,
        DATEDIFF(day, MAX(order_date), '2023-11-01') AS recency_days,
        COUNT(order_id) AS frequency_count,
        CAST(SUM(order_amount) AS INT) AS monetary_total
    FROM ecomerce_orders
    GROUP BY customer_id
),
RFM_Scores AS (
    SELECT 
        customer_id,
        recency_days,
        frequency_count,
        monetary_total,
        NTILE(4) OVER (ORDER BY recency_days DESC) AS R_Score,
        NTILE(4) OVER (ORDER BY frequency_count ASC) AS F_Score,
        NTILE(4) OVER (ORDER BY monetary_total ASC) AS M_Score
    FROM RFM_Base
)
SELECT 
    customer_id,
    recency_days,
    monetary_total,
    CAST(R_Score AS VARCHAR) + CAST(F_Score AS VARCHAR) + CAST(M_Score AS VARCHAR) AS RFM_Cell,
    CASE 
        WHEN R_Score >= 3 AND F_Score >= 3 AND M_Score >= 3 THEN 'Champion 🏆'
        WHEN R_Score <= 2 AND F_Score >= 3 AND M_Score >= 3 THEN 'At Risk (Loyal but Fading) ⚠️'
        WHEN R_Score >= 3 AND F_Score <= 2 AND M_Score <= 2 THEN 'New / Recent Customer 👋'
        WHEN R_Score <= 2 AND F_Score <= 2 AND M_Score <= 2 THEN 'Churned / Lost ❌'
        ELSE 'Average / Standard Customer 📊'
    END AS customer_segment
FROM RFM_Scores
ORDER BY monetary_total DESC;


-- ============================================================================
-- PART 2: MONTH-OVER-MONTH (MoM) REVENUE GROWTH
-- ============================================================================

WITH MonthlyRevenue AS (
    SELECT 
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        CAST(SUM(order_amount) AS INT) AS current_month_revenue
    FROM ecomerce_orders
    GROUP BY YEAR(order_date), MONTH(order_date)
),
RevenueComparison AS (
    SELECT 
        order_year,
        order_month,
        current_month_revenue,
        LAG(current_month_revenue) OVER (ORDER BY order_year, order_month) AS previous_month_revenue
    FROM MonthlyRevenue
)
SELECT 
    order_year,
    order_month,
    current_month_revenue,
    previous_month_revenue,
    CASE 
        WHEN previous_month_revenue IS NULL THEN 'N/A (First Month)'
        ELSE CAST(
            CAST(((current_month_revenue - previous_month_revenue) * 100.0) / previous_month_revenue AS DECIMAL(10,1)) 
        AS VARCHAR) + '%'
    END AS mom_growth_percentage
FROM RevenueComparison;