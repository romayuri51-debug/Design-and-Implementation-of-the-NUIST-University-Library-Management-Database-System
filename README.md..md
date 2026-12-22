# NUIST University Library Management Database System (`nuist_library_db`)

Relational database design and MySQL 8.0 implementation for the **Database Fundamentals & Systems** final course project at Nanjing University of Information Science & Technology (NUIST).

## Repository Contents

| File | Description |
| --- | --- |
| `nuist_library_db_workbench.sql` | Self-contained, `DEFINER`-free MySQL 8.0+ script containing the full 3NF schema, seed data, secondary indexes, function, stored procedures, triggers, and views. |
| `04_sample_queries_workbench.sql` | Ready-to-run verification, catalog availability, overdue fine, department borrowing summary, and `EXPLAIN` queries for MySQL Workbench. |
| `NUIST_Library_Database_Course_Report.docx` | Course report covering database system evolution, frontier research, conceptual/logical design, physical MySQL implementation, and `EXPLAIN ANALYZE` performance benchmarks. |

## Database Overview

- **Target DBMS:** MySQL 8.0+ (InnoDB, `utf8mb4` / `utf8mb4_0900_ai_ci`)
- **Tables (12 normalized 3NF tables, 1,893 rows):**
  - `departments` (6), `members` (80), `librarians` (8)
  - `publishers` (12), `authors` (40), `categories` (12), `books` (60), `book_authors` (109), `book_copies` (180)
  - `loans` (1,185), `reservations` (50), `fines` (151)
- **Programmable Objects:**
  - Views: `v_available_books`, `v_overdue_loans`
  - Function: `fn_calculate_fine(p_due_date, p_return_date)` (`0.50 CNY/day`)
  - Stored Procedures: `sp_borrow_book`, `sp_return_book`
  - Triggers: `trg_loan_after_insert`, `trg_loan_after_return`
- **Performance Indexes:** 7 secondary B-Tree indexes (`idx_books_title`, `idx_books_category_year`, `idx_copies_book_status`, `idx_loans_member_status`, `idx_loans_due_status`, `idx_fines_member_status`, `idx_res_book_status`).

## How to Import in MySQL Workbench

1. Launch **MySQL Workbench** and connect to your local MySQL 8.0+ server.
2. Open `nuist_library_db_workbench.sql` (**File → Open SQL Script...** or **Cmd + Shift + O**).
3. Click the **Execute (lightning bolt)** button to create and populate `nuist_library_db`.
4. Refresh the **Schemas** panel on the left to inspect all tables, views, routines, and triggers.
5. Open and run `04_sample_queries_workbench.sql` to verify row counts, views, and `EXPLAIN` plans.

## Performance Highlights (`EXPLAIN ANALYZE`, MySQL 8.0.44)

| Query | Baseline (ms) | Indexed (ms) | Speedup |
| --- | ---: | ---: | ---: |
| Q1: Overdue loans scan (`status`, `due_on`) | 0.458 | 0.140 | 3.27× |
| Q2: Member active/overdue loans | 0.058 | 0.016 | 3.56× |
| Q3: Available copies count (covering) | 0.032 | 0.026 | 1.23× |
| Q4: Member unpaid fines | 0.042 | 0.022 | 1.93× |
| Q5: Department loan 3-table JOIN | 1.760 | 1.040 | 1.69× |
