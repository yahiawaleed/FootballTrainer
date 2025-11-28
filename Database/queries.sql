USE football_training;
--1 List all players and their positions 
SELECT name, position
FROM Player;


--2 List all coaches and their roles
SELECT name, role
FROM Coach;


--3 insert a new training session
INSERT INTO Training_Session (date, time, focus, coach_id, facility_id)
VALUES ('2025-12-28', '10:00', 'Fitness & Agility', 1, 2);

--4 update a player's position
UPDATE Player
SET position = 'Midfielder'
WHERE name = 'John Doe';


-- 5 delete a medical record for a player
DELETE FROM Medical_Record
WHERE player_id = 3;

-- 6 list all training sessions with coach name and facility type

SELECT ts.date, ts.time, ts.focus, c.name AS coach_name, f.type AS facility_type
FROM Training_Session ts
JOIN Coach c ON ts.coach_id = c.coach_id
JOIN Facility f ON ts.facility_id = f.facility_id;

-- 7 list all players in a specific training session
SELECT p.name, p.position
FROM Participates_In pi
JOIN Player p ON pi.player_id = p.player_id
WHERE pi.session_id = 1;

-- 8 Average performance rating per player
SELECT p.name, AVG(pr.rating) AS avg_rating
FROM Performance_Record pr
JOIN Player p ON pr.player_id = p.player_id
GROUP BY p.name;

--9  players currently injured
SELECT p.name, m.injury_type, m.recovery_status
FROM Medical_Record m
JOIN Player p ON m.player_id = p.player_id
WHERE m.recovery_status != 'Full Recovery';

-- 10 count of players per training session
SELECT ts.session_id, ts.date, COUNT(pi.player_id) AS num_players
FROM Training_Session ts
LEFT JOIN Participates_In pi ON ts.session_id = pi.session_id
GROUP BY ts.session_id, ts.date;

-- 11 performance records with player, session and coach
SELECT p.name AS player_name, ts.date AS session_date, c.name AS coach_name, pr.rating, pr.comments
FROM Performance_Record pr
JOIN Player p ON pr.player_id = p.player_id
JOIN Training_Session ts ON pr.session_id = ts.session_id
JOIN Coach c ON ts.coach_id = c.coach_id;

-- 12 players who attended a session in a specific facility

SELECT DISTINCT p.name, f.type AS facility_type
FROM Participates_In pi
JOIN Player p ON pi.player_id = p.player_id
JOIN Training_Session ts ON pi.session_id = ts.session_id
JOIN Facility f ON ts.facility_id = f.facility_id
WHERE f.type = 'Gym';

-- 13 coaches with the number of sessions they conducted

SELECT c.name AS coach_name, COUNT(ts.session_id) AS num_sessions
FROM Coach c
LEFT JOIN Training_Session ts ON c.coach_id = ts.coach_id
GROUP BY c.name;

-- PERFORMANCE MONITIORING

-- Check performance of player performance  summary view
EXPLAIN ANALYZE
SELECT * 
FROM Player_Performance_Summary
WHERE avg_rating > 7;

-- Check performance of training session details view
EXPLAIN ANALYZE
SELECT *
FROM Training_Session_Details
WHERE num_players > 5;


-- Search for players by position
EXPLAIN ANALYZE
SELECT *
FROM Player
WHERE position = 'Midfielder';

-- Find medical records of recovering players
EXPLAIN ANALYZE
SELECT *
FROM Medical_Record
WHERE recovery_status = 'Recovering';

-- List all training sessions conducted by a specific coach
EXPLAIN ANALYZE
SELECT *
FROM Training_Session
WHERE coach_id = 2;

-- Count players per facility
EXPLAIN ANALYZE
SELECT f.type, COUNT(pi.player_id) AS num_players
FROM Facility f
JOIN Training_Session ts ON f.facility_id = ts.facility_id
JOIN Participates_In pi ON ts.session_id = pi.session_id
GROUP BY f.type;
-- Average rating per position

EXPLAIN ANALYZE
SELECT p.position, AVG(pr.rating) AS avg_rating
FROM Player p
JOIN Performance_Record pr ON p.player_id = pr.player_id
GROUP BY p.position;
