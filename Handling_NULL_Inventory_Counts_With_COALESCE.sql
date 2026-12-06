-- Schema: store_inventory(item_id, item_name, stock_count)
-- Prompt: Return item_name and display_stock (showing stock_count if present, or 0 if stock_count is NULL).

SELECT 
  item_name,
    COALESCE(stock_count, 0) AS display_stock
FROM store_inventory;