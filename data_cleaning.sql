--count the number of rows

SELECT count(*) from zepto;

--sample Data

Select * from zepto
LIMIT 10;

--null values

SELECT * from zepto
where name IS null
OR
category IS null
OR
mrp IS null
OR
discountPercent IS null
OR
availablequantity IS null
OR
discountedsellingprice IS null
OR
weightingms IS null
OR
outofstock IS null
OR
quantity IS null

--different product category

SELECT distinct category
from zepto
order by category

--product in stock

SELECT outOfStock, count(sku_id)
FROM zepto
GROUP BY outOfStock

--Product name present multiple times
SELECT name, COUNT(sku_id) as "Number of SKUs"
FROM zepto
Group by name
having count(sku_id) > 1
ORDER BY count(sku_id) Desc
