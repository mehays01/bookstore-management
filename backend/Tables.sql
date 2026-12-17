DROP DATABASE IF EXISTS BMS;
CREATE DATABASE BMS;
USE BMS;

# tables
CREATE TABLE Publishers(
	pid INTEGER PRIMARY KEY AUTO_INCREMENT,
    name TEXT NOT NULL, 
    website TEXT
);

CREATE TABLE Authors(
	aid INTEGER PRIMARY KEY AUTO_INCREMENT,
    name CHAR(100) NOT NULL,
    publisherid INTEGER NOT NULL,
    FOREIGN KEY (publisherid) REFERENCES Publishers(pid)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Books(
	bookid INTEGER PRIMARY KEY AUTO_INCREMENT,
    title TEXT NOT NULL,
    genre CHAR(100),
    year INTEGER NOT NULL CHECK(year BETWEEN 1700 AND 2100),
    price REAL NOT NULL CHECK(price > 0),
    quantity INTEGER NOT NULL CHECK(quantity >= 0),
    publisherid INTEGER NOT NULL,
    authorid INTEGER NOT NULL,
    FOREIGN KEY (publisherid) REFERENCES Publishers(pid)
		ON UPDATE CASCADE 
        ON DELETE RESTRICT,
    FOREIGN KEY (authorid) REFERENCES Authors(aid)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Customers(
	username CHAR(100) PRIMARY KEY UNIQUE,
    phone CHAR(11) UNIQUE NOT NULL,
    email CHAR(100) UNIQUE NOT NULL,
    address TEXT NOT NULL
);

CREATE TABLE Orders(
	orderid INTEGER PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    price REAL NOT NULL,
    status CHAR(100) NOT NULL 
		DEFAULT 'Pending'
        CHECK(status IN ('Pending', 'Shipped', 'Delivered', 'Cancelled')),
    shippingaddress TEXT NOT NULL,
    username CHAR(100) NOT NULL, 
    FOREIGN KEY (username) REFERENCES Customers(username)
		ON UPDATE CASCADE 
        ON DELETE RESTRICT
);

CREATE TABLE Contains(
	orderid INTEGER NOT NULL,
    bookid INTEGER NOT NULL,
    price REAL NOT NULL CHECK(price > 0),
    PRIMARY KEY (orderid, bookid),
    FOREIGN KEY (orderid) REFERENCES Orders(orderid)
		ON DELETE CASCADE,
	FOREIGN KEY (bookid) REFERENCES Books(bookid)
		ON DELETE CASCADE
);

# data insertion
INSERT INTO Publishers (name, website) VALUES ('Penguin Random House', 'https://penguinrandomhouse.com');
INSERT INTO Publishers (name, website) VALUES ('Harper Collins', 'https://harpercollins.com');
INSERT INTO Publishers (name, website) VALUES ('Oxford University Press','https://oup.com');
INSERT INTO Publishers (name, website) VALUES ('Tor Books' ,'https://torbooks.com');

INSERT INTO Authors (name, publisherid) VALUES ('Stephen King', 2);
INSERT INTO Authors (name, publisherid) VALUES ('Jane Austen', 1);
INSERT INTO Authors (name, publisherid) VALUES ('John Grisham', 3);
INSERT INTO Authors (name, publisherid) VALUES ('Ray Bradbury', 4);
INSERT INTO Authors (name, publisherid) VALUES ('Charles Dickens', 1);
INSERT INTO Authors (name, publisherid) VALUES ('Jennifer Lynn Barnes', 2);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Doctor Sleep', 'Thriller', 2013, 23.00, 4, 2, 1);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Finder''s Keepers', 'Thriller', 2015, 45.00, 9, 2, 1);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('If It Bleeds', 'Fiction', 2020, 57.45, 3, 2, 1);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Black House', 'Mystery', 2001, 23.00, 6, 2, 1);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('IT', 'Fiction', 1986, 30.00, 7, 2, 1);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Pet Semetary', 'Fiction', 1983, 30.00, 4, 2, 1);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Sense and Sensibility', 'Fiction', 1811, 45.00, 8, 1, 2);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Pride and Prejudice', 'Fiction', 1813, 45.00, 3, 1, 2);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Emma', 'Fiction', 1815, 30.00, 7, 1, 2);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Northanger Abbey', 'Fiction', 1817, 50.98, 5, 1, 2);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Widow', 'Fiction', 2025, 45.50, 3, 3, 3);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Framed', 'Nonfiction', 2024, 34.98, 4, 3, 3);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Judge''s List', 'Fiction', 2021, 30.00, 4, 3, 3);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Litigators', 'Fiction', 2011, 28.90, 7, 3, 3);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Pelican Brief', 'Thriller', 1992, 25.00, 12, 3, 3);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('A Graveyard for Lunatics', 'Thriller', 1990, 24.00, 13, 4, 4);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Fahrenheit 451', 'Science Fiction', 1953, 46.00, 2, 4, 4);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('A Christmas Carol', 'Fiction', 1843, 60.00, 4, 1, 5);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('David Copperfield', 'Fiction', 1995, 40.00, 9, 1, 5);

INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Inheritance Games', 'Young Adult', 2020, 30.00, 1, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Hawthorne Legacy', 'Young Adult', 2021, 30.00, 3, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Final Gambit', 'Young Adult', 2022, 30.00, 5, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Brothers Hawthorne', 'Young Adult', 2023, 30.00, 5, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Games Untold', 'Young Adult', 2024, 30.00, 1, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Same Backwards as Forwards', 'Young Adult', 2025, 30.00, 7, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Naturals', 'Young Adult', 2013, 20.00, 6, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Killer Instinct', 'Young Adult', 2014, 20.00, 4, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Little White Lies', 'Young Adult', 2018, 26.00, 3, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('The Grandest Game', 'Young Adult', 2024, 30.00, 5, 2, 6);
INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid) VALUES ('Glorius Rivals', 'Young Adult', 2025, 30.00, 3, 2, 6);

# ai was used to generate random customer information
INSERT INTO Customers VALUES ('jsmith', '12345678901', 'jsmith@email.com', '123 Elm St, Orlando, FL');
INSERT INTO Customers VALUES ('amartinez', '12345678902', 'amartinez@email.com', '456 Oak Ave, Miami, FL');
INSERT INTO Customers VALUES ('cchen', '12345678903', 'cchen@email.com', '789 Pine Rd, Tampa, FL');
INSERT INTO Customers VALUES ('dkim', '12345678904', 'dkim@email.com', '321 Maple Dr, Jacksonville, FL');
INSERT INTO Customers VALUES ('lnguyen', '12345678905', 'lnguyen@email.com', '654 Cedar Blvd, Tallahassee, FL');

INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-01-10', 68.00, 'Delivered', '123 Elm St, Orlando, FL', 'jsmith');
INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-02-14', 75.50, 'Shipped',   '456 Oak Ave, Miami, FL', 'amartinez');
INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-03-05', 46.00, 'Pending',   '789 Pine Rd, Tampa, FL', 'cchen');
INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-03-20', 30.00, 'Cancelled', '321 Maple Dr, Jacksonville, FL', 'dkim');
INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-04-01', 90.98, 'Pending',   '654 Cedar Blvd, Tallahassee, FL', 'lnguyen');
INSERT INTO Orders (date, price, status, shippingaddress, username) VALUES ('2026-04-08', 60.00, 'Shipped',   '123 Elm St, Orlando, FL', 'jsmith');

INSERT INTO Contains VALUES (1, 5, 30.00); 
INSERT INTO Contains VALUES (1, 1, 23.00); 
INSERT INTO Contains VALUES (1, 15, 25.00);  
INSERT INTO Contains VALUES (2, 10, 50.98); 
INSERT INTO Contains VALUES (2, 11, 45.50); 
INSERT INTO Contains VALUES (3, 17, 46.00); 
INSERT INTO Contains VALUES (4, 20, 30.00); 
INSERT INTO Contains VALUES (5, 18, 60.00); 
INSERT INTO Contains VALUES (5, 28, 26.00);  
INSERT INTO Contains VALUES (6, 18, 60.00);