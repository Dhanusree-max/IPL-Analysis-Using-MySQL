CREATE DATABASE IPLDATA ;

USE IPLDATA ;



CREATE TABLE IPL(
id INT PRIMARY KEY,
season YEAR,
city Varchar(100),
date DATE,
match_type VARCHAR(150),
player_of_match VARCHAR(150),
venue VARCHAR(150),
team1 VARCHAR(150),
team2 VARCHAR(150),
toss_winner VARCHAR(150),
toss_decision VARCHAR(20),
winner VARCHAR(150),
result VARCHAR(150),
result_margin VARCHAR(10),
target_runs VARCHAR(20),
target_overs VARCHAR(10),
super_over VARCHAR(5),
method VARCHAR(10),
umpire1 VARCHAR(100),
umpire2 VARCHAR(100) );


SELECT * FROM IPL ;





-- Q1. Which team won the most matches in IPL ?

SELECT winner,COUNT(*) AS Wins
FROM IPL
GROUP BY winner
ORDER BY wins DESC
LIMIT 1 ;

-- Q2. Which player won the most 'Player of the Match' awards?


SELECT player_of_match , COUNT(*) as No_of_Awards
FROM IPL
GROUP BY player_of_match
ORDER BY No_of_Awards DESC 
LIMIT 1 ;


-- Q3. Which city hosted the most matches?

SELECT city, COUNT(*) AS Matches_Hosted
FROM IPL
GROUP BY city 
ORDER BY Matches_Hosted DESC 
LIMIT 1;


-- Q4. What was the highest win by runs (defending)? Which team achieved it?

SELECT winner, CAST(result_margin AS SIGNED) AS margin
FROM IPL
WHERE result = 'runs'
ORDER BY margin DESC
LIMIT 1;

-- Q5. What was the highest win by wickets (chasing)? Which team achieved it?
SELECT winner, CAST(result_margin AS SIGNED) AS win_by_wickets
FROM IPL
WHERE result = 'wickets'
ORDER BY win_by_wickets DESC
LIMIT 1;

-- Q6. How many matches were won by teams that won the toss?


SELECT count(*) AS toss_and_match_wins
FROM IPL
WHERE winner = toss_winner ;



-- Q7. How many matches were decided by runs vs wickets?

SELECT distinct result, count(*) as count
FROM IPL
GROUP BY RESULT ;


Select result,count(*) as total_match 
from IPL 
where result in('runs','wickets') 
group by result ;




select result, count(result) as wins_by from ipl
where result='runs'
union
select result, count(result) from ipl
where result='wickets';


select 
  SUM(case when RESULT  ='runs'  THEN 1 ELSE 0 END) AS won_by_runs,
  SUM(case when RESULT  ='WICKETS'  THEN 1 ELSE 0 END) AS won_by_wickets
from IPL;




-- Q8. Which venues hosted the most matches?

SELECT venue, COUNT(*)  as matches_hosted
FROM IPL
GROUP BY venue
ORDER BY  matches_hosted DESC 
LIMIT 5;



-- Q9. How many matches did each team win? 

SELECT winner, count(*) as wins
FROM IPL
GROUP BY winner
ORDER BY wins DESC ;



-- Q10. Which toss decision (bat/field) led to more wins?

SELECT toss_decision,COUNT(*) as wins
FROM IPL
WHERE toss_winner = winner
GROUP BY toss_decision 
ORDER BY wins DESC ;


-- Q11. List all matches where the team won by more than 50 runs.
-- ID,WINNER,

SELECT id,winner , CAST(result_margin AS SIGNED) AS margin
FROM IPL
WHERE RESULT = 'runs'
and CAST(result_margin AS SIGNED) > 50
order by margin desc ;


-- Q12. List all matches that ended with a 1-run or 1-wicket victory (nail-biters).
-- id,winner

SELECT id,
       winner,
       result,
       CAST(result_margin AS SIGNED) AS margin
FROM IPL
WHERE CAST(result_margin AS SIGNED) = 1;
-- Q13. Get the number of matches each team played (as team1 or team2).

-- UNION -- IT REMOVED DUPLICATE
-- UNION ALL -- IT ACCEPTS DUPLICATES


-- TO COMBINE TWO SELECT STATEMENTS

/*

SELECT COUMN1,COULMN2 FROM TABLE2
union 
select coulmn1,coulmn2, from table 

*/

SELECT TEAM,COUNT(*) as matches
from (SELECT team1 as team from IPL
		UNION ALL
	 SELECT team2 as team from IPL) as all_teams
group by team
order by matches desc ;



-- Q14. Which team won the most matches after choosing to bat first?

SELECT winner, count(*) as wins
FROM IPL
WHERE toss_winner = winner 
and toss_decision = 'bat' 
group by winner 
order by wins desc ;

-- Q15. What percentage of toss-winning teams also won the match?
SELECT 
    ROUND(
        (COUNT(CASE WHEN toss_winner = winner THEN 1 END) * 100.0) / COUNT(*),
        2
    ) AS toss_win_percentage
FROM IPL;

-- Q16. List the matches with no margin (tie or no result).

SELECT id,
       team1,
       team2,
       winner,
       result,
       result_margin
FROM IPL
WHERE result IN ('tie', 'no result');

-- Q17. Top 5 players with the most ‘Player of the Match’ awards.
SELECT player_of_match,
       COUNT(*) AS no_of_awards
FROM IPL
GROUP BY player_of_match
ORDER BY no_of_awards DESC
LIMIT 5;

-- Q18. Compare the number of wins for each team when batting first vs. chasing.
SELECT winner,
       SUM(CASE WHEN result = 'runs' THEN 1 ELSE 0 END) AS batting_first_wins,
       SUM(CASE WHEN result = 'wickets' THEN 1 ELSE 0 END) AS chasing_wins
FROM IPL
GROUP BY winner
ORDER BY winner;

-- Q19. Which team won the most matches at a specific venue (e.g., Mumbai)?


SELECT winner,
       COUNT(*) AS wins
FROM IPL
WHERE city = 'Mumbai'
GROUP BY winner
ORDER BY wins DESC
LIMIT 1;

-- Q20. Which team won the most matches against a specific opponent (e.g., against 'RCB')?

SELECT DISTINCT team1
FROM IPL
ORDER BY team1;

SELECT winner,
       COUNT(*) AS wins
FROM IPL
WHERE (team1 LIKE 'Royal Challengers%'
       OR team2 LIKE 'Royal Challengers%')
  AND winner NOT LIKE 'Royal Challengers%'
GROUP BY winner
ORDER BY wins DESC
LIMIT 1;