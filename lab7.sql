-- Lab 4.1: Create library_db and books
CREATE DATABASE library_db;
USE library_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    publisher VARCHAR(100),
    year_of_publication INT,
    price DECIMAL(10,2)
);

INSERT INTO books VALUES
(1, 'Database Systems', 'Elmasri', 'Pearson', 2019, 80.00),
(2, 'Operating System Concepts', 'Silberschatz', 'Wiley', 2015, 120.00),
(3, 'C Programming', 'Kernighan', 'PHI', 2010, 50.00),
(4, 'Java Programming', 'James Gosling', 'Oracle Press', 2021, 90.00),
(5, 'Machine Learning', 'Tom Mitchell', 'McGraw Hill', 2018, 150.00);

SELECT * FROM books;

