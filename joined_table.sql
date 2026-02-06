USE restaurant_db;

-- 1. Combine the menu_items and order_details tables into a single table. 
/*CREATE TABLE transactional_table AS
SELECT *
FROM order_details o
LEFT JOIN menu_items m
ON o.item_id = m.menu_item_id;*/

-- 2 . What were the least and most ordered items? What categories were they in?
(SELECT item_name, category, COUNT(*) AS tot_num
FROM transactional_table
GROUP BY item_name, category
ORDER BY tot_num
LIMIT 1)
UNION
(SELECT item_name, category, COUNT(*) AS tot_num
FROM transactional_table
GROUP BY item_name, category
ORDER BY tot_num DESC
LIMIT 1);

-- 3. What were the top 5 orders that spent the most money? 
SELECT order_id, SUM(price) AS tot_spent
FROM transactional_table
GROUP BY order_id
ORDER BY tot_spent DESC
LIMIT 5; 

-- 4. View the details of the highest spend order. What insights can you gather from the results?
SELECT category, COUNT(*) AS count_num
FROM transactional_table
WHERE order_id = 440
GROUP BY category;


-- 5. View the details of the top 5 highest spend orders. What insights can you gather from the results?
SELECT category, COUNT(*) AS count_num
FROM transactional_table
WHERE order_id IN (440 , 2075, 1957, 330, 2675)
GROUP BY category;
