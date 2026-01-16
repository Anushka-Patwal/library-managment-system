-- Who issued which book
SELECT library_students.name, books.title, issue_books.issue_date
FROM issue_books
JOIN library_students ON issue_books.student_id = library_students.student_id
JOIN books ON issue_books.book_id = books.book_id;

-- Most issued book
SELECT books.title, COUNT(issue_books.book_id) AS times_issued
FROM issue_books
JOIN books ON issue_books.book_id = books.book_id
GROUP BY books.title
ORDER BY times_issued DESC;