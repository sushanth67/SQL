--ROW_NUMBER(),RANK(),DENSE_RANK()
SELECT
OrderID,
ProductID,
sales,
ROW_NUMBER() OVER(ORDER BY Sales DESC) as salesrow_number,
RANK()		 over(ORDER BY sales DESC) as sales_rank,
DENSE_RANK() OVER(ORDER BY Sales DESC) AS sales_dense_rank
from sales.Orders

--Find the top highest sales for each product
SELECT * from
(
SELECT
	OrderID,
	ProductID,
	sales,
	ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY Sales DESC) AS RankByProduct
from sales.Orders
)T WHERE RankByProduct = 1

--bottom N-analysis
--Find the lowest 2 customers based  on  their total sales
SELECT * from
(
SELECT
	CustomerID,
	SUM(Sales) as total_sales,
	ROW_NUMBER() OVER(ORDER BY SUM(Sales)) as RankCustomers
from sales.orders
GROUP BY
CustomerID
)t where rankcustomers <= 2

--assign unique ID's to the rows of the 'orders Archive' table
Select
ROW_NUMBER() over(order by orderID) as uniqueID,
*
from sales.OrdersArchive

--Identify duplicate rows in the table 'orders Archive'
--and return a clean result without any results
select * FROM(
	select
	ROW_number() over (PARTITION BY OrderID ORDER BY CreationTime DESC) rn,
	*
	from sales.OrdersArchive
)t where rn = 1
