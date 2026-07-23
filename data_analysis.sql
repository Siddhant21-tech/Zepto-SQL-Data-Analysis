--Data cleaning 

--product with price = 0

SELECT * from zepto
where mrp = 0 or discountedsellingprice = 0;

DELETE from zepto 
WHERE mrp = 0;

--convert paise to rupees4
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

SELECT mrp, discountedsellingprice FROM zepto;
