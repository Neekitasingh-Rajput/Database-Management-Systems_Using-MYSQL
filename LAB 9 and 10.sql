#LAB 9 AND 10

CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(50),
    genre VARCHAR(30),
    published_date DATE,
    rating DECIMAL(2,1) CHECK(rating BETWEEN 0 AND 10)
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL,
    country VARCHAR(50) DEFAULT 'Unknown'
);

CREATE TABLE BorrowHistory (
    borrow_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    duration_days INT CHECK(duration_days > 0),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', '1988-04-01', 8.5),
(2, '1984', 'George Orwell', 'Dystopian', '1949-06-08', 9.0),
(3, 'To Kill a Mockingbird', 'Harper Lee', 'Classic', '1960-07-11', 8.9),
(4, 'Sapiens', 'Yuval Noah Harari', 'History', '2011-01-01', 9.2),
(5, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', '1937-09-21', 8.8);

INSERT INTO Members VALUES
(101, 'Aarav', '2023-01-10', 'India'),
(102, 'Emma', '2022-05-12', 'USA'),
(103, 'Kira', '2024-02-15', 'UK'),
(104, 'Neha', '2023-09-20', 'India');

INSERT INTO BorrowHistory VALUES
(1001, 101, 1, '2024-12-10', '2024-12-20', 10),
(1002, 101, 2, '2025-01-05', '2025-01-15', 10),
(1003, 102, 3, '2025-02-01', '2025-02-12', 11),
(1004, 103, 5, '2025-02-25', '2025-03-05', 8),
(1005, 101, 4, '2025-03-01', '2025-03-10', 9);


-- 1.Create View (Virtual Table)

CREATE VIEW v_member_borrow AS
SELECT m.member_id, m.name AS member_name, b.title AS book_title,
       b.rating, br.borrow_date, br.duration_days
FROM BorrowHistory br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id;

SELECT * FROM v_member_borrow;

-- 2.String Functions on View

-- a. Show book titles in uppercase with member name
SELECT UPPER(book_title) AS book_upper, member_name
FROM v_member_borrow;

-- b. Show length of each book title
SELECT member_name, book_title, LENGTH(book_title) AS title_length
FROM v_member_borrow;


-- 3.Numeric Functions on View

-- a. Show floored and ceiled ratings
SELECT book_title, 
rating, FLOOR(rating) AS rating_floor, 
CEIL(rating) AS rating_ceil
FROM v_member_borrow;

-- b. Show average borrow duration per member
SELECT member_name, 
ROUND(AVG(duration_days), 2) AS avg_borrow_duration
FROM v_member_borrow
GROUP BY member_name;


-- 4.Date/Time Functions on View

-- a. Show borrow date and day of week
SELECT member_name, book_title, borrow_date, 
DAYNAME(borrow_date) AS day_of_week
FROM v_member_borrow;

-- b. Days since last borrow of each book
SELECT book_title, 
DATEDIFF(CURRENT_DATE, MAX(borrow_date)) AS days_since_last_borrow
FROM v_member_borrow
GROUP BY book_title;


-- 5. Nested Queries on Base Tables

-- a. Members who borrowed books with rating > average rating
SELECT DISTINCT m.name
FROM Members m
JOIN BorrowHistory br ON m.member_id = br.member_id
JOIN Books b ON br.book_id = b.book_id
WHERE b.rating > (SELECT AVG(rating) FROM Books);

-- b. Books borrowed only by Indian members
SELECT title 
FROM Books
WHERE book_id IN (
    SELECT br.book_id
    FROM BorrowHistory br
    JOIN Members m ON br.member_id = m.member_id
    WHERE m.country = 'India'
);

-- c. Members who borrowed more than 1 distinct book
SELECT name
FROM Members
WHERE member_id IN (
    SELECT member_id 
    FROM BorrowHistory
    GROUP BY member_id
    HAVING COUNT(DISTINCT book_id) > 1
);

Drop database librarydb;
