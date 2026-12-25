# Write your MySQL query statement below
select prices.product_id,
COALESCE(
        ROUND(
            SUM(Prices.price * UnitsSold.units) / SUM(UnitsSold.units),
            2
        ),
        0
    ) AS average_price
from prices
left join UnitsSold
on UnitsSold.product_id = prices.product_id
AND UnitsSold.purchase_date
    BETWEEN Prices.start_date AND Prices.end_date
GROUP BY Prices.product_id;