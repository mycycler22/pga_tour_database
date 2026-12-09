USE pga_tour_database;

## Players Table

SELECT COUNT(*) AS player_count
FROM players;

#### player_count returns 257

## Courses Table

SELECT COUNT(*) AS course_count
FROM courses;

#### course_count returns 63

## Tournaments Table

SELECT COUNT(*) AS tournament_count
FROM tournaments;

#### tournament_count returns 47

## Course Stats

SELECT COUNT(*) AS "row_count"
FROM course_stats;

#### row_count returns 141

## Driving Stats

SELECT COUNT(*) as "row_count"
FROM driving_stats;

#### row_count returns 526

## Approach Stats

SELECT COUNT(*) AS "row_count"
FROM approach_stats;

#### row_count returns 526

## Putting Stats

SELECT COUNT(*) AS "row_count"
FROM putting_stats;

#### row_count returns 473

## Scrambing Stats

SELECT COUNT(*) AS "row_count"
FROM scrambling_stats;

#### row_count returns 526

## Results

SELECT COUNT(*) AS "row_count"
FROM results;

#### row_count returns 473

## TOTAL TABLES - 9



