-- Размер и медиана некоторой выборки численных значений

WITH
ValuesDiffSum AS 
(
    SELECT T1.id,
           T1.value,
           SUM(ABS(T1.value - T2.value)) AS diffsum
    FROM T T1
    CROSS JOIN T T2
    GROUP BY T1.id
),
MedianValue AS 
(
    SELECT V.value AS median
    FROM ValuesDiffSum V
    WHERE V.diffsum IN (
        SELECT MIN(diffsum)
        FROM ValuesDiffSum)
)
SELECT MV.median,
       COUNT(*)
FROM T
JOIN MedianValue MV;