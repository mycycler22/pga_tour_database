USE pga_tour_database;

## Creating each separate table:

## Scrambling Statistics

CREATE TABLE scrambling_stats_2026 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.scramble_pct, s.total_missed_greens, sand.sand_save_pct, sand.bunkers_hit, sand.over_under_par
FROM scramble_pct_2026 s INNER JOIN sand_save_pct_2026 sand
	ON s.PLAYER_ID = sand.PLAYER_ID
    AND s.PLAYER = sand.PLAYER
    AND s.season = sand.season
ORDER BY scramble_pct DESC;


CREATE TABLE scrambling_stats_2025 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.scramble_pct, s.total_missed_greens, sand.sand_save_pct, sand.bunkers_hit, sand.over_under_par
FROM scramble_pct_2025 s INNER JOIN sand_save_pct_2025 sand
	ON s.PLAYER_ID = sand.PLAYER_ID
    AND s.PLAYER = sand.PLAYER
    AND s.season = sand.season
ORDER BY scramble_pct DESC;

CREATE TABLE scrambling_stats_2024 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.scramble_pct, s.total_missed_greens, sand.sand_save_pct, sand.bunkers_hit, sand.over_under_par
FROM scramble_pct_2024 s INNER JOIN sand_save_pct_2024 sand
	ON s.PLAYER_ID = sand.PLAYER_ID
    AND s.PLAYER = sand.PLAYER
    AND s.season = sand.season
ORDER BY scramble_pct DESC;

CREATE TABLE scrambling_stats AS
SELECT *
FROM scrambling_stats_2026
UNION ALL
SELECT *
FROM scrambling_stats_2025
UNION ALL
SELECT *
FROM scrambling_stats_2024;

DROP TABLE IF EXISTS scrambling_stats_2026, scrambling_stats_2025, scrambling_stats_2024;

## Results Table

CREATE TABLE results_2026 AS
SELECT m.PLAYER_ID, m.PLAYER, m.season, m.total_earnings, m.wins, s.avg_score, t.strokes_gained_total, s.rounds_played
FROM money_2026 m 
INNER JOIN scoring_average_2026 s
	ON m.PLAYER_ID = s.PLAYER_ID
    AND m.PLAYER = s.PLAYER
    AND m.season = s.season
INNER JOIN total_strokes_gained_2026 t
	ON m.PLAYER_ID = t.PLAYER_ID
    AND m.PLAYER = t.PLAYER
    AND m.season = t.season;

CREATE TABLE results_2025 AS
SELECT m.PLAYER_ID, m.PLAYER, m.season, m.total_earnings, m.wins, s.avg_score, t.strokes_gained_total, s.rounds_played
FROM money_2025 m 
INNER JOIN scoring_average_2025 s
	ON m.PLAYER_ID = s.PLAYER_ID
    AND m.PLAYER = s.PLAYER
    AND m.season = s.season
INNER JOIN total_strokes_gained_2025 t
	ON m.PLAYER_ID = t.PLAYER_ID
    AND m.PLAYER = t.PLAYER
    AND m.season = t.season;


CREATE TABLE results_2024 AS
SELECT m.PLAYER_ID, m.PLAYER, m.season, m.total_earnings, m.wins, s.avg_score, t.strokes_gained_total, s.rounds_played
FROM money_2024 m 
INNER JOIN scoring_average_2024 s
	ON m.PLAYER_ID = s.PLAYER_ID
    AND m.PLAYER = s.PLAYER
    AND m.season = s.season
INNER JOIN total_strokes_gained_2024 t
	ON m.PLAYER_ID = t.PLAYER_ID
    AND m.PLAYER = t.PLAYER
    AND m.season = t.season;

CREATE TABLE results AS
SELECT *
FROM results_2026
UNION ALL
SELECT *
FROM results_2025
UNION ALL
SELECT *
FROM results_2024;

ALTER TABLE results
ADD total_holes_played INT;

WITH holes_played_season AS (
	SELECT PLAYER_ID, PLAYER, season, total_holes_played
    FROM three_putt_avoidance_2026
    UNION ALL
    SELECT PLAYER_ID, PLAYER, season, total_holes_played
    FROM three_putt_avoidance_2025
    UNION ALL
    SELECT PLAYER_ID, PLAYER, season, total_holes_played
    FROM three_putt_avoidance_2024
)
UPDATE results r
INNER JOIN holes_played_season h
	ON r.PLAYER_ID = h.PLAYER_ID
    AND r.PLAYER = h.PLAYER
    AND r.season = h.season
SET
	r.total_holes_played = h.total_holes_played;

DROP TABLE IF EXISTS results_2026, results_2025, results_2024;

## Driving Stats

CREATE TABLE driving_stats_2026 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_ott, s.total_strokes_gained_ott, 
		b.avg_ball_speed, d.average_distance, a.fairway_percentage, d.total_drives
FROM strokes_gained_off_the_tee_2026 s
INNER JOIN ball_speed_2026 b
	ON s.PLAYER_ID = b.PLAYER_ID
    AND s.PLAYER = b.PLAYER
    AND s.season = b.season
INNER JOIN driving_distance_2026 d
	ON s.PLAYER_ID = d.PLAYER_ID
    AND s.PLAYER = d.PLAYER
    AND s.season = d.season
INNER JOIN driving_accuracy_2026 a
	ON s.PLAYER_ID = a.PLAYER_ID
    AND s.PLAYER = a.PLAYER
    AND s.season = a.season;
    
CREATE TABLE driving_stats_2025 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_ott, s.total_strokes_gained_ott, 
		b.avg_ball_speed, d.average_distance, a.fairway_percentage, d.total_drives
FROM strokes_gained_off_the_tee_2025 s
INNER JOIN ball_speed_2025 b
	ON s.PLAYER_ID = b.PLAYER_ID
    AND s.PLAYER = b.PLAYER
    AND s.season = b.season
INNER JOIN driving_distance_2025 d
	ON s.PLAYER_ID = d.PLAYER_ID
    AND s.PLAYER = d.PLAYER
    AND s.season = d.season
INNER JOIN driving_accuracy_2025 a
	ON s.PLAYER_ID = a.PLAYER_ID
    AND s.PLAYER = a.PLAYER
    AND s.season = a.season;
     

CREATE TABLE driving_stats_2024 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_ott, s.total_strokes_gained_ott, 
		b.avg_ball_speed, d.average_distance, a.fairway_percentage, d.total_drives
FROM strokes_gained_off_the_tee_2024 s
INNER JOIN ball_speed_2024 b
	ON s.PLAYER_ID = b.PLAYER_ID
    AND s.PLAYER = b.PLAYER
    AND s.season = b.season
INNER JOIN driving_distance_2024 d
	ON s.PLAYER_ID = d.PLAYER_ID
    AND s.PLAYER = d.PLAYER
    AND s.season = d.season
INNER JOIN driving_accuracy_2024 a
	ON s.PLAYER_ID = a.PLAYER_ID
    AND s.PLAYER = a.PLAYER
    AND s.season = a.season;    
    
CREATE TABLE driving_stats AS
SELECT * FROM driving_stats_2026
UNION ALL
SELECT * FROM driving_stats_2025
UNION ALL
SELECT * FROM driving_stats_2024;

DROP TABLE IF EXISTS driving_stats_2026, driving_stats_2025, driving_stats_2024;

## Approach Stats

CREATE TABLE approach_stats_2026 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_approach, s.total_strokes_gained_approach, g.gir_percentage, 
		g.greens_hit, g.gir_relative_to_par, i.under_100_avg_dist_to_pin, i.under_100_relative_to_par, i.under_100_shots,
        o.over_100_avg_dist_to_pin, o.over_100_relative_to_par, o.over_100_shots
FROM strokes_gained_approach_2026 s
INNER JOIN greens_in_regulation_2026 g
	ON s.PLAYER_ID = g.PLAYER_ID
    AND s.PLAYER = g.PLAYER
    AND s.season = g.season
INNER JOIN inside_100_approach_distance_2026 i
	ON s.PLAYER_ID = i.PLAYER_ID
    AND s.PLAYER = i.PLAYER
    AND s.season = i.season
INNER JOIN over_100_approach_distance_2026 o
	ON s.PLAYER_ID = o.PLAYER_ID
    AND s.PLAYER = o.PLAYER
    AND s.season = o.season;


CREATE TABLE approach_stats_2025 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_approach, s.total_strokes_gained_approach, g.gir_percentage, 
		g.greens_hit, g.gir_relative_to_par, i.under_100_avg_dist_to_pin, i.under_100_relative_to_par, i.under_100_shots,
        o.over_100_avg_dist_to_pin, o.over_100_relative_to_par, o.over_100_shots
FROM strokes_gained_approach_2025 s
INNER JOIN greens_in_regulation_2025 g
	ON s.PLAYER_ID = g.PLAYER_ID
    AND s.PLAYER = g.PLAYER
    AND s.season = g.season
INNER JOIN inside_100_approach_distance_2025 i
	ON s.PLAYER_ID = i.PLAYER_ID
    AND s.PLAYER = i.PLAYER
    AND s.season = i.season
INNER JOIN over_100_approach_distance_2025 o
	ON s.PLAYER_ID = o.PLAYER_ID
    AND s.PLAYER = o.PLAYER
    AND s.season = o.season;


CREATE TABLE approach_stats_2024 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_approach, s.total_strokes_gained_approach, g.gir_percentage, 
		g.greens_hit, g.gir_relative_to_par, i.under_100_avg_dist_to_pin, i.under_100_relative_to_par, i.under_100_shots,
        o.over_100_avg_dist_to_pin, o.over_100_relative_to_par, o.over_100_shots
FROM strokes_gained_approach_2024 s
INNER JOIN greens_in_regulation_2024 g
	ON s.PLAYER_ID = g.PLAYER_ID
    AND s.PLAYER = g.PLAYER
    AND s.season = g.season
INNER JOIN inside_100_approach_distance_2024 i
	ON s.PLAYER_ID = i.PLAYER_ID
    AND s.PLAYER = i.PLAYER
    AND s.season = i.season
INNER JOIN over_100_approach_distance_2024 o
	ON s.PLAYER_ID = o.PLAYER_ID
    AND s.PLAYER = o.PLAYER
    AND s.season = o.season;

CREATE TABLE approach_stats AS
SELECT * FROM approach_stats_2026
UNION ALL
SELECT * FROM approach_stats_2025
UNION ALL
SELECT * FROM approach_stats_2024;

DROP TABLE IF EXISTS approach_stats_2026, approach_stats_2025, approach_stats_2024;

## Putting Stats

CREATE TABLE putting_stats_2026 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_putting, s.total_strokes_gained_putting,
		p.avg_putts_per_hole, p.birdie_conversion_pct, t.three_putt_avoidance_pct
FROM strokes_gained_putting_2026 s
INNER JOIN putts_per_hole_2026 p
	ON s.PLAYER_ID = p.PLAYER_ID
    AND s.PLAYER = p.PLAYER
    AND s.season = p.season
INNER JOIN three_putt_avoidance_2026 t
	ON s.PLAYER_ID = t.PLAYER_ID
    AND s.PLAYER = t.PLAYER
    AND s.season = t.season;

CREATE TABLE putting_stats_2025 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_putting, s.total_strokes_gained_putting,
		p.avg_putts_per_hole, p.birdie_conversion_pct, t.three_putt_avoidance_pct
FROM strokes_gained_putting_2025 s
INNER JOIN putts_per_hole_2025 p
	ON s.PLAYER_ID = p.PLAYER_ID
    AND s.PLAYER = p.PLAYER
    AND s.season = p.season
INNER JOIN three_putt_avoidance_2025 t
	ON s.PLAYER_ID = t.PLAYER_ID
    AND s.PLAYER = t.PLAYER
    AND s.season = t.season;
    
CREATE TABLE putting_stats_2024 AS
SELECT s.PLAYER_ID, s.PLAYER, s.season, s.avg_strokes_gained_putting, s.total_strokes_gained_putting,
		p.avg_putts_per_hole, p.birdie_conversion_pct, t.three_putt_avoidance_pct
FROM strokes_gained_putting_2024 s
INNER JOIN putts_per_hole_2024 p
	ON s.PLAYER_ID = p.PLAYER_ID
    AND s.PLAYER = p.PLAYER
    AND s.season = p.season
INNER JOIN three_putt_avoidance_2024 t
	ON s.PLAYER_ID = t.PLAYER_ID
    AND s.PLAYER = t.PLAYER
    AND s.season = t.season;

CREATE TABLE putting_stats AS
SELECT * FROM putting_stats_2026
UNION ALL
SELECT * FROM putting_stats_2025
UNION ALL
SELECT * FROM putting_stats_2024;

DROP TABLE IF EXISTS putting_stats_2026, putting_stats_2025, putting_stats_2024;

## Course Stats

CREATE TABLE course_stats AS
SELECT * FROM course_stats_2026
UNION ALL
SELECT * FROM course_stats_2025
UNION ALL
SELECT * FROM course_stats_2024;

ALTER TABLE course_stats
ADD COLUMN tournament_id INT,
ADD CONSTRAINT fk_tournament_id
FOREIGN KEY(tournament_id)
REFERENCES courses(tournament_id);

UPDATE course_stats
SET course_id = 49909 ## consistency
WHERE course_name = "PGA National - Champion Course";

UPDATE course_stats cs
INNER JOIN courses c
	ON cs.course_id = c.course_id
SET
	cs.tournament_id = c.tournament_id;

DROP TABLE IF EXISTS course_stats_2026, course_stats_2025, course_stats_2024;




