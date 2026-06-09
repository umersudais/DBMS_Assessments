-- ================================================================
-- Library Management System – DML Script (Sample Data)
-- ================================================================

-- CATEGORY
INSERT INTO CATEGORY (category_name, description) VALUES
  ('Computer Science', 'Books on programming, databases, AI and software engineering'),
  ('Law',              'Legal textbooks, case studies and law journals'),
  ('Mathematics',      'Pure and applied mathematics'),
  ('Fiction',          'Novels and short story collections'),
  ('History',          'Historical accounts and biographies'),
  ('Science',          'Physics, chemistry, biology and natural sciences'),
  ('Business',         'Management, finance and entrepreneurship');

-- AUTHOR
INSERT INTO AUTHOR (first_name, last_name, nationality, birth_year) VALUES
  ('Thomas',    'Connolly',   'British',    1955),
  ('Carolyn',   'Begg',       'British',    1960),
  ('Abraham',   'Silberschatz','American',  1952),
  ('Ramez',     'Elmasri',    'American',   1950),
  ('George',    'Orwell',     'British',    1903),
  ('J.K.',      'Rowling',    'British',    1965),
  ('Stephen',   'Hawking',    'British',    1942),
  ('Yuval',     'Harari',     'Israeli',    1976),
  ('Robert',    'Martin',     'American',   1952),
  ('Donald',    'Knuth',      'American',   1938);

-- BOOK
INSERT INTO BOOK (isbn, title, category_id, publisher, pub_year, total_copies, available_copies) VALUES
  ('978-1-292-06118-4', 'Database Systems: A Practical Approach', 1, 'Pearson',        2021, 5, 3),
  ('978-0-07-352332-3', 'Database System Concepts',               1, 'McGraw-Hill',    2019, 4, 2),
  ('978-0-13-235088-4', 'Fundamentals of Database Systems',       1, 'Pearson',        2015, 3, 3),
  ('978-0-13-468599-1', 'Clean Code',                             1, 'Prentice Hall',  2008, 4, 4),
  ('978-0-201-89683-1', 'The Art of Computer Programming Vol.1',  1, 'Addison-Wesley', 1997, 2, 2),
  ('978-0-14-118776-1', 'Nineteen Eighty-Four',                   4, 'Penguin Books',  1949, 6, 5),
  ('978-0-7475-3269-9', "Harry Potter and the Philosopher's Stone",4,'Bloomsbury',   1997, 8, 6),
  ('978-0-553-17521-4', 'A Brief History of Time',                6, 'Bantam Books',   1988, 3, 1),
  ('978-0-06-231609-7', 'Sapiens: A Brief History of Humankind',  5, 'HarperCollins',  2011, 4, 2),
  ('978-0-19-954529-4', 'Calculus: Early Transcendentals',        3, 'Oxford UP',      2018, 3, 3),
  ('978-0-521-73347-8', 'Discrete Mathematics',                   3, 'Cambridge UP',   2012, 2, 2),
  ('978-1-118-98101-1', 'Business Analysis',                      7, 'Wiley',          2020, 3, 3);

-- BOOK_AUTHOR
INSERT INTO BOOK_AUTHOR (book_id, author_id) VALUES
  (1, 1), (1, 2), (2, 3), (3, 4), (4, 9), (5, 10),
  (6, 5), (7, 6), (8, 7), (9, 8);

-- MEMBER
INSERT INTO MEMBER (first_name, last_name, email, phone, membership_type, reg_date) VALUES
  ('Alice',   'Johnson',  'alice.j@ulaw.ac.uk',    '07700900001', 'Student', '2024-09-01'),
  ('Bob',     'Smith',    'bob.s@ulaw.ac.uk',      '07700900002', 'Student', '2024-09-01'),
  ('Carol',   'Williams', 'carol.w@ulaw.ac.uk',    '07700900003', 'Staff',   '2023-01-15'),
  ('David',   'Brown',    'david.b@gmail.com',     '07700900004', 'Public',  '2024-03-22'),
  ('Emma',    'Jones',    'emma.j@ulaw.ac.uk',     '07700900005', 'Student', '2024-09-01'),
  ('Frank',   'Taylor',   'frank.t@ulaw.ac.uk',    '07700900006', 'Staff',   '2022-06-10'),
  ('Grace',   'Anderson', 'grace.a@ulaw.ac.uk',    '07700900007', 'Student', '2024-09-01'),
  ('Henry',   'Thomas',   'henry.t@outlook.com',   '07700900008', 'Public',  '2024-07-19'),
  ('Isla',    'Jackson',  'isla.j@ulaw.ac.uk',     '07700900009', 'Student', '2024-09-01'),
  ('James',   'White',    'james.w@ulaw.ac.uk',    '07700900010', 'Student', '2025-01-10'),
  ('Karen',   'Harris',   'karen.h@ulaw.ac.uk',    '07700900011', 'Staff',   '2021-11-01'),
  ('Liam',    'Martin',   'liam.m@yahoo.com',      '07700900012', 'Public',  '2025-02-14');

-- STAFF
INSERT INTO STAFF (first_name, last_name, email, role, hire_date) VALUES
  ('Margaret', 'Hughes',  'margaret.h@lib.ulaw.ac.uk', 'Admin',     '2015-04-01'),
  ('Peter',    'Collins', 'peter.c@lib.ulaw.ac.uk',    'Librarian', '2018-09-01'),
  ('Sandra',   'Evans',   'sandra.e@lib.ulaw.ac.uk',   'Librarian', '2020-01-15'),
  ('Tom',      'Walker',  'tom.w@lib.ulaw.ac.uk',      'Assistant', '2022-06-01');

-- LOAN
INSERT INTO LOAN (member_id, book_id, staff_id, borrow_date, due_date, return_date, status) VALUES
  (1,  1,  2, '2025-09-10', '2025-09-24', '2025-09-22', 'Returned'),
  (2,  2,  2, '2025-09-12', '2025-09-26', NULL,         'Overdue'),
  (3,  7,  3, '2025-09-15', '2025-09-29', '2025-09-28', 'Returned'),
  (4,  6,  2, '2025-09-20', '2025-10-04', NULL,         'Active'),
  (5,  1,  3, '2025-09-22', '2025-10-06', NULL,         'Overdue'),
  (6,  8,  2, '2025-09-25', '2025-10-09', NULL,         'Active'),
  (7,  9,  4, '2025-10-01', '2025-10-15', '2025-10-14', 'Returned'),
  (8,  3,  2, '2025-10-03', '2025-10-17', NULL,         'Overdue'),
  (9,  4,  3, '2025-10-05', '2025-10-19', '2025-10-19', 'Returned'),
  (10, 5,  4, '2025-10-08', '2025-10-22', NULL,         'Active'),
  (11, 9,  2, '2025-10-10', '2025-10-24', NULL,         'Overdue'),
  (12, 11, 3, '2025-10-12', '2025-10-26', '2025-10-25', 'Returned'),
  (1,  12, 4, '2025-10-14', '2025-10-28', NULL,         'Active'),
  (2,  10, 2, '2025-10-15', '2025-10-29', NULL,         'Active'),
  (3,  8,  3, '2025-10-16', '2025-10-30', NULL,         'Overdue');

-- FINE
INSERT INTO FINE (loan_id, amount, issued_date, paid_date, is_paid) VALUES
  (2,  3.50, '2025-09-27', NULL,         0),
  (5,  2.00, '2025-10-07', NULL,         0),
  (8,  4.50, '2025-10-18', NULL,         0),
  (11, 1.50, '2025-10-25', '2025-10-26', 1),
  (15, 3.00, '2025-10-31', NULL,         0);
