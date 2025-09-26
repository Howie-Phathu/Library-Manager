-- Library Management System - Advanced Queries
-- Sprint 6: Advanced Queries

-- 1. Find books published after 1950
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.published_year > 1950
ORDER BY b.published_year;

-- 2. Find all American authors
SELECT 
    id,
    name,
    nationality,
    birth_year,
    death_year,
    (death_year - birth_year) as lifespan
FROM authors
WHERE nationality = 'American'
ORDER BY name;

-- 3. Set all books as available (bulk update)
-- First, let's see the current state
SELECT 'Before bulk update:' as status;
SELECT 
    COUNT(*) as total_books,
    COUNT(CASE WHEN available = TRUE THEN 1 END) as available_books,
    COUNT(CASE WHEN available = FALSE THEN 1 END) as borrowed_books
FROM books;

-- Perform the bulk update
UPDATE books SET available = TRUE;

-- Verify the update
SELECT 'After bulk update:' as status;
SELECT 
    COUNT(*) as total_books,
    COUNT(CASE WHEN available = TRUE THEN 1 END) as available_books,
    COUNT(CASE WHEN available = FALSE THEN 1 END) as borrowed_books
FROM books;

-- 4. Find all books that are available AND published after 1950
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.available = TRUE AND b.published_year > 1950
ORDER BY b.published_year;

-- 5. Find authors whose names contain "George"
SELECT 
    id,
    name,
    nationality,
    birth_year,
    death_year
FROM authors
WHERE name ILIKE '%George%'
ORDER BY name;

-- 6. Increment the published year 1869 by 1
-- First, let's see which books have published_year = 1869
SELECT 'Before increment:' as status;
SELECT id, title, published_year 
FROM books 
WHERE published_year = 1869;

-- Increment the published year
UPDATE books 
SET published_year = published_year + 1 
WHERE published_year = 1869;

-- Verify the increment
SELECT 'After increment:' as status;
SELECT id, title, published_year 
FROM books 
WHERE published_year = 1870;

-- 7. Find books by genre
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE 'Dystopian' = ANY(b.genres)
ORDER BY b.title;

-- 8. Find authors who lived more than 70 years
SELECT 
    id,
    name,
    nationality,
    birth_year,
    death_year,
    (death_year - birth_year) as lifespan
FROM authors
WHERE (death_year - birth_year) > 70
ORDER BY lifespan DESC;

-- 9. Find the most recent books (top 5)
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.published_year
FROM books b
JOIN authors a ON b.author_id = a.id
ORDER BY b.published_year DESC
LIMIT 5;

-- 10. Find the oldest books (top 5)
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.published_year
FROM books b
JOIN authors a ON b.author_id = a.id
ORDER BY b.published_year ASC
LIMIT 5;

-- 11. Count books by nationality
SELECT 
    a.nationality,
    COUNT(b.id) as book_count
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.nationality
ORDER BY book_count DESC;

-- 12. Find patrons who have borrowed the most books
SELECT 
    p.id,
    p.name,
    p.email,
    array_length(p.borrowed_books, 1) as books_borrowed_count
FROM patrons p
WHERE array_length(p.borrowed_books, 1) > 0
ORDER BY books_borrowed_count DESC;

-- 13. Find books published in a specific decade (1950s)
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.published_year
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.published_year BETWEEN 1950 AND 1959
ORDER BY b.published_year;

-- 14. Find authors with multiple books
SELECT 
    a.id,
    a.name,
    a.nationality,
    COUNT(b.id) as book_count
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.id, a.name, a.nationality
HAVING COUNT(b.id) > 1
ORDER BY book_count DESC;

-- 15. Complex query: Find available books by American authors published after 1950
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    a.nationality,
    b.published_year,
    b.genres
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.available = TRUE 
    AND a.nationality = 'American' 
    AND b.published_year > 1950
ORDER BY b.published_year;

-- 16. Find books with specific genre combinations
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.genres && ARRAY['Dystopian', 'Science Fiction']
ORDER BY b.title;

-- 17. Statistical query: Average lifespan by nationality
SELECT 
    nationality,
    COUNT(*) as author_count,
    AVG(death_year - birth_year) as avg_lifespan,
    MIN(death_year - birth_year) as min_lifespan,
    MAX(death_year - birth_year) as max_lifespan
FROM authors
GROUP BY nationality
ORDER BY avg_lifespan DESC;

-- 18. Find books with the longest titles
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    LENGTH(b.title) as title_length
FROM books b
JOIN authors a ON b.author_id = a.id
ORDER BY title_length DESC
LIMIT 5;

-- 19. Find authors who died in the same year
SELECT 
    death_year,
    COUNT(*) as authors_died_count,
    STRING_AGG(name, ', ') as authors_names
FROM authors
GROUP BY death_year
HAVING COUNT(*) > 1
ORDER BY death_year;

-- 20. Complex aggregation: Library statistics
SELECT 
    'Library Statistics' as report_type,
    (SELECT COUNT(*) FROM authors) as total_authors,
    (SELECT COUNT(*) FROM books) as total_books,
    (SELECT COUNT(*) FROM patrons) as total_patrons,
    (SELECT COUNT(*) FROM books WHERE available = TRUE) as available_books,
    (SELECT COUNT(*) FROM books WHERE available = FALSE) as borrowed_books,
    (SELECT AVG(published_year) FROM books) as avg_publication_year,
    (SELECT MIN(published_year) FROM books) as oldest_book_year,
    (SELECT MAX(published_year) FROM books) as newest_book_year;
