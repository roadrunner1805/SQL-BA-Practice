--Schema: orders(order_id, customer_id, order_amount, status)
--Prompt: Write a query to find the total spending for each customer who has spent more than $1,000 in total, but only count orders with a status of 'completed'.

SELECT
  customer.id,
  SUM(order_amount) AS total_spent
FROM orders 
WHERE status = 'completed'
GROUP BY customer_id
HAVING SUM(order_amount) > 1000;