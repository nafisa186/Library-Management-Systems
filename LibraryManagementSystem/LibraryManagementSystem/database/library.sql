CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE IF NOT EXISTS admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,
    CHECK (total_copies >= 0),
    CHECK (available_copies >= 0 AND available_copies <= total_copies)
);

CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS issue_return (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    student_id INT NOT NULL,
    issue_date DATE NOT NULL,
    return_date DATE NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ISSUED',
    CONSTRAINT fk_issue_book FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_issue_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CHECK (status IN ('ISSUED', 'RETURNED'))
);

INSERT INTO books(title, author, category, total_copies, available_copies)
SELECT 'Java Programming', 'Herbert Schildt', 'Programming', 5, 5
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title='Java Programming');

INSERT INTO books(title, author, category, total_copies, available_copies)
SELECT 'Database System Concepts', 'Silberschatz', 'DBMS', 3, 3
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title='Database System Concepts');

INSERT INTO students(name, email, phone)
SELECT 'Demo Student', 'student@example.com', '9876543210'
WHERE NOT EXISTS (SELECT 1 FROM students WHERE email='student@example.com');
