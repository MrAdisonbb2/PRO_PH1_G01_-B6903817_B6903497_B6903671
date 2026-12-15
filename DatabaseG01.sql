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
    CONSTRAINT PK_Pharmaceutical_supplies PRIMARY KEY (drug_number)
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
    CONSTRAINT FK_PatientMedication_Patient FOREIGN KEY (patient_number)
        REFERENCES Patient(patient_number),
    CONSTRAINT FK_PatientMedication_Drug FOREIGN KEY (drug_number)
        REFERENCES Pharmaceutical_supplies(drug_number)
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

-- 4) Sample data (INSERT) - to be added: at least 5 rows per table
