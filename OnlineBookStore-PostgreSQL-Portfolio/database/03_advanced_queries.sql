-- ADVANCED QUERIES | OnlineBookStore
-- Queries transcribed from the user's supplied SQL.

-- 1) Retrieve the total number of books sold for each genre:
SELECT
    b.genre,
    SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b
ON o.book_id = b.book_id
GROUP BY b.genre;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price) AS Average_price
FROM books
WHERE genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT
    customer_id,
    COUNT(order_id) AS ORDER_COUNT
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) >= 2;

-- 4) Find the most frequently ordered book:
SELECT
    book_id,
    COUNT(order_id) AS ORDER_COUNT
FROM orders
GROUP BY book_id
ORDER BY ORDER_COUNT DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of "Fantasy" genre:
SELECT *
FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT
    b.author,
    SUM(o.quantity) AS Total_Books_Sold
FROM orders o
JOIN books b
ON o.book_id = b.book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT
    c.city,
    o.total_amount
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

-- 8) Find the customer who spent the most on orders:
SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS Total_Spent
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_Spent DESC
LIMIT 1;

-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT
    b.book_id,
    b.title,
    b.stock,
    COALESCE(SUM(o.quantity), 0) AS Order_Quantity,
    b.stock - COALESCE(SUM(o.quantity), 0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;
