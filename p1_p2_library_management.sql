-- =====================================================================
-- goit-rdb-hw-04
-- Part 1: Create LibraryManagement schema and tables
-- Part 2: Insert sample data
-- =====================================================================

DROP DATABASE IF EXISTS LibraryManagement;
CREATE DATABASE LibraryManagement
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE LibraryManagement;

-- ---------------------------------------------------------------------
-- Task 1: DDL
-- ---------------------------------------------------------------------

CREATE TABLE authors (
    author_id   INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE genres (
    genre_id   INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id        INT NOT NULL,
    genre_id         INT NOT NULL,
    CONSTRAINT fk_books_author
        FOREIGN KEY (author_id) REFERENCES authors (author_id),
    CONSTRAINT fk_books_genre
        FOREIGN KEY (genre_id)  REFERENCES genres  (genre_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE users (
    user_id  INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email    VARCHAR(150) NOT NULL UNIQUE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

CREATE TABLE borrowed_books (
    borrow_id   INT AUTO_INCREMENT PRIMARY KEY,
    book_id     INT  NOT NULL,
    user_id     INT  NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    CONSTRAINT fk_borrowed_book
        FOREIGN KEY (book_id) REFERENCES books (book_id),
    CONSTRAINT fk_borrowed_user
        FOREIGN KEY (user_id) REFERENCES users (user_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Task 2: Sample data (2 rows per table, FK-consistent)
-- ---------------------------------------------------------------------

INSERT INTO authors (author_name) VALUES
    ('George Orwell'),
    ('J. R. R. Tolkien');

INSERT INTO genres (genre_name) VALUES
    ('Dystopia'),
    ('Fantasy');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
    ('1984',       1949, 1, 1),
    ('The Hobbit', 1937, 2, 2);

INSERT INTO users (username, email) VALUES
    ('alice', 'alice@example.com'),
    ('bob',   'bob@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
    (1, 1, '2026-04-01', '2026-04-15'),
    (2, 2, '2026-04-10',  NULL);

-- Verification queries
SELECT * FROM authors;
SELECT * FROM genres;
SELECT * FROM books;
SELECT * FROM users;
SELECT * FROM borrowed_books;
