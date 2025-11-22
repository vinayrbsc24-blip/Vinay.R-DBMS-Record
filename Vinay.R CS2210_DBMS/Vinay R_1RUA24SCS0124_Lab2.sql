-- ======================================================================
-- Lab Experiment 02 – Implementation of DML Commands in SQL
-- ======================================================================

-- Objective:
-- To implement DML (Data Manipulation Language) commands such as 
-- INSERT, UPDATE, and DELETE using suitable examples.

-- Scenario:
-- You are managing a database for a library with two tables: Books and Members.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS LibraryDB;
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- ======================================================================
-- Task 01: Create Tables
-- Create Books and Members tables as per given structure.

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    published_year YEAR,
    available_copies INT,
    total_copies INT,
    genre VARCHAR(50),
    ISBN VARCHAR(20)
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    membership_date DATE,
    membership_type VARCHAR(20),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(100)
);

-- write the query here to verify the creation
SHOW TABLES;


-- WRITE YOUR OUTPUT BELOW
# Tables_in_librarydb
#'books'
#'members'



-- ======================================================================
-- Task 02: Integrity Constraints
-- Ensure that available_copies is always less than or equal to total_copies.

-- WRITE YOUR QUERY BELOW
ALTER TABLE Books
ADD CONSTRAINT chk_copies CHECK (available_copies <= total_copies);


-- OUTPUT:
-- (Display confirmation message or describe constraint added.)
-- WRITE YOUR OUTPUT BELOW
#Query OK, 0 rows affected (0.01 sec)
#(Constraint added successfully)


-- ======================================================================
-- Task 03: Insert a New Book
-- Scenario: Insert a record for the new book titled 
-- '1984_The Black Swan' by George Orwell (published in 1949, 4 copies available).
-- WRITE YOUR QUERY BELOW
INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian', '9780451524935');
SELECT * FROM Books;


-- OUTPUT:
-- (Run SELECT * FROM Books; to verify insertion)
-- WRITE YOUR OUTPUT BELOW
# book_id, title, author, published_year, available_copies, total_copies, genre, ISBN
#'1', '1984_The Black Swan', 'George Orwell', 1949, '4', '4', 'Dystopian', '9780451524935'



-- ======================================================================
-- Task 04: Add New Members
-- Scenario:
-- Member 1: David Lee, Membership Date – 2024-04-15, Membership Type – Platinum
-- Member 2: Emma Wilson, Membership Date – 2024-05-22, Membership Type – Silver
-- WRITE YOUR QUERIES BELOW
INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES 
('David', 'Lee', '2024-04-15', 'Platinum', NULL, NULL, NULL),
('Emma', 'Wilson', '2024-05-22', 'Silver', NULL, NULL, NULL);
SELECT * FROM Members;



-- OUTPUT:
-- (Run SELECT * FROM Members; to verify insertion)
-- WRITE YOUR OUTPUT BELOW
# member_id, first_name, last_name, membership_date, membership_type, email, phone_number, address
#'1', 'David', 'Lee', '2024-04-15', 'Platinum', NULL, NULL, NULL
#'2', 'Emma', 'Wilson', '2024-05-22', 'Silver', NULL, NULL, NULL


-- ======================================================================
-- Task 05: Update Book Details
-- Scenario: The library has acquired 2 additional copies of the book '1984'.
-- Update the record accordingly.
-- WRITE YOUR QUERY BELOW
UPDATE Books
SET available_copies = available_copies + 2,
    total_copies = total_copies + 2
WHERE title = '1984_The Black Swan';
SELECT * FROM Books WHERE title = '1984_The Black Swan';


-- OUTPUT:
-- (Run SELECT * FROM Books; to check updated copies)
-- WRITE YOUR OUTPUT BELOW
# book_id, title, author, published_year, available_copies, total_copies, genre, ISBN
#'1', '1984_The Black Swan', 'George Orwell', 1949, '6', '6', 'Dystopian', '9780451524935'



-- ======================================================================
-- Task 06: Modify a Member's Information
-- Scenario: Emma Wilson has upgraded her membership from 'Silver' to 'Gold'.
-- WRITE YOUR QUERY BELOW
UPDATE Members
SET membership_type = 'Gold'
WHERE first_name = 'Emma' AND last_name = 'Wilson';
SELECT * FROM Members WHERE first_name = 'Emma' AND last_name = 'Wilson';


-- OUTPUT:
-- (Run SELECT * FROM Members; to check updated membership)
-- WRITE YOUR OUTPUT BELOW
# member_id, first_name, last_name, membership_date, membership_type, email, phone_number, address
#'2', 'Emma', 'Wilson', '2024-05-22', 'Gold', NULL, NULL, NULL



-- ======================================================================
-- Task 07: Delete a Book Record
-- Scenario: The book '1984_The Black Swan' is no longer available in the library.
-- Remove it from the database.
-- WRITE YOUR QUERY BELOW
DELETE FROM Books
WHERE title = '1984_The Black Swan';
SELECT * FROM Books;


-- OUTPUT:
-- (Run SELECT * FROM Books; to verify deletion)
-- WRITE YOUR OUTPUT BELOW

# book_id, title, author, published_year, available_copies, total_copies, genre, ISBN


-- ======================================================================
-- Task 08: Remove a Member
-- Scenario: David Lee has canceled his membership. Remove his record.
-- WRITE YOUR QUERY BELOW
DELETE FROM Members
WHERE first_name = 'David' AND last_name = 'Lee';
SELECT * FROM Members;


-- OUTPUT:
-- (Run SELECT * FROM Members; to verify deletion)
-- WRITE YOUR OUTPUT BELOW

# member_id, first_name, last_name, membership_date, membership_type, email, phone_number, address
#'2', 'Emma', 'Wilson', '2024-05-22', 'Gold', NULL, NULL, NULL


-- ======================================================================
-- Extension (Optional)
-- Task: Create a Borrowing table to track which members have borrowed which books.
-- Include foreign keys referencing Books(book_id) and Members(member_id).
-- WRITE YOUR TABLE CREATION QUERY BELOW


-- OUTPUT:
-- (Run DESC Borrowing; to verify structure)
-- WRITE YOUR OUTPUT BELOW



-- ======================================================================
-- END OF EXPERIMENT 02
-- ======================================================================