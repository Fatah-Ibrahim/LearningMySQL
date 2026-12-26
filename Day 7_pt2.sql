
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