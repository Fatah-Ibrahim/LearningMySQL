CREATE TABLE transfer_window(
	team_name VARCHAR(20),
    player_id INT PRIMARY KEY auto_increment,
    player_name VARCHAR(20),
    player_value DECIMAL(9,0)
);

CREATE TABLE buyer_window(
	team_id INT PRIMARY KEY AUTO_INCREMENT,
	team_name VARCHAR(20) ,
    player_id INT,
    amount DECIMAL(9,0),
    FOREIGN KEY(player_id) REFERENCES transfer_window(player_id)
) AUTO_INCREMENT = 100;

INSERT INTO transfer_window(team_name, player_name, player_value)
VALUES	("FC Barcelona", "Lamine Yamal", 200000000),
		("Bayern Munich", "Michael Olise", 125000000),
        ("RB Leipzig", "Antonio Nusa", 80000000);
        
Select * from transfer_window;

INSERT INTO buyer_window(player_id, team_name,amount)
VALUES	(1, "Arsenal", 200000000),
		(2, "Real Madrid", 125000000),
        (3,"FC Barcelona",80000000);
	
Select * from buyer_window;

SELECT *
FROM transfer_window INNER JOIN buyer_window
WHERE transfer_window.player_id = buyer_window.player_id;

COMMIT;
