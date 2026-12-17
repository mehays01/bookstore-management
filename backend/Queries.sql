USE BMS;
SET SQL_SAFE_UPDATES = 0;

# updates
UPDATE Books SET price = 25.00 WHERE price = 50.00; # all $50 are half off
UPDATE Books SET price = ROUND(price * .9, 2) WHERE genre = 'Young Adult'; # all ya books are 10% off
UPDATE Books SET quantity = quantity + 15 WHERE quantity <= 4; # restock all books reporting low stock
UPDATE Orders SET status = 'Cancelled' WHERE orderid = 3; # cancel an order
UPDATE Customers SET address = '901 Peacock Cir, West Palm Beach FL' WHERE username = 'amartinez'; # update a customers address on file
UPDATE Authors SET publisherid = 2 WHERE aid = 5; # move charles dickens from penguin random house to harper collins

# deletions
DELETE FROM Orders WHERE status = 'Cancelled'; # remove all cancelled orders on record

# searches
SELECT title, genre, price
	FROM Books
	WHERE price < 20
    ORDER BY price ASC
; # books under $20

SELECT b.title, b.year, b.price, a.name
	FROM Books b
    JOIN Authors a ON b.authorid = a.aid
	WHERE a.name = 'John Grisham'
; # all books by john grisham

SELECT orderid, date, status, price
	FROM Orders o
    JOIN Customers c ON o.username = c.username
    WHERE c.username = 'jsmith'
    ORDER BY date ASC
; # all previous orders of jsmith on record

SELECT b.title, b.genre, b.year, a.name, p.name
	FROM Books b
    JOIN Authors a ON b.authorid = a.aid
    JOIN Publishers p ON b.publisherid = p.pid
    WHERE p.name = 'Harper Collins'
; # all books published through harper collins

# reports
SELECT title, genre, price, quantity
	FROM Books
    WHERE bookid NOT IN (
		SELECT DISTINCT bookid
			FROM Contains
		)
	ORDER BY quantity DESC
; # books not sold

SELECT b.genre, COUNT(DISTINCT ct.orderid) AS sold, SUM(b.price) AS revenue
	FROM Contains ct
    JOIN Books b ON ct.bookid = b.bookid
    JOIN Orders o ON ct.orderid = o.orderid
    WHERE o.status != 'Cancelled'
    GROUP BY b.genre
    ORDER BY revenue DESC
; # ranking genres by sales revenue

SET SQL_SAFE_UPDATES = 1;