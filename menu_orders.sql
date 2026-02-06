USE restaurant_db;

-- 1. View the menu_items table. 
SELECT *
FROM menu_items;

-- Find the number of items on the menu. 
SELECT COUNT(*)
FROM menu_items;

-- 3. What are the least and most expensive items in the menu?
SELECT *
FROM menu_items
WHERE price = (SELECT MAX(price) FROM menu_items) OR
	price =   (SELECT MIN(price) from menu_items);
    
-- 4. How many Italian dishes are on the menu? 
SELECT COUNT(*)
FROM menu_items
WHERE category = "Italian";

-- 5. What are the least and most expensive Italian dishes on the menu?
SELECT *
FROM menu_items
WHERE price = (SELECT MAX(price) FROM menu_items WHERE category = "Italian") OR
	  price = (SELECT MAX(price) FROM menu_items WHERE category = "Italian");
      
-- 6. How many dishes are in each category?
SELECT category, COUNT(*) AS num_dishes
FROM menu_items
GROUP BY category;      
      
-- 7. What is the average dish price within each category? 
SELECT category, AVG(price)AS avg_price
FROM menu_items
GROUP BY category;


                