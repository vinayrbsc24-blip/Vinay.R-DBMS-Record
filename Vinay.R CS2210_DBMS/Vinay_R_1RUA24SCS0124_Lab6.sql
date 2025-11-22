-- ======================================================================
-- Lab Experiment – GROUP BY, HAVING, ORDER BY and INDEXING
-- ======================================================================

-- Objective:
-- 1. To understand and apply the SQL GROUP BY clause to group rows based on column values and perform aggregate operations.
-- 2. To explore the HAVING clause for filtering grouped data post aggregation.
-- 3. To use the ORDER BY clause to sort query results in ascending or descending order.
-- 4. To implement Indexing in SQL for improving query performance.

-- ======================================================================
-- Step 1: Create Database
DROP DATABASE IF EXISTS HospitalDB;
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- ======================================================================
-- Step 2: Create Tables
-- Create the relational schema for Patients and Visits.

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- OUTPUT:
-- (After creating tables, run DESC Patients; and DESC Visits; to verify structure.)
-- WRITE YOUR OUTPUT BELOW
DESC Patients;
# Field, Type, Null, Key, Default, Extra
#'patient_id', 'int', 'NO', 'PRI', NULL, 'auto_increment'
#'patient_name', 'varchar(50)', 'YES', '', NULL, ''
#'age', 'int', 'YES', '', NULL, ''
#'gender', 'varchar(10)', 'YES', '', NULL, ''

DESC Visits;
# Field, Type, Null, Key, Default, Extra
#'visit_id', 'int', 'NO', 'PRI', NULL, 'auto_increment'
#'patient_id', 'int', 'YES', 'MUL', NULL, ''
#'visit_date', 'date', 'YES', '', NULL, ''
#'doctor_id', 'int', 'YES', '', NULL, ''
#'diagnosis', 'varchar(100)', 'YES', '', NULL, ''
#'treatment_cost', 'decimal(10,2)', 'YES', '', NULL, ''

-- ======================================================================
-- Step 3: Insert Sample Data
-- Insert sample records into both tables.
-- Add at least 5 patients and 8–10 visit records with varying diagnoses and treatment costs.
-- WRITE YOUR QUERIES BELOW
INSERT INTO Patients (patient_name, age, gender) VALUES
('Alice Johnson', 30, 'Female'),
('Bob Smith', 45, 'Male'),
('Charlie Brown', 29, 'Male'),
('Diana Prince', 35, 'Female'),
('Ethan Hunt', 50, 'Male');

INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(1, '2025-01-10', 101, 'Flu', 150.00),
(1, '2025-03-15', 102, 'Allergy', 250.00),
(2, '2025-02-20', 103, 'Diabetes', 400.00),
(3, '2025-04-05', 101, 'Flu', 180.00),
(4, '2025-05-12', 104, 'Infection', 220.00),
(5, '2025-06-18', 105, 'Fracture', 800.00),
(2, '2025-07-23', 103, 'Diabetes', 450.00),
(3, '2025-08-30', 101, 'Allergy', 300.00),
(5, '2025-09-14', 104, 'Fracture', 950.00),
(4, '2025-10-01', 102, 'Infection', 180.00);


-- OUTPUT:
-- (Run SELECT * FROM Patients; and SELECT * FROM Visits; to verify inserted data.)
-- WRITE YOUR OUTPUT BELOW
SELECT * FROM Patients;
# patient_id, patient_name, age, gender
#'1', 'Alice Johnson', '30', 'Female'
#'2', 'Bob Smith', '45', 'Male'
#'3', 'Charlie Brown', '29', 'Male'
#'4', 'Diana Prince', '35', 'Female'
#'5', 'Ethan Hunt', '50', 'Male'

SELECT * FROM Visits;
# visit_id, patient_id, visit_date, doctor_id, diagnosis, treatment_cost
#'11', '1', '2025-01-10', '101', 'Flu', '150.00'
#'12', '1', '2025-03-15', '102', 'Allergy', '250.00'
#'13', '2', '2025-02-20', '103', 'Diabetes', '400.00'
#'14', '3', '2025-04-05', '101', 'Flu', '180.00'
#'15', '4', '2025-05-12', '104', 'Infection', '220.00'
#'16', '5', '2025-06-18', '105', 'Fracture', '800.00'
#'17', '2', '2025-07-23', '103', 'Diabetes', '450.00'
#'18', '3', '2025-08-30', '101', 'Allergy', '300.00'
#'19', '5', '2025-09-14', '104', 'Fracture', '950.00'
#'20', '4', '2025-10-01', '102', 'Infection', '180.00'

-- ======================================================================
-- QUICK INTRODUCTION (for notes)
-- GROUP BY: Groups rows sharing a value and performs aggregate functions like SUM(), COUNT(), AVG().
-- HAVING: Filters grouped data after aggregation.
-- ORDER BY: Sorts query results (ASC by default, DESC for descending order).
-- INDEXING: Improves query performance by creating a quick lookup on key columns.

-- ======================================================================
-- STUDENT ACTIVITY TASKS
-- ======================================================================

-- Task 1: Grouping Data by Diagnosis
-- Group the data based on diagnosis and calculate the average treatment cost for each diagnosis.
-- WRITE YOUR QUERY BELOW
SELECT diagnosis, AVG(treatment_cost) AS avg_cost
FROM Visits
GROUP BY diagnosis;


-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW
# diagnosis, avg_cost
#'Flu', '165.000000'
#'Allergy', '275.000000'
#'Diabetes', '425.000000'
#'Infection', '200.000000'
#'Fracture', '875.000000'



-- ======================================================================
-- Task 2: Filtering with HAVING Clause
-- Filter the grouped data to show only diagnoses where the average treatment cost is greater than 200.
-- WRITE YOUR QUERY BELOW
SELECT diagnosis, AVG(treatment_cost) AS avg_cost
FROM Visits
GROUP BY diagnosis
HAVING AVG(treatment_cost) > 200;



-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW
# diagnosis, avg_cost
#'Allergy', '275.000000'
#'Diabetes', '425.000000'
#'Fracture', '875.000000'



-- ======================================================================
-- Task 3: Sorting the Results
-- Sort the results from Task 1 in descending order of average treatment cost.
-- WRITE YOUR QUERY BELOW
SELECT diagnosis, AVG(treatment_cost) AS avg_cost
FROM Visits
GROUP BY diagnosis
ORDER BY avg_cost DESC;


-- OUTPUT:
-- WRITE YOUR OUTPUT BELOW
# diagnosis, avg_cost
#'Fracture', '875.000000'
#'Diabetes', '425.000000'
#'Allergy', '275.000000'
#'Infection', '200.000000'
#'Flu', '165.000000'



-- ======================================================================
-- Task 4: Optimizing with Indexes
-- Create an index on the patient_id column in the Visits table to improve performance.
-- Then run a query that retrieves all visits for a particular patient.
-- WRITE YOUR QUERIES BELOW
CREATE INDEX idx_patient_id ON Visits(patient_id);

-- Verify index
SHOW INDEX FROM Visits;



-- OUTPUT:
-- (Verify index creation using SHOW INDEX FROM Visits;)
SHOW INDEX FROM Visits;
-- WRITE YOUR OUTPUT BELOW
# Table, Non_unique, Key_name, Seq_in_index, Column_name, Collation, Cardinality, Sub_part, Packed, Null, Index_type, Comment, Index_comment, Visible, Expression
#'visits', '0', 'PRIMARY', '1', 'visit_id', 'A', '10', NULL, NULL, '', 'BTREE', '', '', 'YES', NULL
#'visits', '1', 'idx_patient_id', '1', 'patient_id', 'A', '5', NULL, NULL, 'YES', 'BTREE', '', '', 'YES', NULL



-- ======================================================================
-- END OF EXPERIMENT
-- ======================================================================