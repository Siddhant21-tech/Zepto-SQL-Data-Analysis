--Q1. Find the top 10 best-value products based on the discount percentage

SELECT distinct name, mrp, discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--Q2. What are the Products with High mrp but Out of Stock

SELECT DISTINCT name, mrp
FROM zepto
where outofstock = TRUE and mrp > 300
ORDER BY mrp DESC;

--Q3. Calculate estimate revenue of each category

SELECT category,
SUM(discountedsellingprice * availablequantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue DESc

--Q4. Find all products where mrp is greater than $500 and discount is less than 10.

SELECT DISTINCT name, mrp, discountPercent
FROM zepto
where mrp > 500 and discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC

--Q5. Identify the top 5 categories offering the highest average discount percent.

SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category 
ORDER BY avg_discount DESC
LIMIT 5
--Q6. Find the price per gram from products above the 100g and sort by best value.

SELECT DISTINCT name, weightInGms, discountedSellingPrice,
discountedSellingPrice/weightInGms AS price_per_grm
FROM zepto
where weightInGms >=100
order by price_per_grm desc

--Q7. Group the product into categories like low,medium,bulk.

SELECT 	DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
From zepto

--Q8. What is the Total Inventory Weight Per Category

SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight DESC
