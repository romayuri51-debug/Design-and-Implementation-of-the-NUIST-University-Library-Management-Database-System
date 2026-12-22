USE nuist_library_db;

SELECT table_name, table_rows
FROM information_schema.tables
WHERE table_schema = 'nuist_library_db' AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT * FROM v_available_books LIMIT 15;

SELECT * FROM v_overdue_loans ORDER BY days_overdue DESC LIMIT 15;

SELECT b.title, c.category_name, COUNT(l.loan_id) AS total_loans
FROM loans l
JOIN book_copies bc ON l.copy_id = bc.copy_id
JOIN books b ON bc.book_id = b.book_id
JOIN categories c ON b.category_id = c.category_id
GROUP BY b.book_id, b.title, c.category_name
ORDER BY total_loans DESC
LIMIT 10;

SELECT d.dept_name, COUNT(l.loan_id) AS total_loans,
       SUM(CASE WHEN l.status = 'Overdue' THEN 1 ELSE 0 END) AS overdue_count
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN departments d ON m.department_id = d.department_id
GROUP BY d.dept_name
ORDER BY total_loans DESC;

EXPLAIN SELECT loan_id, copy_id, due_on
FROM loans
WHERE status = 'Overdue' AND due_on < CURDATE();

