-- Lab 2.1: Insert records into courses
USE school_db;  -- (we already created courses table earlier)

INSERT INTO courses (course_name, course_duration) VALUES
('Mathematics', '6 Months'),
('Science', '1 Year'),
('Computer Science', '3 Months');

-- Verify insertion
SELECT * FROM courses;
-- Lab 2.2: Update a course duration
UPDATE courses
SET course_duration = '9 Months'
WHERE course_id = 1;   -- Updating Mathematics


-- Lab 2.3: Delete a course
DELETE FROM courses
WHERE course_id = 3;   -- Deletes Computer Science


-- Lab 2.4: Select all courses
SELECT * FROM courses;

-- Lab 2.5: Order by descending
SELECT * FROM courses
ORDER BY course_duration DESC;


-- Lab 2.6: Top 2 courses
SELECT TOP 2 * FROM courses
ORDER BY course_duration DESC;


