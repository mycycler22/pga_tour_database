## PGA Tour Database

**Course:** CSC 542: Database Design and Security

**Project Members:** Michael Kullman/Mark Yan

## Project Overview

A SQL database that houses PGA Tour statistics without the user having to download directly from the PGA Tour's website. With this database, people can spend less time downloading and more time dedicated to unlocking statistical insight in the game of golf. The database consists of a multi-schema database that houses statistics related to player performance and course stats from 2024 - 2026

## Tables

#### Courses Schema

`tournaments` - Houses each tournament

`courses` - Houses the course name, location, and the id of the tournament hosted

`course_stats` - Houses the yardage, number of birdies, and other course statistics

#### Players Schema

`players` - Houses every player that has played between 2024-2026

`scrambing_stats` - Houses stats related to a player's ability to scramble. Stats include scramble percentage, total greens missed, sand save percentage, and over/under par average from scrambling

`results` - Houses a player's total earnings, wins, scoring average, and how many rounds and holes a player played that season

`driving_stats` - Houses stats related to a player's ability off the tee. Stats include average distance, fairway percentage, strokes gained off the tee, and average ball speed

`approach_stats` - Houses stats related to a player's approach game. Stats include greens in regulation percentage, performance in under 100 yard approach shots, performance in over 100 yard approach shots, and the number of greens hit. 

`putting_stats` - Houses stats related to a player's putting performance. Stats include strokes gained putting, average putts per hole, birdie conversion percentage, and three putt avoidance percentage.

## Diagrams

#### Courses Schema

![Courses Schema](schema_images/courses_schema.png)

#### Players Schema

![Players Schema](schema_images/players_schema.png)






