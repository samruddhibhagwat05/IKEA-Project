-- Checking and Confirming

select count(*) as total_rows from dbo.CombinedRetailData;
select count(*) as failed_dates from dbo.CombinedRetailData where InvoiceDate Is Null;
select count(*) as failed_prices from dbo.CombinedRetailData where Price Is Null;