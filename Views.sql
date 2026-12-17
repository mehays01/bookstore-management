USE BMS;
DROP VIEW IF EXISTS LowStockAlert;
DROP VIEW IF EXISTS Catalog;

# view 1 - low stock alerting
CREATE VIEW LowStockAlert AS 
SELECT b.title, b.genre, b.quantity, a.name AS author, p.name AS publisher
    FROM Books b
    JOIN Authors a ON b.authorid = a.aid
    JOIN Publishers p ON b.publisherid = p.pid
    WHERE b.quantity < 7
;

# view 2 - book catalog
CREATE VIEW Catalog AS 
SELECT b.bookid, b.title, a.name AS author, p.name AS publisher, b.genre, b.year, b.price, b.quantity
	FROM Books b
    JOIN Authors a ON b.authorid = a.aid
    JOIN Publishers p ON b.publisherid = p.pid
    ORDER BY p.name
;

# query all views
SELECT * FROM LowStockAlert;
SELECT * FROM Catalog;