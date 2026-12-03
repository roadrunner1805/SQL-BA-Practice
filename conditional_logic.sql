-- Schema: orders(order_id, customer_id, order_amount)
-- Prompt: Return order_id, order_amount, and order_category ('Large' >= 100, 'Medium' between 50 and 99.99, 'Small' < 50).

SELECT 
  order_id, 
  order_amount,
  order_category,
  CASE 
    WHEN order_amount >= 100 THEN 'Large',
    WHEN order_amount >= 50 AND order_amount <= 99.99 THEN 'Medium'
    ELSE 'Small'
  END AS order_category
FROM orders;
