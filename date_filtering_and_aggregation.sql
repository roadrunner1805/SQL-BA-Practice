-- Schema: sales(sale_id, product_id, sale_amount, sale_date)
-- Prompt: Find the total revenue (SUM(sale_amount)) and total number of transactions for Product ID 101 for the full year of 2024

SELECT 
  SUM(sale_amount) AS total_revenue,
  COUNT(sale_id) AS total_transactions
FROM sales
WHERE product_id = 101
AND sale_date >= '2024-01-01'
AND sale_date <= '2024-12-31';