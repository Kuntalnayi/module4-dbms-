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


-- Lab 5.13: Insert book (T-SQL style block)
BEGIN
    INSERT INTO books (book_id, title, author, publisher, year_of_publication, price, genre)
    VALUES (9, 'Python Programming', 'Guido Van Rossum', 'OReilly', 2020, 70, 'Programming');

    PRINT 'Book Inserted Successfully';
END;


-- Lab 5.14: Count books
DECLARE @TotalBooks INT;

SELECT @TotalBooks = COUNT(*) FROM books;

PRINT 'Total Books: ' + CAST(@TotalBooks AS VARCHAR);


-- Lab 5.15: Variables
DECLARE @BookID INT, @Price DECIMAL(10,2);

SET @BookID = 2;
SELECT @Price = price FROM books WHERE book_id = @BookID;

PRINT 'Book ID: ' + CAST(@BookID AS VARCHAR) + ' Price: ' + CAST(@Price AS VARCHAR);


-- Lab 5.16: Constants (use variables in T-SQL)
DECLARE @DiscountRate DECIMAL(5,2) = 0.10;
DECLARE @OriginalPrice DECIMAL(10,2);

SELECT @OriginalPrice = price FROM books WHERE book_id = 1;

PRINT 'Original Price: ' + CAST(@OriginalPrice AS VARCHAR);
PRINT 'Discounted Price: ' + CAST(@OriginalPrice - (@OriginalPrice * @DiscountRate) AS VARCHAR);


-- Lab 5.17: IF-ELSE
DECLARE @BookPrice DECIMAL(10,2);

SELECT @BookPrice = price FROM books WHERE book_id = 2;

IF @BookPrice > 100
    PRINT 'Book price is above $100';
ELSE
    PRINT 'Book price is $100 or below';


-- Lab 5.18: Loop through books
DECLARE @BookCount INT, @Counter INT = 1;

SELECT @BookCount = COUNT(*) FROM books;

WHILE @Counter <= @BookCount
BEGIN
    SELECT book_id, title, author FROM (
        SELECT ROW_NUMBER() OVER (ORDER BY book_id) AS RowNum, * FROM books
    ) AS t WHERE RowNum = @Counter;

    SET @Counter = @Counter + 1;
END;


-- Lab 5.19: Cursor example
DECLARE member_cursor CURSOR FOR
SELECT member_id, member_name, email FROM members_backup;

DECLARE @MemberID INT, @Name VARCHAR(100), @Email VARCHAR(100);

OPEN member_cursor;
FETCH NEXT FROM member_cursor INTO @MemberID, @Name, @Email;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'Member: ' + CAST(@MemberID AS VARCHAR) + ' - ' + @Name + ' - ' + @Email;
    FETCH NEXT FROM member_cursor INTO @MemberID, @Name, @Email;
END;

CLOSE member_cursor;
DEALLOCATE member_cursor;


-- Lab 5.20: Books by author (e.g., Elmasri)
DECLARE book_cursor CURSOR FOR
SELECT title FROM books WHERE author = 'Elmasri';

DECLARE @Title VARCHAR(100);

OPEN book_cursor;
FETCH NEXT FROM book_cursor INTO @Title;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT 'Book Title: ' + @Title;
    FETCH NEXT FROM book_cursor INTO @Title;
END;

CLOSE book_cursor;
DEALLOCATE book_cursor;


-- Lab 5.21: Savepoint transaction
BEGIN TRANSACTION;

INSERT INTO members_backup VALUES (10, 'Neha', '2023-05-10', 'neha@gmail.com');

SAVE TRANSACTION Save1;

UPDATE members_backup SET member_name = 'Neha Sharma' WHERE member_id = 10;

ROLLBACK TRANSACTION Save1;  -- undo update, keep insert

COMMIT;


-- Lab 5.22: Commit + rollback
BEGIN TRANSACTION;

INSERT INTO books VALUES (11, 'Big Data', 'Foster Provost', 'OReilly', 2019, 99, 'Data');

SAVE TRANSACTION Save2;

UPDATE books SET price = 120 WHERE book_id = 11;

COMMIT;  -- save insert + update

BEGIN TRANSACTION;
DELETE FROM books WHERE book_id = 11;

ROLLBACK;  -- undo delete

