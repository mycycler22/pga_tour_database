USE pga_tour_database;

## Driving Distance/Accuracy in 2026 season (Query 1)

SELECT PLAYER_ID, PLAYER, season, average_distance, fairway_percentage
FROM driving_stats
WHERE season = 2026
AND average_distance > (
	SELECT AVG(average_distance)
    FROM driving_stats
    WHERE season = 2026)
AND fairway_percentage > (
	SELECT AVG(fairway_percentage)
    FROM driving_stats
    WHERE season = 2026)
ORDER BY average_distance DESC;


## Scoring Progression (Query 2)

SELECT 
	PLAYER_ID, 
    PLAYER, 
    MAX(CASE WHEN season = 2024 AND rounds_played >= 30 THEN avg_score END) AS avg_score_2024,
    MAX(CASE WHEN season = 2026 AND rounds_played >= 30 THEN avg_score END) AS avg_score_2026,
    MAX(CASE WHEN season = 2026 AND rounds_played >= 30 THEN avg_score END) - 
    MAX(CASE WHEN season = 2024 AND rounds_played >= 30 THEN avg_score END) AS score_diff
FROM results
GROUP BY PLAYER_ID, PLAYER
HAVING 
	avg_score_2024 IS NOT NULL AND
    avg_score_2026 IS NOT NULL
ORDER BY score_diff
LIMIT 10;

## Strokes Gained Approach/Putting Plateau (Query 3)

SELECT 
	a.PLAYER_ID, 
    a.PLAYER, 
    a.season, 
    a.avg_strokes_gained_approach, 
    p.avg_strokes_gained_putting,
    a.avg_strokes_gained_approach - p.avg_strokes_gained_putting AS performance_gap
FROM approach_stats a INNER JOIN putting_stats p
	ON a.PLAYER_ID = p.PLAYER_ID
    AND a.season = p.season
WHERE a.season = 2026 
	AND a.avg_strokes_gained_approach > 0 
    AND p.avg_strokes_gained_putting < 0
ORDER BY performance_gap DESC;

## Total Earnings/Wins (Query 4)

SELECT
	PLAYER_ID,
    PLAYER,
    MAX(CASE WHEN season = 2024 THEN total_earnings END) AS total_earnings_2024,
    MAX(CASE WHEN season = 2025 THEN total_earnings END) AS total_earnings_2025,
    MAX(CASE WHEN season = 2026 THEN total_earnings END) AS total_earnings_2026,
    MAX(CASE WHEN season = 2024 THEN total_earnings ELSE 0 END) + 
    MAX(CASE WHEN season = 2025 THEN total_earnings ELSE 0 END) + 
    MAX(CASE WHEN season = 2026 THEN total_earnings ELSE 0 END) AS combined_earnings,
    MAX(CASE WHEN season = 2024 THEN wins ELSE 0 END) + 
    MAX(CASE WHEN season = 2025 THEN wins ELSE 0 END) + 
    MAX(CASE WHEN season = 2026 THEN wins ELSE 0 END) AS combined_wins
FROM results
GROUP BY PLAYER_ID, PLAYER
ORDER BY combined_earnings DESC
LIMIT 10;
    
## Country with the Most Difficult Courses in 2026 PGA Tour Season (Query 5)

SELECT c.country,
		COUNT(c.course_id) AS number_of_courses,
        ROUND(AVG(s.total_yardage), 0) AS average_yardage,
        ROUND(AVG(s.average_score - s.course_par), 3)
        AS average_score_relative_to_par
FROM courses c
INNER JOIN course_stats s
	ON c.course_id = s.course_id
GROUP BY c.country, s.season
HAVING s.season = 2026
ORDER BY average_score_relative_to_par DESC;

## Courses With Highest Chances for Double Bogey or Worse (Query 6)

SELECT 
	c.course_id,
    c.course_name,
    t.tournament_name,
    s.total_yardage,
    s.double_bogeys + s.double_bogey_plus
    AS total_double_or_worse,
    ROUND(100 * (s.double_bogeys + s.double_bogey_plus)
    / NULLIF(
		s.eagles + s.birdies + s.pars + s.bogey +
        s.double_bogeys + s.double_bogey_plus, 0), 2
	) AS double_bogey_percentage
FROM courses c
INNER JOIN course_stats s
	ON c.course_id = s.course_id
INNER JOIN tournaments t
	ON s.tournament_id = t.tournament_id
WHERE s.season = 2026
ORDER BY double_bogey_percentage DESC;

## Tournament Winners v. Non-Tournament Winners 2026 (Query 7)

SELECT 'Tournament Winner' AS player_category,
		COUNT(PLAYER_ID) AS number_of_players,
        ROUND(AVG(total_earnings), 2) AS average_earnings,
        ROUND(AVG(avg_score), 3) AS average_score,
        ROUND(AVG(rounds_played), 2) AS average_rounds_played
FROM results
WHERE wins > 0 AND season = 2026
UNION ALL
SELECT 'Non-Winner' AS player_category,
		COUNT(PLAYER_ID),
        ROUND(AVG(total_earnings), 2),
        ROUND(AVG(avg_score), 3),
        ROUND(AVG(rounds_played), 2)
FROM results
WHERE wins = 0 AND season = 2026;





