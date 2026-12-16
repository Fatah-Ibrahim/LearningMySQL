
ALTER TABLE players
DROP COLUMN player_name; -- this removes a column from a table

SELECT * FROM players;

INSERT INTO players
VALUES("Mason", "Mount", "medfielder", "Manchester United", "English", 25),
	  ("Bukayo", "Saka", "winger", "Arsenal", "English", 25),
	  ("Bruno", "Fernandes", "midfielder", "Manchester United", "Portugese",30),
	  ("Erling", "Haaland", "Striker", "Manchester City", "Norwegian", 25 ),
      ("Alisson", "Becker", "Goalkeeper", "Liverpool","Brazilian", 31 ),
      ("Vergil","Van Djik","Deferder","Liverpool", "Dutch",33);
SELECT * FROM players;

-- we can aslo insert a row with missing values by stating it in the () and which cloumn
-- i.e -> Insert into table_name (column_name, column_name1, column_name2, ...)
-- it will leave the blanks with null vaules though