Q1. What are the total sales, total profit, total orders, and total quantity sold?
SELECT
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity
FROM superstore_data_analysis;

Q2. Which product categories and sub-categories generate the highest sales and profit?
SELECT
    category,
    "sub-category",
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY category, "sub-category"
ORDER BY total_sales DESC;

Q3. Which products are generating negative profit, and how much loss is the business facing from them?

SELECT
    product_name,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_loss
FROM superstore_data_analysis
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_loss ASC;

Q4. Are high discounts affecting profitability? Analyse the relationship between discount levels and profit.
SELECT
    discount,
    COUNT(*) AS total_records,
    ROUND(AVG(sales)::numeric, 2) AS average_sales,
    ROUND(AVG(profit)::numeric, 2) AS average_profit,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY discount
ORDER BY discount;

Q5. Which regions and states are performing well and which need improvement based on sales and profit?
SELECT
    region,
    state,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY region, state
ORDER BY total_profit DESC;

Q6. Who are the top 10 customers contributing the highest revenue?
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales)::numeric, 2) AS total_revenue,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY customer_id, customer_name
ORDER BY total_revenue DESC
LIMIT 10;

Q7. How are monthly sales and profits changing over time? Identify the best and worst-performing months.
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    ROUND(SUM(sales)::numeric, 2) AS monthly_sales,
    ROUND(SUM(profit)::numeric, 2) AS monthly_profit
FROM superstore_data_analysis
GROUP BY
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY year, month;

Q8. Which customer segment (Consumer, Corporate, Home Office) contributes the most sales and profit?
SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY segment
ORDER BY total_sales DESC;

Q9. Which shipping mode is used most frequently, and what is the average shipping duration for each mode?
SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        AVG(ship_date - order_date), 2
    ) AS avg_shipping_days
FROM superstore_data_analysis
GROUP BY ship_mode
ORDER BY avg_shipping_days;

Q10. Identify sub-categories with high sales but low profit. Where should the business focus to improve profitability?
SELECT
    "sub-category",
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore_data_analysis
GROUP BY "sub-category"
HAVING SUM(sales) > (
    SELECT AVG(sub_sales)
    FROM (
        SELECT SUM(sales) AS sub_sales
        FROM superstore_data_analysis
        GROUP BY "sub-category"
    ) AS subcategory_sales
)
ORDER BY total_profit ASC;