/*2. Location-Level Insights


Sales by country/state

Profit by state

High shipping-cost locations

Return rate by region*/

select l.Country,l.State,sum(o.sales) from orders_table as o inner join locations as l on o.Customer_ID=l.Customer_Id group by l.Country,l.State;

select l.State,sum(o.profit) from orders_table as o inner join locations as l on o.Customer_ID=l.Customer_Id group by l.State;

select sum(o.shipping_cost),l.region from orders_table as o inner join locations as l on o.Customer_ID=l.Customer_Id group by l.region;

select l.region, (sum(r.Returned)/ count(o.order_Id))*100 from returns_clean as r inner join orders_table as o on r.`Order ID`=o.Order_Id inner join locations as l on o.Customer_ID=l.Customer_Id group by l.region;


SELECT 
    l.Region,
    (SUM(CASE WHEN r.Returned = 1 THEN 1 ELSE 0 END) 
     / COUNT(o.Order_Id)) * 100 AS return_percentage
FROM orders_table o
LEFT JOIN returns_clean r ON o.Order_Id = r.`Order ID`
INNER JOIN locations l ON o.Customer_ID=l.Customer_Id
GROUP BY l.Region
ORDER BY return_percentage DESC;



