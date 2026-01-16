CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;
CREATE TABLE library_students(
student_id INT PRIMARY KEY,
name varchar(50),
class varchar(10)
);

CREATE TABLE books(
book_id INT PRIMARY KEY,
title varchar(100),
author varchar(50)
);

CREATE TABLE issue_books(
issue_id INT PRIMARY KEY,
student_id INT,
book_id INT,
issue_date DATE
);