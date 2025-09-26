-- Library Management System - Read Operations
-- Sprint 3: Read Operations (Queries)

-- 1. Get all books with author information
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
ORDER BY b.title;

-- 2. Get a book by title
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.title = '1984';

-- 3. Get a book by ID
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.id = 1;

-- 4. Get all books by a specific author (by author name)
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE a.name = 'George Orwell';

-- 5. Get all books by a specific author (by author ID)
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE a.id = 1;

-- 6. Get all available books
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.available = TRUE
ORDER BY b.title;

-- 7. Get all borrowed books
SELECT 
    b.id,
    b.title,
    a.name as author_name,
    b.genres,
    b.published_year,
    b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.available = FALSE
ORDER BY b.title;

-- 8. Get all authors
SELECT 
    id,
    name,
    nationality,
    birth_year,
    death_year,
    (death_year - birth_year) as lifespan
FROM authors
ORDER BY name;

-- 9. Get all patrons
SELECT 
    id,
    name,
    email,
    borrowed_books,
    array_length(borrowed_books, 1) as books_borrowed_count
FROM patrons
ORDER BY name;

-- 10. Get patron with their borrowed books details
SELECT 
    p.id as patron_id,
    p.name as patron_name,
    p.email,
    b.title as borrowed_book_title,
    a.name as book_author
FROM patrons p
LEFT JOIN unnest(p.borrowed_books) as book_id ON true
LEFT JOIN books b ON book_id = b.id
LEFT JOIN authors a ON b.author_id = a.id
ORDER BY p.name, b.title;
