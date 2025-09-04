-- Lab 5.1: Grant SELECT to librarian
CREATE LOGIN librarian WITH PASSWORD = 'Lib@123';
CREATE USER librarian FOR LOGIN librarian;

GRANT SELECT ON books TO librarian;
 
 -- Lab 5.2: Grant permissions to admin
CREATE LOGIN admin WITH PASSWORD = 'Admin@123';
CREATE USER admin FOR LOGIN admin;

GRANT INSERT, UPDATE ON members_backup TO admin;

-- Lab 5.3: Revoke insert
REVOKE INSERT ON books FROM librarian;

-- Lab 5.4: Revoke all
REVOKE ALL PRIVILEGES ON members_backup FROM admin;


-- Lab 5.5: COMMIT & ROLLBACK
BEGIN TRANSACTION;

INSERT INTO books VALUES (6, 'AI Basics', 'Andrew Ng', 'Stanford', 2022, 95, 'AI');
INSERT INTO books VALUES (7, 'Data Mining', 'Han & Kamber', 'Morgan Kaufmann', 2017, 85, 'Data Science');

COMMIT; -- save

BEGIN TRANSACTION;
INSERT INTO books VALUES (8, 'Cloud Computing', 'Rajkumar Buyya', 'Elsevier', 2016, 110, 'Cloud');

ROLLBACK; -- undo

SELECT * FROM books;


