-- Lab 4.2: Create members
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    date_of_membership DATE,
    email VARCHAR(100)
);

INSERT INTO members VALUES
(1, 'Ravi', '2019-06-15', 'ravi@gmail.com'),
(2, 'Sneha', '2021-01-20', 'sneha@yahoo.com'),
(3, 'Arjun', '2022-03-05', 'arjun@outlook.com'),
(4, 'Meera', '2018-11-11', 'meera@gmail.com'),
(5, 'Karan', '2020-09-25', 'karan@gmail.com');

SELECT * FROM members;

-- Lab 4.3: Members joined before 2022
SELECT * FROM members
WHERE date_of_membership < '2022-01-01'
ORDER BY date_of_membership ASC;


-- Lab 4.4: Books by author (Elmasri example)
SELECT title, year_of_publication
FROM books
WHERE author = 'Elmasri'
ORDER BY year_of_publication DESC;

-- Lab 4.5: CHECK constraint
ALTER TABLE books
ADD CONSTRAINT chk_price CHECK (price > 0);

-- Lab 4.6: UNIQUE email constraint
ALTER TABLE members
ADD CONSTRAINT uq_email UNIQUE (email);

