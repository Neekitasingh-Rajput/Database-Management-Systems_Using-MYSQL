#LAB 8

#Question 1
-- 1. Create Tables

CREATE DATABASE Bookstore;
USE Bookstore;

CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(8,2),
    pub_year INT,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES Genres(genre_id)
);

-- 2. Insert Sample Data

INSERT INTO Authors VALUES
(1, 'Jane Austen', 'jane.austen@mail.com'),
(2, 'George Orwell', 'george.orwell@mail.com'),
(3, 'J.K. Rowling', 'jk.rowling@mail.com'),
(4, 'Mark Twain', 'mark.twain@mail.com'),
(5, 'Leo Tolstoy', 'leo.tolstoy@mail.com');

INSERT INTO Genres VALUES
(1, 'Classic'),
(2, 'Fantasy'),
(3, 'Historical'),
(4, 'Satire'),
(5, 'Science Fiction');

INSERT INTO Books VALUES
(101, 'Pride and Prejudice', 12.99, 1813, 1, 1),
(102, '1984', 9.99, 1949, 2, 5),
(103, 'Harry Potter and the Philosopher''s Stone', 15.50, 1997, 3, 2),
(104, 'Adventures of Huckleberry Finn', 8.75, 1884, 4, 4),
(105, 'War and Peace', 20.00, 1869, 5, 3);

-- 3. Retrieve all books where title contains the word 'pride'
SELECT * 
FROM Books
WHERE title LIKE '%pride%';

-- 4. List all books ordered by publication year (oldest first)
SELECT * 
FROM Books
ORDER BY pub_year ASC;

-- 5. Count how many books each author has written
SELECT a.name, COUNT(b.book_id) AS total_books
FROM Authors a
LEFT JOIN Books b ON a.author_id = b.author_id
GROUP BY a.name;


#Question 2
-- 1. Create the table

CREATE DATABASE Fitness_App;
USE fitness_App;

CREATE TABLE WorkoutLogs (
    logId INT PRIMARY KEY,
    userName VARCHAR(100) NOT NULL,
    exerciseType VARCHAR(50) NOT NULL,
    duration INT, -- in minutes
    calories INT,
    logDate DATE
);

-- 2. Insert sample data
INSERT INTO WorkoutLogs VALUES
(1, 'Aarav', 'Cardio', 30, 250, '2025-08-20'),
(2, 'Kira', 'Cycling', 45, 400, '2025-08-21'),
(3, 'Rohan', 'Yoga', 60, 200, '2025-08-22'),
(4, 'Meera', 'CrossFit', 50, 450, '2025-08-23'),
(5, 'Aarav', 'Strength', 40, 300, '2025-08-24');

-- 3. Find all exercise logs where exercise type starts with 'C'
SELECT * 
FROM WorkoutLogs
WHERE exerciseType LIKE 'C%';

-- 4. Show all logs ordered by calories burned (highest first)
SELECT * 
FROM WorkoutLogs
ORDER BY calories DESC;

-- 5. Show average calories burned per exercise type
SELECT exerciseType, AVG(calories) AS avg_calories
FROM WorkoutLogs
GROUP BY exerciseType;

DROP DATABASE Bookstore;
DROP DATABASE Fitness_App;
