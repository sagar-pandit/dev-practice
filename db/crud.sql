-- Step 1: create the sample database (run once)
IF DB_ID(N'SampleDb') IS NULL
    CREATE DATABASE SampleDb;
GO

USE SampleDb;
GO

-- Step 2: create a table (run once)
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
    CREATE TABLE dbo.Customers (
        Id        INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(50)  NOT NULL,
        LastName  NVARCHAR(50)  NOT NULL,
        Email     NVARCHAR(150) NULL,
        CreatedAt DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME()
    );
GO

-- CREATE
INSERT INTO dbo.Customers (FirstName, LastName, Email)
VALUES (N'Ada',  N'Lovelace', N'ada@example.com'),
       (N'Alan', N'Turing',   N'alan@example.com');
GO

-- READ
SELECT Id, FirstName, LastName, Email, CreatedAt
FROM dbo.Customers;
GO

-- UPDATE
UPDATE dbo.Customers
SET Email = N'ada.lovelace@example.com'
WHERE Id = 1;
GO

-- DELETE
DELETE FROM dbo.Customers
WHERE Id = 2;
GO

-- Confirm the result
SELECT Id, FirstName, LastName, Email FROM dbo.Customers;
GO