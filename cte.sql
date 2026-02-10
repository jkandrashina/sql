WITH planet_count AS
    (SELECT COUNT(1) FROM Planet WHERE galaxy=2),
    flight_count AS
    (SELECT COUNT(1) FROM Flight
    JOIN Planet ON Flight.planet_id = Planet.id
    WHERE Planet.galaxy = 2
    GROUP BY Flight.planet_id
    ORDER BY count(1) DESC
    LIMIT 1)

SELECT (SELECT * FROM planet_count) + (SELECT * FROM flight_count);