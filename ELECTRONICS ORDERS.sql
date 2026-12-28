CREATE DATABASE electronic_store_orders;
USE electronic_store_orders;
SELECT * FROM electronics_orders;

-- 1. Show all orders for products in the "Laptops" category.
SELECT * FROM electronics_orders WHERE category = "Laptops";
-- 2. Which brands appear in this dataset? List each only once.
SELECT DISTINCT brand FROM electronics_orders;
-- 3. Find every order priced above ₹5000.
select * from electronics_orders WHERE price > 5000;
-- 4. List all orders that are currently out of stock.
SELECT * FROM electronics_orders WHERE in_stock=0;
-- 5. Which orders don't have a rating yet?
SELECT *FROM electronics_orders WHERE rating IS NULL;
-- 6. Show all orders from either the "Audio" or "Wearables" category.
SELECT * FROM electronics_orders WHERE category = "Audio" OR category="Wearables";
-- 7. Find every product whose name contains the word "Watch."
SELECT * FROM electronics_orders WHERE product_name like "%Watch%";
-- 8. List orders priced between ₹2000 and ₹5000.
SELECT * FROM electronics_orders WHERE price BETWEEN 2000 AND 5000;
-- 9. Show orders for products from Sonix or Vistara.
SELECT * FROM electronics_orders where brand = "Sonix" OR brand ="Vistara"; 
-- 10. Sort all orders by price, highest to lowest.
SELECT * FROM electronics_orders ORDER BY price DESC;
-- 11. Find the 5 most recent orders based on purchase date.
SELECT * FROM electronics_orders ORDER BY purchase_date DESC LIMIT 5;
-- 12. Which are the 3 most expensive individual orders (price × quantity considered)?
SELECT order_id, price* quantity AS total_cost FROM electronics_orders ORDER BY price*quantity DESC LIMIT 3;
-- 13. How many total orders are in the dataset?
SELECT COUNT(*) FROM electronics_orders ;
-- 14. What is the average price of all products ordered?
SELECT AVG(price) AS average_Price FROM electronics_orders;
-- 15. What is the total revenue generated (price × quantity) across all orders?
SELECT SUM(price*quantity) AS total_revenue FROM electronics_orders;
-- 16. For each order, calculate the total order value (price multiplied by quantity).
SELECT order_id,product_name,price,quantity,(price*quantity)AS total_value FROM electronics_orders;
-- 17. What's the highest and lowest rating given so far?
select MAX(rating)AS highest_rating,MIN(rating)AS lowest_rating FROM electronics_orders;
-- 18. How many units of each product were sold in total, added up across all its orders?
SELECT SUM(quantity) FROM electronics_orders;
-- 19. What is the average price of products specifically from the Kraton brand?
SELECT AVG(price) AS average_price FROM electronics_orders WHERE brand="Kraton";
-- 20. How many orders are currently out of stock?
SELECT COUNT(*) AS out_of_stock FROM electronics_orders WHERE in_stock=0;
-- 21.show all orders except for monitore.
SELECT*FROM electronics_orders WHERE category !="Monitors";