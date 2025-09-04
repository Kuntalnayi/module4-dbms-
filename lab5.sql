-- Lab 2.9: Insert + COMMIT
BEGIN TRANSACTION;

INSERT INTO courses (course_name, course_duration) VALUES
('History', '4 Months'),
('English', '5 Months');

COMMIT;  -- Save changes
 
 -- Lab 2.10: Insert + ROLLBACK
BEGIN TRANSACTION;

INSERT INTO courses (course_name, course_duration) VALUES
('Biology', '8 Months'),
('Chemistry', '10 Months');

ROLLBACK;  -- Undo insertion

-- Verify rollback
SELECT * FROM courses;


-- Lab 2.11: SAVEPOINT usage
BEGIN TRANSACTION;

SAVE TRANSACTION BeforeUpdate;

UPDATE courses
SET course_duration = '2 Years'
WHERE course_id = 2;  -- Updating Science

-- Rollback only to savepoint
ROLLBACK TRANSACTION BeforeUpdate;

COMMIT;  -- Finalize changes


