SELECT DISTINCT
    Invoice,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country
INTO dbo.CleanedRetailData
FROM dbo.CombinedRetailData;

Select * from  dbo.CleanedRetailData;