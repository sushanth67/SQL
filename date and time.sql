select orderid,orderdate,shipdate,creationtime,
--datetrunc
datetrunc(MINUTE,creationtime)as trunc_sec,
datetrunc(YEAR,creationtime)as trunc_hour,
--datename
datename(MONTH,shipdate) as shipping_date,
datename(WEEKDAY,ShipDate) as ship_week,
--datepart
datepart(month,shipdate) as shipping_month,
datepart(HOUR,creationtime) as CT_hour,
datepart(QUARTER,creationtime) as CT_quarter,
datepart(WEEKDAY,creationtime) as CT_weekday,
datepart(week,creationtime) as CTweek
from sales.orders;

select datename(month,orderdate),
count(*) nooforderes
from sales.orders
group by datename(month,OrderDate);

--format
select orderID,creationtime,
format(creationtime,'MM-dd-yyyy') as usa_format,
format(creationtime,'dd-MM-yyyy') as europe_format,
format(creationtime,'ddd') as ddd,
format(creationtime,'dddd') as dddd,
format(creationtime,'MM') as MM,
format(creationtime,'MMM') as MMM,
format(creationtime,'MMMM') as MMMM
from sales.orders;

--format
select
orderID,creationtime,
'Day ' +format(creationtime,'dd MMM')+
' Q' + Datename(QUARTER,creationtime) + ' '+
format(creationtime,'yyyy HH:mm:ss tt') as customformat
from sales.Orders;

--cast
select creationtime,
cast('123'as int) as [string to int],
cast('2025-08-25' as date) [string to date],
cast(123 as varchar)[int to varchar],
cast('2025-08-25' as datetime2) [string to date],
cast(creationtime as date) as [datetime to date]
from sales.Orders

--convert
select
convert(int,'123') as [string to int],
convert(date ,'2025-12-20')as [string to date],
creationtime ,
convert(date,creationtime) as [ datetime to date],
convert(varchar,creationtime,32) as [ usa standard style:32]
from sales.Orders

--datediff
select
employeeID,
Birthdate,
datediff(YEAR,BirthDate,getdate()) as age
from sales.Employees;

-- find the avg shipping duration in days for each month
select
month(orderdate) as orderdate,
avg(datediff(DAY,orderdate,shipdate)) as shippingdate
from sales.orders
group by month(orderdate) ;

--datediff
--time gap analysis
-- find the no of days between each order and the previous order
select orderid,orderdate as currentorderdate,
lag(orderdate) over(order by orderdate) previousorderdate,
datediff(DAY,lag(orderdate)over(order by orderdate),OrderDate) as noofdays
from sales.Orders;

--isdate
select orderdate,
--cast (orderdate as date) orderdate
isdate(orderdate),
case when isdate(orderdate) = 1 then cast(orderdate as date)
  else '9999-01-01'
end neworderdate
from(
select '2025-08-21' as orderdate union
select '2025-08-22'union
select '2025-08-23'union
select '2025-08'
)t
