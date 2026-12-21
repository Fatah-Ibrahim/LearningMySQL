-- learning topics such as DEFAULT, PRIMARY KEY, FOREIGN KEY, TABLE JOINS, and FUNCTIONS in SQL.

SELECT * FROM winter_transfer;

ALTER TABLE winter_transfer
ALTER player_value SET DEFAULT 0;

-- When using defualt it is important to list which columns you are inserting into
-- (i.e) INSERT INTO table_name(column_name, column_name1, ...)

INSERT INTO winter_transfer(player_id, player_name, player_position)
VALUES (9, 'Trent', 'Defender'),
	   (8, 'James', 'Defender');
SELECT * FROM winter_transfer;

-- Primary Keys 

-- They are used to tell cloumns appart when they share some similarities
-- such are cloumn names. A good example is people that have the same first and last name don't
-- have the same SSN number. The SSN # is the Primary Key used to identify people.
-- A Primary Key must be UNIQUE and NOT NULL.
-- A table can only have on primary key constraint

CREATE TABLE customers(
 team_id INT PRIMARY KEY AUTO_INCREMENT, 
 first_name VARCHAR(20),
 last_name VARCHAR(20)
);

INSERT INTO customers(first_name, last_name)
VALUES   ("Arsenal","FC"),
		 ("Real Madrid","FC"),
         ("FC","Barcelona"),
         ("Bayern","Munich"),
         ("Manchester","United");

SELECT * FROM customers;

-- A foreign key is a link between 2 tables
-- It's a primary key from one table at can be found in another table


CREATE TABLE transactions(
	transaction_id INT PRIMARY KEY AUTO_INCREMENT, 
    amount DECIMAL(9,0),
    team_id INT,
	FOREIGN KEY(team_id) REFERENCES customers(team_id)
);

DELETE FROM transactions;
SELECT * FROM transactions;

ALTER TABLE transactions 
AUTO_INCREMENT = 1000;


INSERT INTO transactions(amount, team_id)
VALUES (50000000, 1),
	   (55000000, 2),
       (100000000, 4),
       (90000000,1),
       (120000000, 3);
SELECT * FROM transactions;
SELECT * FROM customers;

 -- INNER JOIN joins table exactly on what they have in common 
 
 -- LEFT JOIN joins the entire LEFT table with they what they have in common with the RIGHT table 
 
 -- RIGHT JOIN joins the entire Right table with they what they have in common with the LEFT table 

SELECT *
FROM transactions INNER JOIN customers
WHERE transactions.team_id = customers.team_id;

-- Functions

SELECT COUNT(amount) as count
FROM transactions;

SELECT MAX(amount) as maximum
FROM transactions;

SELECT MIN(amount) as minimum
FROM transactions;

SELECT SUM(amount) as sum
FROM transactions;

SELECT AVG(amount) as avg
FROM transactions;

SELECT CONCAT(first_name," ",last_name) AS full_name 
FROM customers;

COMMIT;
