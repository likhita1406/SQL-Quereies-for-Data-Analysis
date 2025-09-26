CREATE Database sales;
USE sales;

select * from sales.markets;

select * from sales.transactions;

select sum(sales.transactions.sales_amount)
from sales.transactions
inner join sales.date
on sales.transactions.order_date= sales.date.date
where year = 2019;



select sum(sales.transactions.sales_amount)
from sales.transactions
inner join sales.markets
on sales.transactions.market_code= sales.markets.markets_code
where market_code = "Mark011";

-- Markets whose total sales are above the average of all markets
SELECT market_code, total_sales
FROM (
    SELECT t.market_code, SUM(t.sales_amount) AS total_sales
    FROM sales.transactions t
    GROUP BY t.market_code
) AS market_totals
WHERE total_sales > (
    SELECT AVG(total_sales) 
    FROM (
        SELECT SUM(sales_amount) AS total_sales
        FROM sales.transactions
        GROUP BY market_code
    ) AS inner_totals
);


SELECT YEAR(order_date) AS year,
       SUM(sales_amount) AS total_sales,
       AVG(sales_amount) AS avg_sales
FROM sales.transactions
GROUP BY YEAR(order_date)
ORDER BY year;








 