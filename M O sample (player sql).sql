SELECT * FROM sql_class.`players sql`;
-- find players that are above 30
select firstname, lastname, age from `players sql`
where age >30;

-- find the first name, last name and nationality of players
-- that earns from 150,000 above
select firstname, lastname, nationality from `players sql` where
WeeklyWage >=150000;

-- find players that earns less than 200,000
select firstname, lastname from `players sql` where 
weeklywage <200000;

-- find players that their contract is not ending in 2023
select firstname, lastname from `players sql` where 
ContractEndYear !=2023;

