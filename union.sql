-- UNION (теоретико-множественное объединение)

SELECT DISTINCT conference FROM Paper
WHERE conference NOT IN (SELECT value FROM Conference)
UNION
SELECT conference FROM Paper
GROUP BY conference
HAVING count(DISTINCT location) > 1;