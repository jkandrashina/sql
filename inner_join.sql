SELECT Commander.name, Spacecraft.name, Flight.start_date
FROM Commander
JOIN Flight ON
Commander.id = Flight.commander_id
JOIN Spacecraft ON
Flight.spacecraft_id = Spacecraft.id
WHERE Commander.id = 6;