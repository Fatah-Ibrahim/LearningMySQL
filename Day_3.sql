-- veiwing tables with conditional statements 
--  select ...
-- From table_name
-- Where (which is the conditional statement such as "BETWEEN, NOT BETWEEN, LESS THAN, etc")

-- Updating and deleting from a table

SELECT * FROM players;

INSERT INTO players (first_name, last_name, position)
VALUES ("Marcus", "Rashford", "Striker"),
("Martin", "Odegaard", "Midfielder"),
("Reese", "James","Chelsea");

SET SQL_SAFE_UPDATES = 0; -- turned off safe update mode to update table (for this session)


UPDATE players
SET team_name = "Manchester United",  -- was able to update many columns with the ","
	nationality = "English",
    age = 29
WHERE last_name = "Rashford";
-- to set a field to null it's just column name --identify where = null;
SELECT * FROM players; 

-- to change an entire coulmn to the same value 
-- there wouldn't be a where clause (i.e)
-- UPDATE player 
-- SET team_name = "Manchester United",
-- nationality = "English",
--  age = 29

-- When deleting from a table be careful without 
-- the WHERE clause it will delete the entire table -> DELETE FROM table_name

DELETE FROM players 
WHERE first_name = "Mason";
SELECT * FROM players; 

-- AUTOCOMMIT, COMMIT, ROOLBACK

SET AUTOCOMMIT = OFF; -- It makes up manually crate a safe point.
COMMIT;

DELETE FROM players; 
SELECT * FROM players;
ROLLBACK; -- goes back tot he previous saved safe point

SET AUTOCOMMIT = ON;

-- Learning the DATE, TIME functions

CREATE TABLE fixture_list(
	gameday DATE,
    match_time TIME,
    matchday DATETIME
);

SELECT * FROM fixture_list;

ALTER TABLE fixture_list RENAME COLUMN gameday TO teams_playing;

INSERT INTO fixture_list
VALUES (CURRENT_DATE(), CURRENT_TIME(), NOW());
SELECT * FROM fixture_list;

DELETE FROM fixture_list
WHERE match_time = '13:55:50';
SELECT * FROM fixture_list;



