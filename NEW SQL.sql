CREATE DATABASE library;
USE LIBRARY;
SELECT * FROM books;

SELECT title, author, stock FROM books;
SELECT title, genre, rating FROM books;
select title AS book_title,price AS cost FROM books;

select distinct author from books;
select distinct genre from books;

select distinct genre AS categories FROM books;

#filtering rows
SELECT * FROM books WHERE genre="fiction";
SELECT * FROM books WHERE price >=400;
select*from books WHERE published_year>=2022;
select * from books WHERE genre != "fiction";


#AND/OR/NOT
SELECT * FROM books WHERE genre ="fiction" AND price <400;
SELECT * FROM books WHERE genre="mystery" OR genre="business";
SELECT * FROM books WHERE NOT genre ="fiction";

# IN.

SELECT * FROM books WHERE  genre IN ("mystery","Technology");
SELECT * FROM books WHERE author IN ("Arjun Nair","Farah Sheikh");

#like
SELECT * FROM books WHERE title like "The%";
SELECT * FROM books WHERE title LIKE "%STARTUP%";
SELECT * FROM books WHERE author LIKE "A%";
SELECT * FROM books WHERE author LIKE "%A";

# IS NULL/IS NOT NULL
select * from books WHERE rating IS NULL;
SELECT * FROM books WHERE rating IS NOT NULL;

SELECT * FROM books order by price asc;
SELECT * From books order by price desc;

#SORT BU MULTIPLE COLUMN
SELECT* FROM books ORDER BY genre asc, price desc;

#LIMIT

SELECT * FROM books LIMIT 5;

#COMBINE WITH ORDER BY -VERY COMMON REAL WORLD PATTERN
SELECT*FROM books ORDER BY price LIMIT 3;
SELECT * FROM books ORDER BY rating DESC LIMIT 3;
SELECT * FROM BOOKS ORDER BY published_year ASC LIMIT 5;


SELECT book_id,price,price*stock AS total_cost,price*stock*5/100 as GST,
price * stock*105/100 as final_amount from books;

#FIND THE AVG PRICE WITHOUT USING AVG().
SELECT SUM(price)/COUNT(price)from books;
select AVG(price)FROM books;

-- update a single column of one raw

SELECT *FROM books;
DESCRIBE books;
INSERT INTO books VALUES(11,"ABC","RESHMA","BUSINESS",120,3.8,2021,10,1);

#UPDATE A SINGLE COLUMN FOR ONE RAW
UPDATE books SET price=499.00 ,is_bestseller =1 WHERE book_id=1;
#multiple column at once.
UPDATE books SET price=599, is_bestseller=1 where book_id=4;

UPDATE books SET stock =stock+10 WHERE genre="Fiction";
#UPDATE USING A RANGE CONDITION
UPDATE books SET is_bestseller=1 WHERE rating >=4.5;
-- give 100rs discount to all books which published in oldest year
SELECT*FROM books ORDER BY  published_year ASC LIMIT 1;
UPDATE books SET price=price-100 where published_year=2014;
SELECT*FROM books ORDER BY published_year asc;

#fill in missing rating with a default instead of leaving them blank.
UPDATE books SET rating =3.5 WHERE rating IS NULL;
SELECT * FROM books WHERE rating IS NULL;

#DELETE one specific rows
DELETE FROM books WHERE book_id=12;
DELETE FROM books WHERE stock<=30;
SELECT*FROM books;
SELECT COUNT(*) FROM books ;
ALTER TABLE books ADD publisher VARCHAR(50);
SELECT*FROM books;
ALTER TABLE books ADD total_price INT;
UPDATE books SET publisher = "Horizon Press";
UPDATE books SET total_price=stock*price;

#rename a column
ALTER TABLE books RENAME COLUMN publisher TO publishing_house;
select* from books;
#remove the column entirely
ALTER TABLE books DROP COLUMN  publishing_house;

#rename the whole table (just not a column)
ALTER TABLE books RENAME TO book_catalog;
#rename it back so the rest of the script still works

ALTER TABLE book_catalog
RENAME TO books;
DESCRIBE books;


