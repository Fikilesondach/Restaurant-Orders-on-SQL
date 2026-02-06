USE restaurant_db;

-- 1. View the order_details table. 
SELECT *
FROM order_details;

-- 2. What is the date range of this table?
SELECT MIN(order_date) AS earliest_date, MAX(order_date)AS latest_date
FROM order_details;

-- 3. How many orders were made within this date range?
SELECT COUNT(DISTINCT order_id)
FROM order_details;

-- 4. How many items were ordered within that date range?
SELECT COUNT(item_id)    -- total number of items ordered
FROM order_details;

-- 5. Which orders had the most number of items? 
SELECT order_id, COUNT(item_id) AS tot_items
FROM order_details
GROUP BY order_id
ORDER BY tot_items DESC;

-- 6. How many orders had more than 12 items?
SELECT order_id, COUNT(item_id) AS tot_items
FROM order_details
GROUP BY order_id
HAVING COUNT(item_id) > 12
ORDER BY tot_items DESC;


