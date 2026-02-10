WITH
PriceDiffPerWeek AS
(SELECT company, week, share_price,
       share_price - (LAG(share_price, 1, share_price) OVER (
         PARTITION BY company
         ORDER BY week
       ))::FLOAT AS price_diff
FROM StockQuotes),

StockIndex AS
(SELECT company, week, price_diff,
        AVG(price_diff) OVER (PARTITION BY week) AS stock_index
FROM PriceDiffPerWeek),

SuccessfullWeeks AS
(SELECT company, week,
       (CASE
       WHEN price_diff > stock_index THEN 1
       ELSE 0
       END) AS success
FROM StockIndex),
SuccessfulSeries AS
(SELECT company, week,
       SUM(success) OVER (
         PARTITION BY company
         ORDER BY week
         ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS successful_series
FROM SuccessfullWeeks)

SELECT company, COUNT(successful_series)
FROM SuccessfulSeries
WHERE successful_series = 3
GROUP BY company;