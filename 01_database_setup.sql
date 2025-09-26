-- Library Management System - Database Setup
-- Sprint 1: Project Setup

-- Create the LibraryDB database
-- Note: This command should be run as a superuser or database administrator
-- CREATE DATABASE LibraryDB;

-- Connect to the LibraryDB database
-- \c LibraryDB;

-- Create Authors table
CREATE TABLE IF NOT EXISTS authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    nationality VARCHAR(100),
    birth_year INTEGER,
    death_year INTEGER
);

-- Create Books table
CREATE TABLE IF NOT EXISTS books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author_id INTEGER REFERENCES authors(id) ON DELETE CASCADE,
    genres TEXT[],
    published_year INTEGER,
    available BOOLEAN DEFAULT TRUE
);

-- Create Patrons table
CREATE TABLE IF NOT EXISTS patrons (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    borrowed_books INTEGER[] DEFAULT '{}'
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_books_author_id ON books(author_id);
CREATE INDEX IF NOT EXISTS idx_books_title ON books(title);
CREATE INDEX IF NOT EXISTS idx_books_available ON books(available);
CREATE INDEX IF NOT EXISTS idx_books_published_year ON books(published_year);
CREATE INDEX IF NOT EXISTS idx_authors_name ON authors(name);
CREATE INDEX IF NOT EXISTS idx_patrons_email ON patrons(email);

-- Display table creation confirmation
SELECT 'Database setup completed successfully!' as status;
