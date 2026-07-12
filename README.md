# IPL Analysis Using MySQL

##  Project Title

**IPL Match Insights: A SQL-Based Analytical Study of Indian Premier League (2008–2024)**

##  Problem Statement

The Indian Premier League (IPL) is one of the most popular professional T20 cricket leagues in the world. With a growing repository of historical match data, IPL provides a rich source of structured data for sports analytics.

This project aims to explore match-level data to derive meaningful insights related to team performance, venue analysis, toss decisions, and key player contributions using SQL queries on a relational database.

---

##  Dataset Description

The dataset contains historical IPL match records from **2008–2024**. Each record represents a single IPL match and includes details such as:

- Match ID and Season
- Match Date and City
- Venue
- Competing Teams
- Toss Winner and Toss Decision
- Match Winner
- Result and Winning Margin
- Target Runs and Overs
- Player of the Match
- Super Over and DLS Method
- Umpire Information

---
## SQL Topics Covered

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- Aggregate Functions
- CASE
- CAST
- UNION ALL
- Subqueries

##  Tools Used

- MySQL
- MySQL Workbench
---

##  Business Questions

1. Which team won the most matches in IPL?
2. Which player won the most 'Player of the Match' awards?
3. Which city hosted the most matches?
4. What was the highest win by runs (defending)? Which team achieved it?
5. What was the highest win by wickets (chasing)? Which team achieved it?
6. How many matches were won by teams that won the toss?
7. How many matches were decided by runs vs wickets?
8. Which venues hosted the most matches?
9. How many matches did each team win?
10. Which toss decision (bat/field) led to more wins?
11. List all matches where the team won by more than 50 runs.
12. List all matches that ended with a 1-run or 1-wicket victory (nail-biters).
13. Get the number of matches each team played (as Team1 or Team2).
14. Which team won the most matches after choosing to bat first?
15. What percentage of toss-winning teams also won the match?
16. List the matches with no margin (tie or no result).
17. Top 5 players with the most 'Player of the Match' awards.
18. Compare the number of wins for each team when batting first vs. chasing.
19. Which team won the most matches at a specific venue?
20. Which team won the most matches against a specific opponent?

---

##  How to Run

1. Execute `IPL_Analysis.sql` in MySQL Workbench.
2. Import the `IPL.csv` dataset into the `IPL` table.
3. Run the SQL queries to generate insights.

---
