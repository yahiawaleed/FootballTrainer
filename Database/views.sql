USE football_training;
-- player perfoamnce summary
CREATE VIEW Player_Performance_Summary AS
SELECT 
    p.player_id,
    p.name AS player_name,
    p.position,
    COUNT(pr.session_id) AS sessions_attended,
    AVG(pr.rating) AS avg_rating,
    GROUP_CONCAT(pr.comments SEPARATOR '; ') AS all_comments
FROM Player p
LEFT JOIN Performance_Record pr ON p.player_id = pr.player_id
GROUP BY p.player_id, p.name, p.position;
-- Training session details
CREATE VIEW Training_Session_Details AS
SELECT
    ts.session_id,
    ts.date,
    ts.time,
    ts.focus,
    c.name AS coach_name,
    f.type AS facility_type,
    COUNT(pi.player_id) AS num_players
FROM Training_Session ts
JOIN Coach c ON ts.coach_id = c.coach_id
JOIN Facility f ON ts.facility_id = f.facility_id
LEFT JOIN Participates_In pi ON ts.session_id = pi.session_id
GROUP BY ts.session_id, ts.date, ts.time, ts.focus, c.name, f.type;
