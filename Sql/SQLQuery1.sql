-- Count total rows in both tables

SELECT COUNT(*)
FROM dbo.online_retail_II;

SELECT COUNT(*)
FROM dbo.[online_retail_II page 2];

-- check top 20 of the table
Select Top 20
  InvoiceDate
from dbo.online_retail_II

-- Convert the Date in same format
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS ConvertedRecords,
    COUNT(*) - COUNT(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS FailedRecords
FROM dbo.online_retail_II;

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS ConvertedRecords,
    COUNT(*) - COUNT(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS FailedRecords
FROM dbo.[online_retail_II page 2];

-- Checking the Format of the table
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'online_retail_II'
AND COLUMN_NAME = 'InvoiceDate';


-- Finding the first and last order date to seprate for future analysis
SELECT
    MIN(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS FirstDate,
    MAX(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS LastDate
FROM dbo.online_retail_II;

SELECT
    MIN(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS FirstDate,
    MAX(TRY_CONVERT(datetime2, InvoiceDate, 105)) AS LastDate
FROM dbo.[online_retail_II page 2];

-- Inspect table Structure 

Select
column_name,
Data_type,
CHARACTER_MAXIMUM_LENGTH
from Information_schema.columns
where table_name='online_retail_II'
order by ordinal_position;

Select
column_name,
Data_type,
CHARACTER_MAXIMUM_LENGTH
from Information_schema.columns
where table_name='online_retail_II page 2'
order by ordinal_position;

