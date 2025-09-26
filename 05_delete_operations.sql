-- Library Management System - Delete Operations
-- Sprint 5: Delete Operations

-- 1. Delete a book by title
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE b.title = 'The Hobbit';

-- Delete the book
DELETE FROM books WHERE title = 'The Hobbit';

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE b.title = 'The Hobbit';

-- 2. Delete a book by ID
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE b.id = 9;

-- Delete the book
DELETE FROM books WHERE id = 9;

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE b.id = 9;

-- 3. Delete an author by ID
-- First, let's see what we're about to delete and any associated books
SELECT 'Before deletion:' as status;
SELECT a.id, a.name, COUNT(b.id) as book_count
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
WHERE a.id = 10
GROUP BY a.id, a.name;

-- Delete the author (this will also delete associated books due to CASCADE)
DELETE FROM authors WHERE id = 10;

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT a.id, a.name 
FROM authors a 
WHERE a.id = 10;

-- Check if associated books were also deleted
SELECT 'Books by deleted author:' as status;
SELECT b.id, b.title 
FROM books b 
WHERE b.author_id = 10;

-- 4. Delete an author by name
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT a.id, a.name, COUNT(b.id) as book_count
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
WHERE a.name = 'Fyodor Dostoevsky'
GROUP BY a.id, a.name;

-- Delete the author
DELETE FROM authors WHERE name = 'Fyodor Dostoevsky';

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT a.id, a.name 
FROM authors a 
WHERE a.name = 'Fyodor Dostoevsky';

-- 5. Delete a patron by ID
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT id, name, email, borrowed_books 
FROM patrons 
WHERE id = 10;

-- Delete the patron
DELETE FROM patrons WHERE id = 10;

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT id, name, email 
FROM patrons 
WHERE id = 10;

-- 6. Delete a patron by name
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT id, name, email, borrowed_books 
FROM patrons 
WHERE name = 'Jack Anderson';

-- Delete the patron
DELETE FROM patrons WHERE name = 'Jack Anderson';

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT id, name, email 
FROM patrons 
WHERE name = 'Jack Anderson';

-- 7. Delete all books by a specific author
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE a.name = 'Herman Melville';

-- Delete all books by the author
DELETE FROM books 
WHERE author_id = (SELECT id FROM authors WHERE name = 'Herman Melville');

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT b.id, b.title, a.name as author_name 
FROM books b 
JOIN authors a ON b.author_id = a.id 
WHERE a.name = 'Herman Melville';

-- 8. Delete all available books
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT COUNT(*) as available_books_count 
FROM books 
WHERE available = TRUE;

-- Delete all available books
DELETE FROM books WHERE available = TRUE;

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT COUNT(*) as available_books_count 
FROM books 
WHERE available = TRUE;

-- 9. Delete all patrons with no borrowed books
-- First, let's see what we're about to delete
SELECT 'Before deletion:' as status;
SELECT id, name, email 
FROM patrons 
WHERE array_length(borrowed_books, 1) IS NULL OR array_length(borrowed_books, 1) = 0;

-- Delete patrons with no borrowed books
DELETE FROM patrons 
WHERE array_length(borrowed_books, 1) IS NULL OR array_length(borrowed_books, 1) = 0;

-- Verify the deletion
SELECT 'After deletion:' as status;
SELECT id, name, email, borrowed_books 
FROM patrons;

-- 10. Show current state of all tables
SELECT 'Current state of tables:' as info;
SELECT 'Authors:' as table_name, COUNT(*) as count FROM authors
UNION ALL
SELECT 'Books:' as table_name, COUNT(*) as count FROM books
UNION ALL
SELECT 'Patrons:' as table_name, COUNT(*) as count FROM patrons;
