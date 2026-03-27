--Creating database first
CREATE DATABASE ecom_analytics;
--Verifying that data is here
SELECT TOP 10 *
FROM ecomerce_orders;
--Basic SQL query
SELECT 
    customer_id,
    SUM(order_amount) AS total_spending ,
    CAST(COUNT(order_id) AS total_orders
FROM 
    ecomerce_orders
GROUP BY 
    customer_id
ORDER BY 
   total_spending DESC;

-- Step 1: Create the CTE to calculate the Window Functions for everyone
WITH CustomerJourney AS (
    SELECT 
        customer_id,
        order_date,
        CAST(order_amount AS INT) AS order_amount,
        
        -- Calculate which order number this is for the customer
        ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) AS order_sequence_num,
        
        -- Calculate their running total spent over time
        CAST(SUM(order_amount) OVER(PARTITION BY customer_id ORDER BY order_date) AS INT) AS running_total_spent
    FROM 
        ecomerce_orders
)

-- Step 2: Query the CTE to look specifically at our top spender
SELECT * FROM CustomerJourney
WHERE customer_id = 501;