-- #day 4

-- When using the UNIQUE constraint there can't be any dupelicates

CREATE TABLE winter_transfer (
	player_id INT,
    player_name VARCHAR(30) UNIQUE,
    player_value DECIMAL(9,0)
    
);

-- if you wan tto adfd a UNIQUE constraint after the table has been created
-- you can ALTER the table ADD CONSTRAINT UNIQUE(column_name)

INSERT INTO winter_transfer
VALUES (11, "Nusa", 110000000),
	   (10, "Krupi jr", 80000000),
       (20, "Fati", 50000000),
       (12, "Doue", 125000000);

SELECT * FROM winter_transfer;

ALTER TABLE winter_transfer
ADD COLUMN player_position VARCHAR(15) AFTER player_name;
-- not NULL

SET SQL_SAFE_UPDATES = 1;
 
UPDATE winter_transfer
SET player_position = "Attacker";
SELECT * FROM winter_transfer;

ALTER TABLE winter_transfer
MODIFY COLUMN player_name VARCHAR(30) NOT NULL;

INSERT INTO winter_transfer
VALUE (91, "Yamal" ,"Attacker", 200000000 );   

