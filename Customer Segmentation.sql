/*3. Customer Segmentation

Using customers table:

Sales by segment

Profit by segment

Return rate by segment
(Consumer / Corporate / Home Office)*/

select sum(o.sales), c.Segment from orders_table as o inner join customers as c on o.Customer_Id=c.Customer_Id group by c.segment;

select sum(o.profit), c.Segment from orders_table as o inner join customers as c on o.Customer_Id=c.Customer_Id group by c.segment;

SELECT 
    seg.Segment,
    (ret.returned_orders / seg.total_orders) * 100 AS return_rate
FROM
(
    SELECT c.Segment, COUNT(*) AS total_orders
    FROM orders_table o
    INNER JOIN customers c ON o.Customer_ID = c.Customer_ID
    GROUP BY c.Segment
) AS seg
LEFT JOIN
(
    SELECT c.Segment, COUNT(*) AS returned_orders
    FROM returns_clean r
    INNER JOIN orders_table o ON o.Order_Id = r.`Order ID`
    INNER JOIN customers c ON o.Customer_ID = c.Customer_ID
    GROUP BY c.Segment
) AS ret
ON seg.Segment = ret.Segment;
