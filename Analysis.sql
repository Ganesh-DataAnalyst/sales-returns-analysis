/*STEP 4 — Deep Analysis

1. Product-Level Insights
Best-selling products
Most profitable products
Products causing losses
Sub-categories with highest returns*/

select * from orders_table;
select * from products;

select sum(o.sales)as best_selling, o.ProductID,p.ProductName from orders_table as o inner join products as p on o.ProductID=p.ProductID group by o.ProductID,p.ProductName order by best_selling desc limit 10;

select sum(o.profit)as Most_profit, o.ProductID,p.ProductName from orders_table as o inner join products as p on o.ProductID=p.ProductID group by o.ProductID,p.ProductName order by Most_profit desc limit 10;

select sum(o.profit) as total_loss, o.ProductID, p.ProductName
from orders_table as o
inner join products as p on o.ProductID = p.ProductID
group by o.ProductID, p.ProductName
having total_loss < 0
order by total_loss asc;

select p.SubCategory as sub_category, sum(r.returned) from returns_clean as r inner join orders_table as o on r.`Order ID`=o.Order_Id inner join products as p on p.ProductID=o.ProductID group by sub_category;
