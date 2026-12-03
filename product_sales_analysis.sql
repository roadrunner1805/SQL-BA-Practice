-- Schema: order_items(order_id, product_name, quantity, item_price)
-- Prompt: Find the total quantity sold and total revenue (quantity * item_price) for each product where the unit item_price is at least $20, displaying only products that generated a total revenue of $5,000 or more.

SELECT 
  SUM(quantity) AS total_quantity -- calculate the total price first
  SUM(quantity * item_price) AS total_revenue
FROM order_items
WHERE item_price >= 20 -- initial filter
GROUP BY product_name
HAVING SUM(quantity * item_price) >= 5000; -- post filter