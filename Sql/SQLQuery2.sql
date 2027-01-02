SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    TRY_CONVERT(datetime2, InvoiceDate, 105) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID,
    Country,
    '2009-2010' AS SourceSheet
FROM dbo.online_retail_II

UNION ALL

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,
    TRY_CONVERT(datetime2, InvoiceDate, 105) AS InvoiceDate,
    TRY_CONVERT(decimal(10,2), Price) AS Price,
    Customer_ID,
    Country,
    '2010-2011' AS SourceSheet
FROM dbo.[online_retail_II page 2];