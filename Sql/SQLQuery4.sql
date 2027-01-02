-- Check Missing Values CuatomerId

select count(*) as missing_customerID
From dbo.CombinedRetailData where Customer_ID is Null;

-- Check Missing Descriptions
Select count(*) as missing_descriptions
from dbo.CombinedRetailData where Description IS NULL;

-- Check Missing InvoiceDates
Select count(*) as total_records,
sum(case when InvoiceDate is Null then 1 else 0 End ) as missing_values
from dbo.CombinedRetailData;

-- check missing prices
select count(*) as total_records,
sum(case when price is NUll then 1 else 0 end) as missing_prices
from dbo.CombinedRetailData;

-- Negative or Zero Quantity
select count(*) as total_records,
sum(case when Quantity<=0 then 1 else 0 end) as neg_qty
from dbo.CombinedRetailData;

-- Duplicates
Select Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country,
    count(*) as duplicates
FROM dbo.CombinedRetailData
group by Invoice,StockCode,Description,Quantity,InvoiceDate,Price,Customer_ID,Country
having count(*)>1
order by duplicates desc;

-- Inspect 20 records are same if yes then they are duplicates and need to be removed

SELECT *
FROM dbo.CombinedRetailData
WHERE Invoice = '555524'
  AND StockCode = '22698'
ORDER BY InvoiceDate;

-- Check the original source tables:We need to find out whether these repetitions were already present in the downloaded Excel data or appeared during our combination process.
SELECT COUNT(*) AS MatchingRecords
FROM dbo.online_retail_II
WHERE Invoice = '555524'
  AND StockCode = '22698';

SELECT COUNT(*) AS MatchingRecords
FROM dbo.[online_retail_II page 2]
WHERE Invoice = '555524'
  AND StockCode = '22698';

