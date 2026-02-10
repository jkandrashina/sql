WITH
FlightsOnPlanet AS (
    SELECT P.name AS planet, PS.value AS psystem,
           COUNT(F.id) AS flights_count
    FROM Planet P
    LEFT JOIN Flight F ON P.id = F.planet_id  
    JOIN PoliticalSystem PS ON P.psystem_id = PS.id
    GROUP BY P.name, PS.value
)
SELECT planet, psystem,
       RANK() OVER (
           PARTITION BY psystem
           ORDER BY flights_count DESC
       ) AS local_rank,
       RANK() OVER (
           ORDER BY flights_count DESC) AS global_rank
FROM FlightsOnPlanet;