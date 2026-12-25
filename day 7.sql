-- Day 7 SQL exercises focusing on ALTER TABLE, UPDATE, DELETE, SELECT with WHERE, LIKE, ORDER BY, and LIMIT/OFFSET clauses

ALTER TABLE players
ADD COLUMN player_id INT AUTO_INCREMENT PRIMARY KEY FIRST;
SELECT * FROM players;


ALTER TABLE players
ADD COLUMN strong_foot VARCHAR(10) AFTER last_name;

UPDATE players
SET nationality = 'Brazil'
WHERE nationality = 'Brazilian';
SELECT * FROM players;

DELETE FROM players
WHERE player_id = 6;
SELECT * FROM players;

SELECT * FROM players
WHERE NOT age = '29' AND NOT position = 'Defender';

SELECT * FROM players
WHERE age = '29' AND position = 'Defender';

SELECT * FROM players
WHERE age <= '29';

SELECT * FROM players
WHERE team_name IN ('Arsenal', 'Liverpool', 'Manchester City');

-- Wildcard characters % _
-- Used to substitute one or more characters in a string

SELECT * FROM players
WHERE team_name LIKE "Manchester%"; -- finds any team with Manchester in the name (i,e) Manchester United, Manchester City

SELECT * FROM players
WHERE team_name LIKE "__senal";  -- fills in the blank (i.e) ARsenal

SELECT * FROM players
ORDER BY age;  -- DEFAULT youngest - oldest

SELECT * FROM players
ORDER BY age DESC; -- oldest - youngest

-- you can order by more than one column too

SELECT * FROM players
ORDER BY age, first_name, player_id DESC;


SELECT * FROM players
ORDER BY age, first_name, player_id DESC
LIMIT 10 OFFSET 2;

SELECT * FROM players
ORDER BY age, first_name, player_id DESC
LIMIT 5;

COMMIT;

--SQL exercises focusing on UNION, SELF JOIN, and VIEWS

-- UNION combines the results of two more SELECT statements
-- UNION require that both table have th same amount of columns

SElECT player_id, first_name, team_name FROM players
UNION  -- UNION ALL includes dupelicates, this version UNION does not
SELECT player_id, player_name, team_name FROM transfer_window;

-- SELF JOIN
-- join another copy of a table to itself
-- used to compare rows of the same table
-- helps to display a heirarchery of data
-- SELF JOINS require the tables to has different aliases

ALTER TABLE transfer_window
ADD referral_id INT;
SELECT * FROM transfer_window;

UPDATE transfer_window
SET referral_id = 2
WHERE player_id = 4;
SELECT * FROM transfer_window;

SELECT a.player_id, a.player_name , 
	   b.player_id, b.player_name AS "refered by"
FROM transfer_window AS a -- original
INNER JOIN transfer_window AS b -- copy
ON a.referral_id = b.player_id; 

-- The is esspacially useful when createing a heirarchry 
-- like within a company. (.i.e) have a supervisior clomun 
-- do a SELF JOIN and see who reports to who


-- VIEWS
-- a virtual table based on the result-set of an SQL statement
-- the fields in a view are fields from one or more real tables in the database
-- They're not real tables, but can be interacted with as if they were

CREATE VIEW player_shirt_number
AS SELECT player_id, player_name
FROM transfer_window;

SELECT * FROM player_shirt_number;

COMMIT;

-- DROP VIEW
-- removes a view from the database

DROP VIEW IF EXISTS player_shirt_number;