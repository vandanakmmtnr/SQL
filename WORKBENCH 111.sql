CREATE DATABASE food_orders;
USE food_orders;
SELECT * FROM food_orders;

# Q1.Show the full list of orders placed from Bangalore.
SELECT * FROM food_orders WHERE city = "Bangalore";

#Q2 Which restaurant names appear in the dataset? List each one only once.

SELECT DISTINCT restaurant_name FROM food_orders;

#3. Find all orders where the amount was more than ₹500.

SELECT * FROM food_orders WHERE order_amount >500;

#4. List all vegetarian orders that were delivered in under 30 minutes.

SELECT * FROM food_orders WHERE is_veg=1 AND delivery_time_mins <30;

#5. Which orders don't have a rating yet?

SELECT*FROM food_orders WHERE rating IS NULL;

#6. Show all orders from either Mumbai or Chennai.

SELECT * FROM food_orders WHERE city ="Mumbai" OR city="Chennai";

#7. Find every order where the restaurant name contains the word "Curry."

SELECT * FROM food_orders WHERE restaurant_name LIKE "%Curry%";

#8. List orders that cost between ₹300 and ₹500.

SELECT * FROM food_orders WHERE order_amount BETWEEN 300 AND 500;

#9. Show all orders from Sushi Central or Pizza Point.

SELECT * FROM food_orders WHERE restaurant_name = "Sushi Central" OR "Pizza Point";

#10. Arrange all orders by amount, from highest to lowest.

SELECT * FROM food_orders ORDER BY order_amount DESC;

#11. Find the 5 most recent orders based on order date.

SELECT* FROM food_orders ORDER BY order_date DESC  LIMIT 5;

#12. Which are the 3 costliest orders overall?

SELECT * FROM food_orders ORDER BY order_amount DESC LIMIT 3;

#13. Which 3 orders had the fastest delivery time?

SELECT * FROM food_orders ORDER BY delivery_time_mins ASC LIMIT 3;

#14. How many total orders are in the dataset?

select count(*) from food_orders;

#15. What is the average order amount across all restaurants?

SELECT AVG(order_amount)AS average_amount FROM food_orders;

#16. What is the highest and lowest rating given so far?

SELECT MAX(RATING) AS "highest rating",MIN(RATING) AS "lowest rating" FROM food_orders;

#17. What is the total order amount collected from Bangalore alone?

SELECT SUM(order_amount) FROM food_orders WHERE city="Bangalore";

#18. For each order, show what 18% of the order amount would come to (assume that's a service charge).

SELECT order_id,order_amount*18/100 AS service_charge FROM food_orders;
SELECT order_id,order_amount+order_amount*18/100  AS service_charge FROM food_orders;

#19. How many vegetarian orders were placed in total?

select count(*)from food_orders WHERE is_veg=1;

#20. What is the average order amount for orders coming from Chinese restaurants?

SELECT AVG(order_amount)FROM food_orders where cuisine="Chinese";



-- Using the `food_orders` table:

-- 1. Order #7 from Sushi Central was mispriced — correct it to ₹850.
        UPDATE food_orders SET  order_amount =850 WHERE order_id=7;
        SELECT *FROM food_orders;
-- 2. All orders without a rating turned out to be solid 4.0-star orders — update them.
UPDATE food_orders set rating=4.0 where rating IS NULL;
-- 3. Delivery times were under-reported across the board — add 5 minutes to every order.
UPDATE food_orders SET delivery_time_mins =delivery_time_mins + 5;
-- 4. Every order above ₹700 should be flagged for review — add a column to track this, then mark the relevant orders.
Alter table food_orders add order_category varchar(6);
update food_orders set order_category="High" where order_amount >700;
update food_orders set order_category ="Low"where order_amount <=700;
alter table food_orders  drop column order_category;
update food_orders set order_category=case when order_amount <400 then "Low" when order_amount <800 then "Medium" else "High" end;
select*from food_orders;
-- 5. One dummy test order snuck into the data — order #20 should be removed.
DELETE FROM food_orders WHERE order_id=20;
-- 6. Any order below ₹280 was a data entry mistake — remove those rows.
DELETE FROM food_orders WHERE order_amount<280;
-- 7. "Green Bowl" has rebranded — rename it to "Green Bowl Cafe" wherever it appears.
update food_orders set restaurant_name="Green Bowl Cafe" WHERE restaurant_name="Green Bowl";
select*from food_orders;
-- 8. The `restaurant_name` column is oversized for the data it actually holds — shrink it to a more reasonable length.
ALTER TABLE food_orders MODIFY restaurant_name varchar(50);
-- 9. The table needs a fresh start for a new data load — clear out all the rows in one shot, without deleting the table itself.
TRUNCATE TABLE food_orders;
-- 10. After clearing it, confirm the table structure is still intact by checking its columns.
DESCRIBE food_orders;
drop table food_orders;





#Using the `food_orders` table:
select*from food_orders;
-- 1. For each city, how many orders were placed?
SELECT CITY, COUNT(*) AS total_orders FROM food_orders GROUP BY CITY;
-- 2. What is the average order amount per restaurant?
SELECT restaurant_name,AVG(order_amount)AS AVG_ORDER_AMOUNT FROM food_orders GROUP BY restaurant_name;
-- 3. Find the highest and lowest order amount for each cuisine type.
SELECT cuisine ,MAX(order_amount)AS highest_order,MIN(order_amount) AS lowest_order from food_orders GROUP BY cuisine;
-- 4. For each restaurant, what is the total revenue collected?
SELECT restaurant_name,SUM(order_amount) AS total_revenue FROM food_orders GROUP BY restaurant_name;
-- 5. How many vegetarian vs non-vegetarian orders came from each city?
select city,is_veg,count(*)as total_orders from food_orders group by city,is_veg order by city, is_veg;
-- 6. Which cities have placed more than 4 orders in total?
SELECT  city ,count(*)as total_orders from food_orders group by city having count(*)>4;
-- 7. Which restaurants have an average order amount above ₹400?
SELECT restaurant_name,AVG(order_amount)AS AVG_ORDER_AMT FROM food_orders GROUP BY restaurant_name HAVING AVG(order_amount)>400;
-- 8. Find cuisines where more than 3 orders have been placed.
SELECT cuisine,COUNT(*) AS toytal_orders FROM food_orders group by cuisine having count(*)>3;
-- 9. Among bestseller-worthy restaurants — those with an average rating above 4.3 — show their order count.
select restaurant_name,count(*) as order_count,avg(rating)as avg_rating from food_orders group by restaurant_name having avg(rating)>4.3;
-- 10. Looking only at vegetarian orders, which city collected the highest total revenue?
select city,sum(order_amount)as total_revenue from food_orders where is_veg=1 group by city order by total_revenue DESC LIMIT 1;
-- 11. Which restaurant has the fastest average delivery time, and does it also average more than 3 orders?
SELECT restaurant_name,AVG(delivery_time_mins)AS AVG_DEL_TIME,COUNT(*)AS TOTAL_ORDERS FROM FOOD_ORDERS GROUP BY restaurant_name HAVING COUNT(*)>3 ORDER BY AVG_DEL_TIME ASC LIMIT 1;
-- 12. Rank cuisines by their average order amount, but only show the ones where at least 3 orders exist, from highest to lowest average.
SELECT cuisine,AVG(order_amount) AS AVG_ORDER_AMT,COUNT(*) AS TOTAL_ORDERS FROM food_orders group by cuisine having count(*)>=3 order by avg_order_amt desc;


## Task — String & Date Functions

-- 1. Restaurant names have inconsistent casing — permanently update `restaurant_name` so every entry is stored in uppercase.
      UPDATE food_orders SET restaurant_name = UPPER(restaurant_name);
      select*from food_orders;

-- 2. Cuisine values should be stored in lowercase for consistency — update the `cuisine` column accordingly.
UPDATE food_orders SET cuisine = LOWER(cuisine);
-- 3. Some restaurant names may have extra leading/trailing spaces from data entry — clean them up and save the corrected values back into the table.
UPDATE food_orders SET restaurant_name = TRIM(restaurant_name);
-- 4. Management wants a quick-reference label combining restaurant and city — add a new column and fill it with values like "Spice Route, Bangalore" for every row.
ALTER TABLE food_orders ADD restaurant_city VARCHAR(100);
UPDATE food_orders SET restaurant_city = CONCAT(restaurant_name,', ', city);
-- 5. The team wants to track a standard follow-up call date, 3 days after each order — add a new column and populate it based on `order_date`.
ALTER TABLE food_orders ADD followup_date DATE;
UPDATE food_orders SET followup_date = DATE_ADD(order_date, INTERVAL 3 DAY);
-- 6. For reporting, they want the order year and order month stored as separate columns instead of recalculating them each time — add both columns and fill them in.
ALTER TABLE food_orders ADD order_year INT, ADD order_month INT;
UPDATE food_orders SET order_year = YEAR(order_date),order_month = MONTH(order_date);

-- 7. A "days since order" column is needed for a dashboard that gets refreshed periodically — add this column and populate it using today's date.
ALTER TABLE food_orders ADD days_since_order INT;
UPDATE food_orders SET days_since_order = DATEDIFF(CURDATE(), order_date);
-- 8. Check how many characters are in each restaurant name — useful for spotting unusually short or long entries.
SELECT restaurant_name, LENGTH(restaurant_name) AS character_count FROM food_orders;

-- 9. Check the exact current date and time your database server is running on.
-- 1. Convert all restaurant names to UPPERCASE
UPDATE food_orders SET restaurant_name = UPPER(restaurant_name);
select*from food_orders;
-- 2. Convert all cuisine names to lowercase
UPDATE food_orders SET cuisine = LOWER(cuisine);
select*from food_orders;

-- 3. Remove leading and trailing spaces from restaurant names
UPDATE food_orders SET restaurant_name = TRIM(restaurant_name);
select*from food_orders;

-- 4. Add a column for Restaurant + City label
ALTER TABLE food_orders ADD restaurant_city VARCHAR(100);
UPDATE food_orders SET restaurant_city = CONCAT(restaurant_name, ', ', city);
select*from food_orders;

-- 5. Add a follow-up call date (3 days after order_date)
ALTER TABLE food_orders ADD followup_date DATE;
UPDATE food_orders SET followup_date = DATE_ADD(order_date, INTERVAL 3 DAY);

-- 6. Add order year and order month columns
ALTER TABLE food_orders ADD order_year INT, ADD order_month INT;
UPDATE food_orders SET order_year = YEAR(order_date),order_month = MONTH(order_date);

-- 7. Add a "days since order" column
ALTER TABLE food_orders ADD days_since_order INT;
UPDATE food_orders SET days_since_order = DATEDIFF(CURDATE(), order_date);

-- 8. Count the number of characters in each restaurant name
SELECT restaurant_name, LENGTH(restaurant_name) AS character_count FROM food_orders;

-- 9. Check the current date and time of the database server
SELECT NOW() AS current_date_time;
