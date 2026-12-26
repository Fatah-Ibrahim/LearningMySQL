
-- INDEX (BTree data structure) meant for large data sets
-- INDEXES are used to find values wonth a specific column more quickly
-- MySQL normally searches squentially through a column
-- The longer the cloumn, the more expensive the operation is
-- Update takes more time, SELECT takes less time

SELECT * FROM players;

SHOW INDEXES FROM players;

CREATE INDEX last_name_idx
ON players(last_name);

-- multicloumn indexing

CREATE INDEX last_name_first_name_idx
ON players(last_name, first_name);

ALTER TABLE players
DROP INDEX last_name_idx;

-- SUBQUERY
-- a query within another query
-- query(subquery)

SELECT * FROM players;

ALTER TABLE players
ADD COLUMN transfer_value DECIMAL(12,0) AFTER age;

UPDATE players SET transfer_value = 110000000 WHERE player_id = 1;  -- Saka
UPDATE players SET transfer_value = 35000000  WHERE player_id = 2;  -- Bruno Fernandes
UPDATE players SET transfer_value = 220000000 WHERE player_id = 7;  -- Haaland
UPDATE players SET transfer_value = 12000000  WHERE player_id = 8;  -- Alisson
UPDATE players SET transfer_value = 12000000  WHERE player_id = 9;  -- Van Dijk
UPDATE players SET transfer_value = 35000000  WHERE player_id = 10; -- Rashford
UPDATE players SET transfer_value = 80000000  WHERE player_id = 11; -- Odegaard
UPDATE players SET transfer_value = 60000000  WHERE player_id = 12; -- Reece James

SELECT first_name, last_name, transfer_value,
	(SELECT AVG(transfer_value) FROM players) AS avg_value
FROM players;

SELECT first_name, last_name, transfer_value
FROM players
WHERE transfer_value > (SELECT AVG(transfer_value) FROM players);

SELECT strong_foot, COUNT(*) AS balllers
FROM players
GROUP BY strong_foot;

SELECT first_name, last_name, position, transfer_value
FROM players
WHERE (position, transfer_value) IN
	(SELECT position, MAX(transfer_value)
	FROM players
	GROUP BY position);


COMMIT;

-- ROLLUP, extension of the GROUP BY clause
-- produces another row and shows the GRAND TOTAL (super-aggregate value)
-- basically and sum of the entire cloumn and adds it under
-- GROUP BY ... WITH ROLLUP adds a row

-- ON DELETE SET NULL = When a foreign key is deleted, replace foreign key with NULL
-- ON DELETE SET CASCADE = When a foreign key is deleted, delete row

-- Stored prodecure = is prepare SQL code that you can save
--         			  great if these is a query that you write often
--  				  reduces network traffic
--                    increases performance
--                    secure, admin can grant permission to use
--                    increases memeory useage of every connection 


DELIMITER $$
CREATE PROCEDURE get_players()
BEGIN
	SELECT * FROM players;
END $$
DELIMITER ;

CALL get_players(); -- basically a function shortcut

DELIMITER $$
CREATE PROCEDURE find_player(IN id INT)
BEGIN
	SELECT * FROM players
    WHERE player_id = id;
END $$
DELIMITER ;

CALL find_player(1);



DELIMITER $$
CREATE PROCEDURE find_player2(IN f_name VARCHAR(50),
							IN l_name VARCHAR(50))
BEGIN
	SELECT * 
    FROM players
    WHERE first_name = f_name AND last_name = l_name;
END $$
DELIMITER ;

CALL find_player2('Marcus', 'Rashford');

COMMIT;

-- TRIGGER = When an event happens, do something
--           ex. (UPDATE, INSERT, DELETE)
--           checks data, handles errrors, auditing tables

ALTER TABLE players
ADD COLUMN weekly_wage DECIMAL(10,0) AFTER transfer_value;

UPDATE players SET weekly_wage = 300000 WHERE player_id = 1;  -- Saka
UPDATE players SET weekly_wage = 320000 WHERE player_id = 2;  -- Bruno Fernandes
UPDATE players SET weekly_wage = 525000 WHERE player_id = 7;  -- Haaland
UPDATE players SET weekly_wage = 150000 WHERE player_id = 8;  -- Alisson
UPDATE players SET weekly_wage = 350000 WHERE player_id = 9;  -- Van Dijk
UPDATE players SET weekly_wage = 232265 WHERE player_id = 10; -- Rashford
UPDATE players SET weekly_wage = 240000 WHERE player_id = 11; -- Odegaard
UPDATE players SET weekly_wage = 200000 WHERE player_id = 12; -- Reece James

SELECT first_name, last_name, transfer_value, weekly_wage
FROM players;

ALTER TABLE players
ADD COLUMN yearly_wage DECIMAL(10,0) AFTER weekly_wage;

SELECT * FROM players;

UPDATE players
SET yearly_wage = weekly_wage * 52;
SELECT * FROM players;

DELETE FROM players
WHERE player_id = 12;
SELECT * FROM players;

CREATE TRIGGER before_weekly_wage_insert
BEFORE INSERT ON players
FOR EACH ROW 
SET NEW.yearly_wage = (NEW.weekly_wage * 52);

INSERT INTO players
VALUE ('12', 'Reese', 'James', 'Right', 'Defender', 'Chelsea', 'England', '27', '60000000', '200000', NULL);
SELECT * FROM players;

CREATE TABLE expenses(
	expense_id INT PRIMARY KEY,
    expense_name VARCHAR(50),
    expense_total DECIMAL(10,0)
);

SELECT * FROM expenses;

INSERT INTO expenses
VALUES (1, 'wages', 0),
	   (2, 'travel', 0),
       (3, 'fitness', 0);

SELECT * FROM expenses;

UPDATE expenses
SET expense_total = (SELECT SUM(yearly_wage) FROM players)
WHERE expense_name = "wages";
SELECT * FROM expenses;

CREATE TRIGGER after_yearly_wage_delete
AFTER DELETE ON players
FOR EACH ROW
UPDATE expenses
SET expense_total = expense_total - OLD.yearly_wage
WHERE expense_name = "wages";

DELETE FROM players
WHERE player_id = 12;
SELECT * FROM expenses;

DROP TRIGGER after_yearly_wage_insert;

CREATE TRIGGER after_yearly_wage_insert
AFTER INSERT ON players
FOR EACH ROW
UPDATE expenses
SET expense_total = expense_total + NEW.yearly_wage
WHERE expense_name = "wages";

CREATE TRIGGER after_yearly_wage_update
AFTER UPDATE ON players
FOR EACH ROW
UPDATE expenses
SET expense_total = expense_total + (NEW.yearly_wage - OLD.yearly_wage)
WHERE expense_name = "wages";
SELECT * FROM expenses;

DROP TRIGGER after_yearly_wage_update;

UPDATE players
SET weekly_wage = 300000
WHERE player_id = 1;
SELECT * FROM expenses;

COMMIT;