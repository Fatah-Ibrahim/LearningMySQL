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