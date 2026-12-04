-- Schema: support_tickets(ticket_id, customer_id, status, priority)
-- Prompt: Find all customer_ids who have submitted more than 3 tickets that have a priority of 'high'.

SELECT 
  customer_id
  COUNT(ticket_id) AS ticket_count
FROM support_tickets
WHERE priority = 'High'
GROUP BY customer_id
HAVING COUNT(ticket_id) > 3;