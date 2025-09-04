-- Lab 4.7: Authors table
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO authors VALUES
(1, 'Ramez', 'Elmasri', 'USA'),
(2, 'Abraham', 'Silberschatz', 'USA'),
(3, 'Brian', 'Kernighan', 'USA');


-- Lab 4.8: Publishers table
CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(100),
    contact_number VARCHAR(15) UNIQUE,
    address VARCHAR(200)
);

INSERT INTO publishers VALUES
(1, 'Pearson', '9998887771', 'New York'),
(2, 'Wiley', '8887776665', 'Chicago'),
(3, 'Oracle Press', '7776665553', 'California');


-- Lab 4.9: Add genre
ALTER TABLE books ADD genre VARCHAR(50);

UPDATE books SET genre = 'Computer Science' WHERE book_id = 1;
UPDATE books SET genre = 'Operating System' WHERE book_id = 2;
UPDATE books SET genre = 'Programming' WHERE book_id = 3;
UPDATE books SET genre = 'Java' WHERE book_id = 4;
UPDATE books SET genre = 'AI/ML' WHERE book_id = 5;


-- Lab 4.10: Modify email length
ALTER TABLE members
ALTER COLUMN email VARCHAR(100);

-- Lab 4.11: Drop publishers
DROP TABLE publishers;


-- Lab 4.12: Backup and drop
SELECT * INTO members_backup FROM members;

DROP TABLE members;

-- Verify backup
SELECT * FROM members_backup;


-- Lab 4.13: Insert authors
INSERT INTO authors VALUES
(4, 'Tom', 'Mitchell', 'USA'),
(5, 'James', 'Gosling', 'Canada'),
(6, 'Mark', 'Anderson', 'UK');

-- Update last name
UPDATE authors
SET last_name = 'Gosling-Smith'
WHERE author_id = 5;


-- Lab 4.14: Delete expensive books
DELETE FROM books
WHERE price > 100;


-- Lab 4.15: Update book year
UPDATE books
SET year_of_publication = 2020
WHERE book_id = 3;


-- Lab 4.16: Price increase
UPDATE books
SET price = price * 1.10
WHERE year_of_publication < 2015;

-- Lab 4.17: Delete old members
DELETE FROM members_backup
WHERE date_of_membership < '2020-01-01';
 

 -- Lab 4.18: Delete NULL authors
DELETE FROM books
WHERE author IS NULL;

-- Lab 4.19: Price range
SELECT * FROM books
WHERE price BETWEEN 50 AND 100;

-- Lab 4.20: Top 3 books
SELECT TOP 3 * FROM books
ORDER BY author ASC;
