# Library Management System (PostgreSQL)

A comprehensive Library Management System built with PostgreSQL that manages books, authors, and patrons. This system demonstrates SQL concepts including tables, relationships, foreign keys, and advanced queries.

## Project Overview

This Library Management System allows librarians to:
- Add, view, update, and delete books and authors
- Manage patron records and borrowing history
- Perform complex queries for reporting and analysis
- Track book availability and borrowing status

## Database Schema

### Tables

#### Authors Table
```sql
CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    nationality VARCHAR(100),
    birth_year INTEGER,
    death_year INTEGER
);
```

#### Books Table
```sql
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author_id INTEGER REFERENCES authors(id) ON DELETE CASCADE,
    genres TEXT[],
    published_year INTEGER,
    available BOOLEAN DEFAULT TRUE
);
```

#### Patrons Table
```sql
CREATE TABLE patrons (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    borrowed_books INTEGER[] DEFAULT '{}'
);
```

## Installation and Setup

### Prerequisites
- PostgreSQL 12+ installed
- pgAdmin or psql command line tool
- Database administrator privileges

### Setup Instructions

1. **Create the Database**
   ```sql
   CREATE DATABASE LibraryDB;
   ```

2. **Connect to the Database**
   ```bash
   # Using psql
   psql -U postgres -d LibraryDB
   
   # Or in pgAdmin, connect to LibraryDB
   ```

3. **Run the Setup Scripts**
   Execute the SQL files in the following order:
   ```bash
   # 1. Create tables and indexes
   \i 01_database_setup.sql
   
   # 2. Insert sample data
   \i 02_insert_sample_data.sql
   ```

## File Structure

```
Library-Management-System/
├── 01_database_setup.sql      # Database schema and table creation
├── 02_insert_sample_data.sql  # Sample data insertion
├── 03_read_operations.sql     # SELECT queries and read operations
├── 04_update_operations.sql   # UPDATE operations
├── 05_delete_operations.sql   # DELETE operations
├── 06_advanced_queries.sql    # Complex queries and analytics
└── README.md                  # This documentation file
```

## Core Features

### Sprint 1: Project Setup ✅
- [x] Create LibraryDB database
- [x] Create Books, Authors, and Patrons tables
- [x] Set up foreign key relationships
- [x] Create performance indexes

### Sprint 2: Insert Data ✅
- [x] Insert 10 sample authors
- [x] Insert 10 sample books
- [x] Insert 10 sample patrons
- [x] Configure sequence values

### Sprint 3: Read Operations ✅
- [x] Get all books with author information
- [x] Get a book by title or ID
- [x] Get books by specific author
- [x] Get available/borrowed books
- [x] Get all authors and patrons
- [x] Get patron borrowing history

### Sprint 4: Update Operations ✅
- [x] Mark books as borrowed/returned
- [x] Add genres to existing books
- [x] Update patron borrowed books
- [x] Update author and patron information
- [x] Bulk update operations

### Sprint 5: Delete Operations ✅
- [x] Delete books by title or ID
- [x] Delete authors by ID or name
- [x] Delete patrons by ID or name
- [x] Cascade delete operations
- [x] Bulk delete operations

### Sprint 6: Advanced Queries ✅
- [x] Find books published after 1950
- [x] Find all American authors
- [x] Set all books as available
- [x] Find available books published after 1950
- [x] Find authors with "George" in name
- [x] Increment published year by 1
- [x] Complex filtering and searching
- [x] Statistical queries and analytics

## Usage Examples

### Basic Queries

#### View All Books
```sql
SELECT b.id, b.title, a.name as author_name, b.genres, b.published_year, b.available
FROM books b
JOIN authors a ON b.author_id = a.id
ORDER BY b.title;
```

#### Find Books by Author
```sql
SELECT b.id, b.title, b.published_year, b.available
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE a.name = 'George Orwell';
```

#### Get Available Books
```sql
SELECT b.title, a.name as author_name
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE b.available = TRUE;
```

### Update Operations

#### Borrow a Book
```sql
-- Mark book as unavailable
UPDATE books SET available = FALSE WHERE id = 1;

-- Add to patron's borrowed books
UPDATE patrons SET borrowed_books = array_append(borrowed_books, 1) WHERE id = 2;
```

#### Return a Book
```sql
-- Mark book as available
UPDATE books SET available = TRUE WHERE id = 1;

-- Remove from patron's borrowed books
UPDATE patrons SET borrowed_books = array_remove(borrowed_books, 1) WHERE id = 2;
```

### Advanced Queries

#### Find Books by Genre
```sql
SELECT b.title, a.name as author_name, b.genres
FROM books b
JOIN authors a ON b.author_id = a.id
WHERE 'Dystopian' = ANY(b.genres);
```

#### Library Statistics
```sql
SELECT 
    COUNT(*) as total_books,
    COUNT(CASE WHEN available = TRUE THEN 1 END) as available_books,
    AVG(published_year) as avg_publication_year
FROM books;
```

## Running Queries

### Using pgAdmin
1. Open pgAdmin and connect to your PostgreSQL server
2. Navigate to the LibraryDB database
3. Open the Query Tool (SQL Editor)
4. Copy and paste the SQL commands from the respective files
5. Execute the queries using F5 or the Execute button

### Using psql Command Line
```bash
# Connect to the database
psql -U postgres -d LibraryDB

# Run SQL files
\i 01_database_setup.sql
\i 02_insert_sample_data.sql
\i 03_read_operations.sql
\i 04_update_operations.sql
\i 05_delete_operations.sql
\i 06_advanced_queries.sql

# Run individual queries
SELECT * FROM books;
```

## Sample Data

The system comes pre-loaded with sample data including:

### Authors (10)
- George Orwell (British, 1903-1950)
- Harper Lee (American, 1926-2016)
- F. Scott Fitzgerald (American, 1896-1940)
- Aldous Huxley (British, 1894-1963)
- J.D. Salinger (American, 1919-2010)
- Herman Melville (American, 1819-1891)
- Jane Austen (British, 1775-1817)
- Leo Tolstoy (Russian, 1828-1910)
- Fyodor Dostoevsky (Russian, 1821-1881)
- J.R.R. Tolkien (British, 1892-1973)

### Books (10)
- 1984 by George Orwell (1949)
- To Kill a Mockingbird by Harper Lee (1960)
- The Great Gatsby by F. Scott Fitzgerald (1925)
- Brave New World by Aldous Huxley (1932)
- The Catcher in the Rye by J.D. Salinger (1951)
- Moby-Dick by Herman Melville (1851)
- Pride and Prejudice by Jane Austen (1813)
- War and Peace by Leo Tolstoy (1869)
- Crime and Punishment by Fyodor Dostoevsky (1866)
- The Hobbit by J.R.R. Tolkien (1937)

### Patrons (10)
- Alice Johnson, Bob Smith, Carol White, David Brown, Eve Davis
- Frank Moore, Grace Miller, Hank Wilson, Ivy Taylor, Jack Anderson

## Key SQL Concepts Demonstrated

1. **Table Creation**: Primary keys, foreign keys, data types
2. **Relationships**: One-to-many relationships between authors and books
3. **Array Data Types**: Genres and borrowed_books as arrays
4. **Indexes**: Performance optimization for common queries
5. **CASCADE Operations**: Automatic deletion of related records
6. **Complex Queries**: JOINs, subqueries, aggregations
7. **Array Operations**: Array append, remove, and search operations
8. **Bulk Operations**: Mass updates and deletions
9. **Statistical Queries**: COUNT, AVG, MIN, MAX functions
10. **Pattern Matching**: ILIKE for case-insensitive searches

## Performance Considerations

- Indexes are created on frequently queried columns
- Foreign key constraints ensure data integrity
- Array operations are optimized for patron book tracking
- Queries are structured for efficient execution

## Troubleshooting

### Common Issues

1. **Permission Denied**: Ensure you have proper database privileges
2. **Table Already Exists**: Use `IF NOT EXISTS` in CREATE TABLE statements
3. **Foreign Key Violations**: Check that referenced records exist before insertion
4. **Array Operations**: Ensure array syntax is correct for your PostgreSQL version

### Reset Database
To start fresh, drop and recreate the database:
```sql
DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB;
```

## Future Enhancements

Potential improvements for the system:
- Add borrowing dates and due dates
- Implement fine calculation for overdue books
- Add book reservations system
- Create user authentication and roles
- Add book ratings and reviews
- Implement full-text search capabilities
- Add data backup and recovery procedures

## License

This project is created for educational purposes as part of a PostgreSQL learning exercise.

## Contact

For questions or issues with this Library Management System, please refer to the project documentation or contact the development team.
