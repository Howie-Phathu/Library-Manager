-- Library Management System - Update Operations
-- Sprint 4: Update Operations

-- 1. Mark a book as borrowed (set available = false)
UPDATE books 
SET available = FALSE 
WHERE title = '1984';

-- Verify the update
SELECT title, available FROM books WHERE title = '1984';

-- 2. Mark a book as returned (set available = true)
UPDATE books 
SET available = TRUE 
WHERE title = '1984';

-- Verify the update
SELECT title, available FROM books WHERE title = '1984';

-- 3. Add a new genre to an existing book
-- Add 'Classic' genre to '1984'
UPDATE books 
SET genres = array_append(genres, 'Classic')
WHERE title = '1984';

-- Verify the update
SELECT title, genres FROM books WHERE title = '1984';

-- 4. Add a borrowed book to a patron's record
-- Add book ID 1 to patron ID 2's borrowed books
UPDATE patrons 
SET borrowed_books = array_append(borrowed_books, 1)
WHERE id = 2;

-- Verify the update
SELECT name, borrowed_books FROM patrons WHERE id = 2;

-- 5. Remove a borrowed book from a patron's record
-- Remove book ID 1 from patron ID 2's borrowed books
UPDATE patrons 
SET borrowed_books = array_remove(borrowed_books, 1)
WHERE id = 2;

-- Verify the update
SELECT name, borrowed_books FROM patrons WHERE id = 2;

-- 6. Update book availability when patron borrows a book
-- Function to borrow a book (mark as unavailable and add to patron's record)
-- First, mark book as unavailable
UPDATE books 
SET available = FALSE 
WHERE id = 1;

-- Then, add to patron's borrowed books
UPDATE patrons 
SET borrowed_books = array_append(borrowed_books, 1)
WHERE id = 1;

-- Verify both updates
SELECT 'Book status:' as info, title, available FROM books WHERE id = 1
UNION ALL
SELECT 'Patron books:' as info, name, borrowed_books::text FROM patrons WHERE id = 1;

-- 7. Update book availability when patron returns a book
-- Function to return a book (mark as available and remove from patron's record)
-- First, mark book as available
UPDATE books 
SET available = TRUE 
WHERE id = 1;

-- Then, remove from patron's borrowed books
UPDATE patrons 
SET borrowed_books = array_remove(borrowed_books, 1)
WHERE id = 1;

-- Verify both updates
SELECT 'Book status:' as info, title, available FROM books WHERE id = 1
UNION ALL
SELECT 'Patron books:' as info, name, borrowed_books::text FROM patrons WHERE id = 1;

-- 8. Update author information
UPDATE authors 
SET death_year = 1950 
WHERE name = 'George Orwell';

-- Verify the update
SELECT name, birth_year, death_year FROM authors WHERE name = 'George Orwell';

-- 9. Update patron information
UPDATE patrons 
SET email = 'alice.johnson@example.com' 
WHERE name = 'Alice Johnson';

-- Verify the update
SELECT name, email FROM patrons WHERE name = 'Alice Johnson';

-- 10. Bulk update - Mark all books as available
UPDATE books 
SET available = TRUE;

-- Verify the bulk update
SELECT COUNT(*) as total_books, 
       COUNT(CASE WHEN available = TRUE THEN 1 END) as available_books,
       COUNT(CASE WHEN available = FALSE THEN 1 END) as borrowed_books
FROM books;
