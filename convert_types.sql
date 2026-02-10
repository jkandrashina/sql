SELECT Conf.name, ConfEvnt.year,
       COUNT(Paper.id) AS total_papers,
       (SUM(Paper.accepted::INT) / COUNT(Paper.id)::NUMERIC)::NUMERIC(3,2) AS acceptance_ratio
FROM Conference AS Conf
JOIN ConferenceEvent AS ConfEvnt
ON Conf.id = ConfEvnt.conference_id
JOIN Paper
ON ConfEvnt.id = Paper.event_id
GROUP BY Conf.name, ConfEvnt.year
HAVING COUNT(Paper.id) > 5 AND SUM(Paper.accepted::INT) / COUNT(Paper.id)::NUMERIC > 0.75;


-- boolean приводится к целочисленным 0 и 1 приведением к целому числу:
-- SELECT TRUE::INT

-- целые числа превращаются в числа с двумя знаками после запятой приведением к NUMERIC(3,2):
-- SELECT 1::NUMERIC(3,2)