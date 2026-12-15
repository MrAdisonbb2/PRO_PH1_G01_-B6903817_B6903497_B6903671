/* =========================================================
   DatabaseG01.sql  -  Wellmeadows Hospital (Module 3: Medication)
   DDL generated from the Data Dictionary in DocumentG01
   ========================================================= */

-- 1) Database
IF DB_ID('WellmeadowsG01') IS NULL
    CREATE DATABASE WellmeadowsG01;
GO
USE WellmeadowsG01;
GO

-- 2) Drop tables (child tables first)
DROP TABLE IF EXISTS PatientAllocation;
DROP TABLE IF EXISTS Patient_medication;
DROP TABLE IF EXISTS Ward;
DROP TABLE IF EXISTS Pharmaceutical_supplies;
DROP TABLE IF EXISTS Patient;
GO

-- 3) Create tables (parent tables first)
CREATE TABLE Patient (
    patient_number    CHAR(6)       NOT NULL,
    first_name        VARCHAR(50)   NOT NULL,
    last_name         VARCHAR(50)   NOT NULL,
    address           VARCHAR(MAX)  NOT NULL,
    telephone_number  CHAR(10)      NOT NULL,
    date_of_birth     DATE          NOT NULL,
    sex               VARCHAR(6)    NULL,
    marital_status    VARCHAR(7)    NULL,
    date_registered   DATE          NOT NULL,
    CONSTRAINT PK_Patient PRIMARY KEY (patient_number)
);

CREATE TABLE Pharmaceutical_supplies (
    drug_number      CHAR(5)       NOT NULL,
    drug_name        VARCHAR(50)   NOT NULL,
    description      VARCHAR(50)   NOT NULL,
    dosage           VARCHAR(10)   NOT NULL,
    method_of_admin  VARCHAR(20)   NOT NULL,
    quantity         INT           NOT NULL,
    reorder_level    INT           NOT NULL,
    cost_per_unit    DECIMAL(7,2)  NOT NULL,
    CONSTRAINT PK_Pharmaceutical_supplies PRIMARY KEY (drug_number),
    CONSTRAINT CK_Pharmaceutical_supplies_quantity CHECK (quantity >= 0),
    CONSTRAINT CK_Pharmaceutical_supplies_reorder_level CHECK (reorder_level >= 0),
    CONSTRAINT CK_Pharmaceutical_supplies_cost_per_unit CHECK (cost_per_unit >= 0)
);

CREATE TABLE Ward (
    ward_number  TINYINT      NOT NULL,
    ward_name    VARCHAR(30)  NOT NULL,
    CONSTRAINT PK_Ward PRIMARY KEY (ward_number)
);

CREATE TABLE Patient_medication (
    patient_number  CHAR(6)  NOT NULL,
    drug_number     CHAR(5)  NOT NULL,
    units_per_day   TINYINT  NOT NULL,
    start_date      DATE     NOT NULL,
    finish_date     DATE     NULL,
    CONSTRAINT PK_Patient_medication PRIMARY KEY (patient_number, drug_number, start_date),
    CONSTRAINT FK_PatientMedication_Patient FOREIGN KEY (patient_number)
        REFERENCES Patient(patient_number),
    CONSTRAINT FK_PatientMedication_Drug FOREIGN KEY (drug_number)
        REFERENCES Pharmaceutical_supplies(drug_number),
    CONSTRAINT CK_Patient_medication_dates CHECK (finish_date >= start_date)
);

CREATE TABLE PatientAllocation (
    patient_number  CHAR(6)      NOT NULL,
    ward_number     TINYINT      NOT NULL,
    bed_number      VARCHAR(10)  NOT NULL,
    CONSTRAINT PK_PatientAllocation PRIMARY KEY (patient_number, ward_number),
    CONSTRAINT FK_PatientAllocation_Patient FOREIGN KEY (patient_number)
        REFERENCES Patient(patient_number),
    CONSTRAINT FK_PatientAllocation_Ward FOREIGN KEY (ward_number)
        REFERENCES Ward(ward_number)
);
GO

-- 4) Sample data (parent tables first)
-- Codes: Patient = P00001..., Drug = 5-digit numbers as in the case study (10223, 10334, ...), Ward = case-study style numbers (11, 12, ...)
-- Records for P00001 follow Figure B.5 (Robert MacDonald, Ward 11, Bed 84)

INSERT INTO Patient (patient_number, first_name, last_name, address, telephone_number,
                     date_of_birth, sex, marital_status, date_registered) VALUES
('P00001', 'Robert', 'MacDonald', '18 Tay Street, Edinburgh, EH4 2AB',                  '0131334512', '1940-03-15', 'Male',   'Married', '2004-03-20'),
('P00002', 'Anne',   'Phelps',    '44 North Bridges, Cannonmills, Edinburgh, EH1 5GH',  '0131332411', '1933-12-12', 'Female', 'Single',  '2004-02-21'),
('P00003', 'Steven', 'Parks',     '7 Glen Terrace, Edinburgh, EH3 9QL',                 '0131339612', '1938-07-02', 'Male',   'Married', '2004-01-10'),
('P00004', 'David',  'Black',     '12 Princes Street, Edinburgh, EH2 2AN',              '0131334909', '1945-05-21', 'Male',   NULL,      '2004-01-11'),
('P00005', 'Ian',    'Thomson',   '9 Apple Drive, Broxburn, EH52 5AA',                  '0150667676', '1936-11-30', 'Male',   'Single',  '2004-01-12'),
('P00006', 'Carol',  'Cummings',  '15 High Street, Edinburgh, EH1 1SR',                 '0131334567', '1942-08-09', 'Female', 'Married', '2004-01-15');

INSERT INTO Pharmaceutical_supplies (drug_number, drug_name, description, dosage,
                                     method_of_admin, quantity, reorder_level, cost_per_unit) VALUES
('10223', 'Morphine',     'Pain killer',          '10mg/ml',  'Oral',      200,  50, 27.75),
('10334', 'Tetracycline', 'Antibiotic',           '0.5mg/ml', 'IV',        150,  40, 12.50),
('10445', 'Paracetamol',  'Pain killer',          '500mg',    'Oral',      500, 100,  1.20),
('10556', 'Amoxicillin',  'Antibiotic',           '250mg',    'Oral',      300,  80,  3.45),
('10667', 'Insulin',      'Blood sugar control',  '100U/ml',  'Injection', 120,  30, 45.00);

INSERT INTO Ward (ward_number, ward_name) VALUES
(11, 'Orthopaedic'),
(12, 'Cardiology'),
(13, 'Neurology'),
(14, 'Geriatrics'),
(15, 'Respiratory');

INSERT INTO Patient_medication (patient_number, drug_number, units_per_day, start_date, finish_date) VALUES
('P00001', '10223', 50, '2004-03-24', '2004-04-24'),
('P00001', '10334', 10, '2004-03-24', '2004-04-17'),
('P00001', '10223', 10, '2004-04-25', '2004-05-02'),
('P00002', '10445',  3, '2004-02-22', '2004-03-01'),
('P00003', '10556',  2, '2004-01-12', NULL),
('P00005', '10667',  1, '2004-01-13', '2004-02-13');

INSERT INTO PatientAllocation (patient_number, ward_number, bed_number) VALUES
('P00001', 11, '84'),
('P00002', 12, '12'),
('P00003', 11, '79'),
('P00004', 13, '80'),
('P00005', 14, '87'),
('P00006', 11, '84');
GO

-- 5) DROP script (remove the whole database)
-- To use: select the lines below, uncomment them (Ctrl+K, Ctrl+U in SSMS) and run.
-- USE master;
-- GO
-- IF DB_ID('WellmeadowsG01') IS NOT NULL
-- BEGIN
--     ALTER DATABASE WellmeadowsG01 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;  -- disconnect other users first
--     DROP DATABASE WellmeadowsG01;
-- END
-- GO