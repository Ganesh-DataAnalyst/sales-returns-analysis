/*What to do:

Count how many orders had discount (1.00)
Count how many had no discount (0.00)

What to show:

Percentage of discounted vs non-discounted orders
Simple frequency distribution
No need for ranges like 0–5%, 5–15% (because it's a flag)*/

select * from orders_table;

select sum(case when Discount=1 then 1 else 0 end) as Discounted_items,
sum(case when Discount=0 then 1 else 0 end) as Non_discounted_items from orders_table;

SELECT
    ROUND(SUM(CASE WHEN discount = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
        AS discount_percentage,

    ROUND(SUM(CASE WHEN discount = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) 
        AS no_discount_percentage
FROM orders_table;

