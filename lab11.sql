-- Lab 5.6: Savepoint
BEGIN TRANSACTION;

SAVE TRANSACTION BeforeUpdate;

UPDATE members_backup
SET member_name = 'Ravi Kumar'
WHERE member_id = 1;

ROLLBACK TRANSACTION BeforeUpdate;  -- undo update

COMMIT;
-- Lab 5.7: Inner Join books & authors
SELECT b.title, a.first_name, a.last_name
FROM books b
INNER JOIN authors a ON b.author = a.first_name + ' ' + a.last_name;

-- Lab 5.8: Full Outer Join
SELECT b.title, a.first_name, a.last_name
FROM books b
FULL OUTER JOIN authors a 
ON b.author = a.first_name + ' ' + a.last_name;

-- Lab 5.9: Books view
CREATE VIEW vw_books AS
SELECT title, author, price
FROM books;

SELECT * FROM vw_books;


-- Lab 5.10: Members view
CREATE VIEW vw_old_members AS
SELECT * FROM members_backup
WHERE date_of_membership < '2020-01-01';

SELECT * FROM vw_old_members;


-- Lab 5.11: Add last_modified column
ALTER TABLE books ADD last_modified DATETIME;

-- Trigger
CREATE TRIGGER trg_BooksUpdate
ON books
AFTER UPDATE
AS
BEGIN
    UPDATE books
    SET last_modified = GETDATE()
    WHERE book_id IN (SELECT book_id FROM inserted);
END;

-- Lab 5.12: Log trigger
CREATE TABLE log_changes (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    action VARCHAR(50),
    book_id INT,
    log_date DATETIME DEFAULT GETDATE()
);

CREATE TRIGGER trg_BooksDelete
ON books
AFTER DELETE
AS
BEGIN
    INSERT INTO log_changes (action, book_id)
    SELECT 'DELETE', book_id FROM deleted;
END;

