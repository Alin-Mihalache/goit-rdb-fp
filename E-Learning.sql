-- -----------------------------------------TABLES-------------------------------------------
-- 1. Users
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(64) NULL,
    status ENUM('student', 'instructor', 'admin'),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Courses
CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_title VARCHAR(255) NOT NULL UNIQUE,
    instructor_id INT NOT NULL,
    description TEXT,
    price DECIMAL(6,2) DEFAULT 0.00,
    is_free BOOLEAN GENERATED ALWAYS AS (price = 0.00) STORED,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	published_at TIMESTAMP NULL,
    FOREIGN KEY (instructor_id) REFERENCES users(user_id)
);

-- 3. Enrollment
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT UNIQUE,
    course_id INT NOT NULL,
    user_id INT NOT NULL,
    enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	completed_at TIMESTAMP NULL,
    status ENUM('enrolled','completed','cancelled') NOT NULL DEFAULT 'enrolled',
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 4. Lessons
CREATE TABLE lessons (
	lesson_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    position INT NOT NULL,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 5. Quizzes
CREATE TABLE quizzes (
    quiz_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    max_score INT NOT NULL DEFAULT 100,
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 6. Questions
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id INT NOT NULL,
    question_text TEXT NOT NULL,
    question_type ENUM('single','multiple','text') NOT NULL DEFAULT 'single',
	points INT NOT NULL DEFAULT 1,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(quiz_id)
);

-- 7. Answers
CREATE TABLE answers (
    answer_id INT PRIMARY KEY AUTO_INCREMENT,
    question_id INT NOT NULL,
    answer_text TEXT NOT NULL,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE ,
    FOREIGN KEY (question_id) REFERENCES questions(question_id)
);

-- 8. Submissions
CREATE TABLE submissions (
	submission_id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id INT NOT NULL,
    user_id INT NOT NULL,
    score DECIMAL(5,2) CHECK (score >= 0 AND score <= 100),
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(quiz_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 9. Certificates
CREATE TABLE certificates (
    certificate_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
	grade ENUM('A+', 'A', 'B+', 'B', 'C', 'D', 'F', 'Pass', 'Fail') NOT NULL,
    issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 10. Payments
CREATE TABLE payments ( 
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    amount DECIMAL(6,2) NOT NULL CHECK (amount > 0),
    currency ENUM('USD','GBP','EUR') NOT NULL DEFAULT 'EUR',
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);



-- -----------------------------------------INSERTS-------------------------------------------

INSERT INTO users(user_name, email, country, status, is_active) VALUES
('Alexander Andersen','alexander.andersen@example.com','Norway', 'admin', '1'),
('Razvan Paraschiva','razvan.paraschiva@example.com','United Kingdom', 'admin', '1'),
('Diana Vasilescu','diana.vasilescu3@example.com','Spain', 'instructor', '1'),
('Cristian Dinu','cristian.dinu4@example.com','France', 'student', '1'),
('Bianca Andersen','bianca.andersen5@example.com','Norway', 'student', '0'),
('Gabriela Georgescu','gabriela.georgescu6@example.com','Spain', 'student', '1'),
('Alex Nistor','alex.nistor7@example.com','Romania', 'instructor', '1'),
('Nadia Georgescu','nadia.georgescu8@example.com','France', 'student', '1'),
('Ioana Anescu','ioana.andersen9@example.com','Romania', 'student', '0'),
('Nadia Petrescu','nadia.petrescu10@example.com','Germany', 'student', '1'),
('Emil Georgescu','emil.georgescu11@example.com','Germany', 'student', '1'),
('Diana Popescu','diana.popescu12@example.com','France', 'student', '1'),
('Diana Petrescu','diana.petrescu13@example.com','Germany', 'student', '1'),
('Ioana Andersen','ioana.andersen14@example.com','France', 'student', '1'),
('Diana Stoica','diana.stoica15@example.com','Norway', 'student', '1');

INSERT INTO courses (course_title, instructor_id, description, price, published_at) VALUES
('Python Programming for Beginners', 3, 'Learn Python from scratch with hands-on examples and projects.', 49.99, '2025-01-15 10:00:00'),
('Web Development with HTML, CSS, and JavaScript', 7, 'Master front-end web development technologies and build interactive websites.', 59.99, '2025-02-01 09:30:00'),
('Data Analysis with SQL', 3, 'Learn how to query, clean, and analyze data using SQL in real-world scenarios.', 39.99, '2025-02-15 14:00:00');

INSERT INTO lessons (course_id, title, content, position) VALUES
-- Python Programming for Beginners
(1, 'Introduction to Python', 'Overview of Python and setting up the environment.', 1),
(1, 'Variables and Data Types', 'Learn about variables, strings, integers, floats, and booleans.', 2),
(1, 'Control Flow', 'If statements, loops, and logical operators in Python.', 3),

-- Web Development with HTML, CSS, and JavaScript
(2, 'HTML Basics', 'Introduction to HTML structure, tags, and attributes.', 1),
(2, 'CSS Styling', 'How to style web pages with CSS selectors, colors, and layouts.', 2),
(2, 'JavaScript Essentials', 'Introduction to JavaScript syntax and basic DOM manipulation.', 3),

-- Data Analysis with SQL
(3, 'SQL Basics', 'Understanding databases, tables, and SELECT statements.', 1),
(3, 'Filtering and Sorting Data', 'Using WHERE, ORDER BY, and LIMIT clauses in SQL.', 2),
(3, 'Aggregations and Grouping', 'COUNT, SUM, AVG, GROUP BY, and HAVING clauses.', 3);

INSERT INTO quizzes (course_id, title, max_score) VALUES
-- Python Programming for Beginners
(1, 'Quiz: Introduction to Python', 100),
(1, 'Quiz: Variables and Data Types', 100),
(1, 'Quiz: Control Flow', 100),

-- Web Development with HTML, CSS, and JavaScript
(2, 'Quiz: HTML Basics', 100),
(2, 'Quiz: CSS Styling', 100),
(2, 'Quiz: JavaScript Essentials', 100),

-- Data Analysis with SQL
(3, 'Quiz: SQL Basics', 100),
(3, 'Quiz: Filtering and Sorting Data', 100),
(3, 'Quiz: Aggregations and Grouping', 100);

INSERT INTO questions (quiz_id, question_text, question_type, points) VALUES
-- Python Programming for Beginners (Quiz IDs 1-3)
(1, 'What is Python primarily used for?', 'single', 2),
(1, 'Name two Python data types.', 'text', 3),
(1, 'Which of these are Python control flow statements? (Select all that apply)', 'multiple', 3),

(2, 'What data type would you use to store whole numbers?', 'single', 2),
(2, 'Which of these are mutable data types? (Select all that apply)', 'multiple', 3),
(2, 'Explain the difference between a list and a tuple.', 'text', 3),

(3, 'What keyword is used for loops in Python?', 'single', 2),
(3, 'Which statements help in decision making? (Select all that apply)', 'multiple', 3),
(3, 'Describe how an if-else statement works.', 'text', 3),

-- Web Development with HTML, CSS, and JavaScript (Quiz IDs 4-6)
(4, 'What does HTML stand for?', 'single', 2),
(4, 'Name two HTML tags for creating lists.', 'text', 3),
(4, 'Which tags are used to add images and links? (Select all that apply)', 'multiple', 3),

(5, 'What property changes the background color in CSS?', 'single', 2),
(5, 'List three CSS selectors.', 'text', 3),
(5, 'Which CSS properties control layout? (Select all that apply)', 'multiple', 3),

(6, 'What is the syntax for defining a function in JavaScript?', 'single', 2),
(6, 'Explain event handling in JavaScript.', 'text', 3),
(6, 'Which of these are JavaScript data types? (Select all that apply)', 'multiple', 3),

-- Data Analysis with SQL (Quiz IDs 7-9)
(7, 'What does SQL stand for?', 'single', 2),
(7, 'Name three common SQL commands.', 'text', 3),
(7, 'Which commands are used to modify data? (Select all that apply)', 'multiple', 3),

(8, 'How do you filter records in SQL?', 'single', 2),
(8, 'Explain the purpose of the ORDER BY clause.', 'text', 3),
(8, 'Which SQL clauses control the order and limit results? (Select all that apply)', 'multiple', 3),

(9, 'What function calculates the average value in SQL?', 'single', 2),
(9, 'Describe how GROUP BY works.', 'text', 3),
(9, 'Which functions are aggregate functions? (Select all that apply)', 'multiple', 3);

INSERT INTO answers (question_id, answer_text, is_correct) VALUES
-- Question 1 (single): What is Python primarily used for?
(1, 'Web development', FALSE),
(1, 'Data analysis', TRUE),
(1, 'Mobile apps', FALSE),
(1, 'Game development', FALSE),

-- Question 2 (text): Name two Python data types.
(2, 'Integer and String', TRUE),

-- Question 3 (multiple): Which of these are Python control flow statements? (Select all that apply)
(3, 'if', TRUE),
(3, 'for', TRUE),
(3, 'while', TRUE),
(3, 'print', FALSE),

-- Question 4 (single): What data type would you use to store whole numbers?
(4, 'String', FALSE),
(4, 'Integer', TRUE),
(4, 'Float', FALSE),
(4, 'Boolean', FALSE),

-- Question 5 (multiple): Which of these are mutable data types? (Select all that apply)
(5, 'List', TRUE),
(5, 'Tuple', FALSE),
(5, 'Dictionary', TRUE),
(5, 'String', FALSE),

-- Question 6 (text): Explain the difference between a list and a tuple.
(6, 'Lists are mutable, tuples are immutable.', TRUE),

-- Question 7 (single): What keyword is used for loops in Python?
(7, 'loop', FALSE),
(7, 'while', TRUE),
(7, 'repeat', FALSE),
(7, 'for', TRUE),

-- Question 8 (multiple): Which statements help in decision making? (Select all that apply)
(8, 'if', TRUE),
(8, 'else', TRUE),
(8, 'elif', TRUE),
(8, 'print', FALSE),

-- Question 9 (text): Describe how an if-else statement works.
(9, 'It executes code based on whether a condition is true or false.', TRUE),

-- Question 10 (single): What does HTML stand for?
(10, 'HyperText Markup Language', TRUE),
(10, 'HighText Machine Language', FALSE),
(10, 'Hyperlinks and Text Markup Language', FALSE),
(10, 'Home Tool Markup Language', FALSE),

-- Question 11 (text): Name two HTML tags for creating lists.
(11, '<ul> and <ol>', TRUE),

-- Question 12 (multiple): Which tags are used to add images and links? (Select all that apply)
(12, '<img>', TRUE),
(12, '<a>', TRUE),
(12, '<div>', FALSE),
(12, '<span>', FALSE),

-- Question 13 (single): What property changes the background color in CSS?
(13, 'color', FALSE),
(13, 'background-color', TRUE),
(13, 'font-size', FALSE),
(13, 'margin', FALSE),

-- Question 14 (text): List three CSS selectors.
(14, '.class, #id, element', TRUE),

-- Question 15 (multiple): Which CSS properties control layout? (Select all that apply)
(15, 'display', TRUE),
(15, 'position', TRUE),
(15, 'padding', FALSE),
(15, 'margin', FALSE),

-- Question 16 (single): What is the syntax for defining a function in JavaScript?
(16, 'function myFunction() {}', TRUE),
(16, 'def myFunction() {}', FALSE),
(16, 'func myFunction() {}', FALSE),
(16, 'function:myFunction() {}', FALSE),

-- Question 17 (text): Explain event handling in JavaScript.
(17, 'It allows executing code in response to user actions like clicks or key presses.', TRUE),

-- Question 18 (multiple): Which of these are JavaScript data types? (Select all that apply)
(18, 'String', TRUE),
(18, 'Boolean', TRUE),
(18, 'Integer', FALSE),
(18, 'Number', TRUE),

-- Question 19 (single): What does SQL stand for?
(19, 'Structured Query Language', TRUE),
(19, 'Simple Query Language', FALSE),
(19, 'Sequential Query Language', FALSE),
(19, 'Standard Question Language', FALSE),

-- Question 20 (text): Name three common SQL commands.
(20, 'SELECT, INSERT, DELETE', TRUE),

-- Question 21 (multiple): Which commands are used to modify data? (Select all that apply)
(21, 'INSERT', TRUE),
(21, 'UPDATE', TRUE),
(21, 'SELECT', FALSE),
(21, 'DELETE', TRUE),

-- Question 22 (single): How do you filter records in SQL?
(22, 'WHERE clause', TRUE),
(22, 'ORDER BY clause', FALSE),
(22, 'GROUP BY clause', FALSE),
(22, 'HAVING clause', FALSE),

-- Question 23 (text): Explain the purpose of the ORDER BY clause.
(23, 'It sorts the result set by one or more columns.', TRUE),

-- Question 24 (multiple): Which SQL clauses control the order and limit results? (Select all that apply)
(24, 'ORDER BY', TRUE),
(24, 'LIMIT', TRUE),
(24, 'WHERE', FALSE),
(24, 'GROUP BY', FALSE),

-- Question 25 (single): What function calculates the average value in SQL?
(25, 'AVG()', TRUE),
(25, 'SUM()', FALSE),
(25, 'COUNT()', FALSE),
(25, 'MAX()', FALSE),

-- Question 26 (text): Describe how GROUP BY works.
(26, 'It groups rows that have the same values in specified columns for aggregate calculations.', TRUE),

-- Question 27 (multiple): Which functions are aggregate functions? (Select all that apply)
(27, 'COUNT()', TRUE),
(27, 'SUM()', TRUE),
(27, 'MAX()', TRUE),
(27, 'LENGTH()', FALSE);

INSERT INTO submissions (quiz_id, user_id, score, submitted_at) VALUES
(1, 4, 85.50, '2025-03-10 10:15:00'),
(2, 6, 92.00, '2025-03-11 12:30:00'),
(3, 4, 78.25, '2025-03-12 14:45:00'),
(4, 8, 88.00, '2025-03-13 09:00:00'),
(5, 9, 95.75, '2025-03-14 11:20:00'),
(6, 10, 80.00, '2025-03-15 15:40:00'),
(7, 11, 72.50, '2025-03-16 13:10:00'),
(8, 12, 90.00, '2025-03-17 10:05:00'),
(9, 13, 85.00, '2025-03-18 16:30:00'),
(1, 14, 49.50, '2025-03-19 08:55:00'),
(1, 5, 60.25, '2025-03-02 09:40:00'),
(9, 9, 53.75, '2025-05-16 20:58:00'),
(2, 8, 33.50, '2025-06-17 13:03:00'),
(7, 6, 59.75, '2025-07-18 16:30:00'),
(1, 4, 88.50, '2025-02-19 15:55:00');

INSERT INTO enrollments (course_id, user_id, enrolled_at, completed_at, status) VALUES
(1, 4, '2025-03-01 10:00:00', NULL, 'enrolled'),
(1, 6, '2025-03-02 11:15:00', '2025-04-15 12:00:00', 'completed'),
(2, 9, '2025-03-05 09:30:00', NULL, 'enrolled'),
(2, 11, '2025-03-10 14:20:00', NULL, 'enrolled'),
(3, 12, '2025-03-15 16:00:00', '2025-04-20 15:00:00', 'completed'),
(3, 7, '2025-03-18 13:45:00', NULL, 'cancelled'),
(1, 13, '2025-03-20 08:00:00', NULL, 'enrolled'),
(2, 5, '2025-03-22 17:30:00', '2025-04-25 18:00:00', 'completed'),
(3, 8, '2025-03-25 10:15:00', NULL, 'enrolled'),
(1, 10, '2025-03-28 12:40:00', NULL, 'enrolled');

INSERT INTO certificates (user_id, course_id, grade, issued_at) VALUES
(4, 1, 'A', '2025-04-01 10:00:00'),
(6, 1, 'B+', '2025-04-02 11:15:00'),
(7, 2, 'A+', '2025-04-03 14:20:00'),
(8, 2, 'B', '2025-04-04 09:30:00'),
(9, 3, 'C', '2025-04-05 12:45:00'),
(10, 3, 'Pass', '2025-04-06 15:00:00'),
(11, 1, 'A', '2025-04-07 10:10:00'),
(12, 2, 'D', '2025-04-08 11:25:00'),
(13, 3, 'F', '2025-04-09 13:40:00'),
(14, 1, 'B+', '2025-04-10 16:55:00');


INSERT INTO payments (user_id, course_id, amount, currency, payment_date) VALUES
(4, 1, 49.99, 'EUR', '2025-03-05 10:00:00'),
(6, 1, 49.99, 'USD', '2025-03-06 11:15:00'),
(9, 2, 59.99, 'GBP', '2025-03-07 09:30:00'),
(11, 2, 59.99, 'EUR', '2025-03-08 14:20:00'),
(12, 3, 39.99, 'USD', '2025-03-09 16:00:00'),
(7, 3, 39.99, 'GBP', '2025-03-10 13:45:00'),
(13, 1, 49.99, 'EUR', '2025-03-11 08:00:00'),
(5, 2, 59.99, 'EUR', '2025-03-12 17:30:00'),
(8, 3, 39.99, 'USD', '2025-03-13 10:15:00'),
(10, 1, 49.99, 'GBP', '2025-03-14 12:40:00');


-- ===================== DQL QUERIES =====================
-- All the courses a user has completed (done)
SELECT c.course_id, c.course_title
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
WHERE e.user_id = 5  
AND e.status = 'completed';

-- All users registered to a certain course
SELECT u.user_id, u.user_name, u.email
FROM users u
JOIN enrollments e ON u.user_id = e.user_id
WHERE e.course_id = 1;  

-- The most popular course based on the number of students registered
SELECT c.course_id, c.course_title, COUNT(e.user_id) AS total_students
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_title
ORDER BY total_students DESC
LIMIT 1;

-- Users that didn't register to any course
SELECT u.user_id, u.user_name, u.email
FROM users u
LEFT JOIN enrollments e ON u.user_id = e.user_id
WHERE e.user_id IS NULL;

-- All quizzes taken by a user with their scores
SELECT q.quiz_id, q.title, s.score, s.submitted_at
FROM quizzes q
JOIN submissions s ON q.quiz_id = s.quiz_id
WHERE s.user_id = 6; 

-- Average score per course for a user
SELECT c.course_id, c.course_title, AVG(s.score) AS average_score
FROM courses c
JOIN quizzes q ON c.course_id = q.course_id
JOIN submissions s ON q.quiz_id = s.quiz_id
WHERE s.user_id = 10    -- Replace ? with the user_id
GROUP BY c.course_id, c.course_title;



-- ===================== DDL =====================
DELIMITER $$

CREATE TRIGGER enrollments_only_students
BEFORE INSERT ON enrollments
FOR EACH ROW
BEGIN
    DECLARE user_status ENUM('student', 'instructor', 'admin');

    SELECT status INTO user_status
    FROM users
    WHERE user_id = NEW.user_id;

    IF user_status <> 'student' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only students can enroll in courses';
    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER submissions_only_students
BEFORE INSERT ON submissions
FOR EACH ROW
BEGIN
    DECLARE user_status ENUM('student', 'instructor', 'admin');

    SELECT status INTO user_status
    FROM users
    WHERE user_id = NEW.user_id;

    IF user_status <> 'student' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only students can enroll in courses';
    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER certificates_only_students
BEFORE INSERT ON certificates
FOR EACH ROW
BEGIN
    DECLARE user_status ENUM('student', 'instructor', 'admin');

    SELECT status INTO user_status
    FROM users
    WHERE user_id = NEW.user_id;

    IF user_status <> 'student' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only students can enroll in courses';
    END IF;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER payments_only_students
BEFORE INSERT ON payments
FOR EACH ROW
BEGIN
    DECLARE user_status ENUM('student', 'instructor', 'admin');

    SELECT status INTO user_status
    FROM users
    WHERE user_id = NEW.user_id;

    IF user_status <> 'student' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Only students can enroll in courses';
    END IF;
END$$

DELIMITER ;

CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL UNIQUE,
    user_id INT NOT NULL UNIQUE,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);


-- ===================== DML =====================
UPDATE certificates
SET grade = 'C'
WHERE user_id = 4
  AND course_id = 1;
  
DELETE FROM enrollments
WHERE user_id = 1
  AND course_id = 2;

SELECT * FROM enrollments


-- ===================== COMPLEX COMMANDS =====================

INSERT INTO certificates (user_id, course_id, grade, issued_at)
SELECT 
    s.user_id,
    q.course_id,
    CASE 
        WHEN s.score >= 90 THEN 'A+'
        WHEN s.score >= 80 THEN 'A'
        WHEN s.score >= 75 THEN 'B+'
        WHEN s.score >= 70 THEN 'B'
        WHEN s.score >= 60 THEN 'C'
        WHEN s.score >= 50 THEN 'D'
        WHEN s.score >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS grade,
    NOW()
FROM submissions s
JOIN quizzes q ON s.quiz_id = q.quiz_id;
-- =====================================================================================
SELECT -- (add a default value if data is null)
    e.enrollment_id,
    e.user_id,
    e.course_id,
    COALESCE(
        DATE_FORMAT(e.completed_at, '%Y-%m-%d'),
        'Not completed'
    ) AS completion_status
FROM enrollments e;
-- =====================================================================================
SELECT   -- (add a default value if data is null)
    c.course_id,
    c.course_title,
    COALESCE(NULLIF(c.description, ''), 'No description provided') AS course_description
FROM courses c;
-- =====================================================================================

-- ===================== COMPLEX COMMANDS =====================
SELECT u.user_id, u.user_name   -- (Users that completed at least 2 courses)
FROM users u
WHERE u.status = 'student'
AND (
    SELECT COUNT(*)
    FROM enrollments e
    WHERE e.user_id = u.user_id
      AND e.status = 'completed'
) >= 2;
-- =====================================================================================
SELECT course_id, course_title, total_students        -- (show courses with at least 4 students enrolled)
FROM (
    SELECT c.course_id, c.course_title, COUNT(e.user_id) AS total_students
    FROM courses c
    LEFT JOIN enrollments e ON c.course_id = e.course_id
    GROUP BY c.course_id, c.course_title
) AS course_counts
WHERE total_students >= 4;
-- =====================================================================================
WITH CompletedCourses AS (
    SELECT user_id, COUNT(*) AS completed_count
    FROM enrollments
    WHERE status = 'completed'
    GROUP BY user_id
)

SELECT u.user_id, u.user_name, cc.completed_count
FROM users u
JOIN CompletedCourses cc ON u.user_id = cc.user_id
WHERE u.status = 'student'
  AND cc.completed_count >= 2;

-- =====================================SCENARIO================================================
INSERT INTO users (user_name, email, country, status, is_active)  -- (Register User) 
VALUES ('Roxana Dragomir', 'roxana.dragomir@example.com', 'Romania', 'student', TRUE);

INSERT INTO payments (user_id, course_id, amount, currency, payment_date) -- (Buy a course)
VALUES
(16, 1, 49.99, 'EUR', NOW()),
(16, 2, 59.99, 'EUR', NOW()),
(16, 3, 39.99, 'EUR', NOW());

INSERT INTO enrollments (course_id, user_id, enrolled_at, status)  -- (Enroll for courses)
VALUES
(1, 16, NOW(), 'enrolled'),
(2, 16, NOW(), 'enrolled'),
(3, 16, NOW(), 'enrolled');

INSERT INTO submissions (quiz_id, user_id, score, submitted_at) -- Take Course 1 (Python Programming (PASS))
VALUES
(1, 16, 95, NOW()), 
(2, 16, 90, NOW()),
(3, 16, 88, NOW());

INSERT INTO submissions (quiz_id, user_id, score, submitted_at) -- Take Course 2 (Web Dev (PASS))
VALUES
(4, 16, 75, NOW()),  
(5, 16, 70, NOW()),
(6, 16, 65, NOW());

INSERT INTO submissions (quiz_id, user_id, score, submitted_at) -- Take Course 3 (Data Analysis(FAIL))
VALUES
(7, 16, 50, NOW()),  -- Failing
(8, 16, 45, NOW()),
(9, 16, 48, NOW());

UPDATE enrollments e
JOIN (
    SELECT 
        s.user_id, 
        q.course_id, 
        CAST(AVG(s.score) AS DECIMAL(5,2)) AS avg_score
    FROM submissions s
    JOIN quizzes q ON s.quiz_id = q.quiz_id
    WHERE s.user_id = 16
    GROUP BY q.course_id
) AS avg_scores ON e.user_id = avg_scores.user_id AND e.course_id = avg_scores.course_id
SET e.status = CASE WHEN avg_scores.avg_score >= 60 THEN 'completed' ELSE 'failed' END,
e.completed_at = CASE WHEN avg_scores.avg_score >= 60 THEN NOW() 
ELSE NULL END WHERE e.user_id = 16;

INSERT INTO certificates (user_id, course_id, grade, issued_at) -- (Issue cerificates)
SELECT 
    s.user_id,
    q.course_id,
    CASE 
        WHEN AVG(s.score) >= 90 THEN 'A+'
        WHEN AVG(s.score) >= 80 THEN 'A'
        WHEN AVG(s.score) >= 75 THEN 'B+'
        WHEN AVG(s.score) >= 70 THEN 'B'
        WHEN AVG(s.score) >= 60 THEN 'C'
        ELSE 'Fail'
    END AS grade,
    NOW()
FROM submissions s
JOIN quizzes q ON s.quiz_id = q.quiz_id
WHERE s.user_id = 16
GROUP BY q.course_id
HAVING AVG(s.score) >= 60;

-- ===================== TRANSACTIONS & ISOLATION =====================
START TRANSACTION;
SET @uid = 9; 
SET @cid = 3;

INSERT INTO payments(user_id, course_id, amount, currency, payment_date)
SELECT @uid, @cid, price, 'GBP', NOW()
FROM courses
WHERE course_id = @cid;


INSERT INTO enrollments(user_id, course_id, status, enrolled_at)
VALUES(@uid, @cid, 'enrolled', NOW()) AS new
ON DUPLICATE KEY UPDATE 
    status = VALUES(status),
    enrolled_at = VALUES(enrolled_at);
COMMIT;

SELECT * FROM payments

-- ===================== TIME & DURATION =====================

SELECT 
    c.course_id,
    c.course_title,
    -- Average number of days to complete
    ROUND(AVG(DATEDIFF(e.completed_at, e.enrolled_at)), 2) AS avg_days_to_complete,
    
    -- Average number of months (approximation)
    ROUND(AVG(
        (YEAR(e.completed_at) - YEAR(e.enrolled_at)) * 12 +
        (MONTH(e.completed_at) - MONTH(e.enrolled_at))
    ), 2) AS avg_months_to_complete,
    
    -- For reference: how many students completed
    COUNT(e.user_id) AS total_completions

FROM enrollments e
JOIN courses c ON e.course_id = c.course_id

WHERE e.status = 'completed'
  AND e.completed_at IS NOT NULL
  AND e.enrolled_at IS NOT NULL
  AND e.completed_at <= NOW()

GROUP BY c.course_id, c.course_title
ORDER BY avg_days_to_complete ASC;

