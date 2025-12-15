/*D. Customer Behaviour

Top 10 customers by sales
Top 10 customers by profit
Frequency of orders per customer
Average shipping cost per customer*/

select * from orders_table;

select o.Customer_ID, c.Customer_Name, sum(o.sales) as total_sales from orders_table  as o inner join customers as c on o.Customer_ID=c.Customer_ID group by Customer_ID, Customer_name order by total_sales desc limit 10;


select o.Customer_ID, c.Customer_Name, sum(o.profit) as total_profit from orders_table  as o inner join customers as c on o.Customer_ID=c.Customer_ID group by Customer_ID, Customer_name order by total_profit desc limit 10 ;

select o.Customer_ID, c.Customer_Name, count(o.Order_Id) as total_order_per_customer from orders_table as o inner join customers as c on o.Customer_ID=c.Customer_ID group by o.Customer_ID, c.Customer_Name;

select o.Customer_ID, c.Customer_Name, avg(shipping_cost) as average_shipping_cost_per_customer from orders_table as o inner join customers as c on o.Customer_ID=c.Customer_ID group by o.Customer_ID, c.Customer_Name;
