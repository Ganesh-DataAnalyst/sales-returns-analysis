/*C. Date Behaviour

What you must do:

Orders per month
Yearly sales trend
Monthly sales trend
Seasonal trends (Q1, Q2, Q3, Q4)*/

select * from orders_table;

#orders per month#
select month(order_Date) as Total_orders_per_month, count(Order_Id) from orders_table  group by Total_orders_per_month ;

#yearly sales trend#

select year(order_Date) as yearly_sales, sum(sales) from orders_table group by yearly_sales;

#Monthly sales trend#

select monthname(order_Date) as Monthly_sales, sum(sales) from orders_table group by Monthly_sales order by Monthly_sales;

#Seasonal trends (Q1, Q2, Q3, Q4)#
SELECT QUARTER(order_date) AS quarter, SUM(sales) AS total_sales
FROM orders_table
GROUP BY quarter
ORDER BY quarter;





