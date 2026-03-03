create database SportsTeamManagementSystem
use  SportsTeamManagementSystem
create table Sports(sport_id int primary key,sport_name varchar(50) not null)
create table Teams(team_id int primary key,team_name varchar(100),sport_id int,
foreign key(sport_id)references Sports(sport_id))
create table Players( player_id int primary key,first_name varchar(50),last_name varchar(50),dob date,
position varchar(50),team_id int,foreign key (team_id)references Teams(team_id))
create table Coaches(coach_id int primary key,coach_name varchar(50),experience_years int)
create table Team_Coaches(team_id int,coach_id int,primary key(team_id,coach_id),
foreign key(team_id)references Teams(team_id),foreign key(coach_id)references Coaches(coach_id))
create table Venues(venue_id int primary key,venue_name varchar(100),city varchar(50))
create table Matches(match_id int primary key,match_date date,venue_id int,
foreign key (venue_id)references Venues(venue_id))
create table Match_Results(match_id int primary key,winner_team_id int,
foreign key (match_id) references Matches(match_id),
foreign key (winner_team_id) references Teams(team_id))
create table Player_Stats(stat_id int primary key,player_id int,matches_played int,goals_scored int,
foreign key (player_id) references Players(player_id))
create table Player_Contracts(contract_id int primary key,player_id int,
start_date date,end_date date,salary int,
foreign key (player_id) references Players(player_id))
create table Awards(award_id int primary key,award_name varchar(100),player_id int,award_year int,
foreign key(player_id) references Players(player_id))
create table Injuries(injury_id int primary key,player_id int,injury_type varchar(100),
recovery_days int,foreign key (player_id) references Players(player_id))
insert into Sports values
(1,'Cricket'),(2,'Football'),(3,'Basketball'),(4,'Hockey'),(5,'Tennis')

insert into Teams values
(1,'India Cricket Team',1),
(2,'Australia Cricket Team',1),
(3,'Chennai Super Kings',1),
(4,'Manchester United',2),
(5,'Real Madrid',2),
(6,'FC Barcelona',2),
(7,'LA Lakers',3),
(8,'Golden State Warriors',3),
(9,'India Hockey Team',4),
(10,'Spain Tennis Team',5)

insert into Coaches values
(1,'Rahul Dravid',15),
(2,'Justin Langer',12),
(3,'Erik ten Hag',10),
(4,'Carlo Ancelotti',20),
(5,'Steve Kerr',11)

insert into Team_Coaches values
(1,1),(2,2),(4,3),(5,4),(7,5)

insert into Venues values
(1,'Wankhede Stadium','Mumbai'),
(2,'MCG','Melbourne'),
(3,'Old Trafford','Manchester'),
(4,'Bernabeu','Madrid'),
(5,'Staples Center','Los Angeles')

insert into Matches values
(1,'2024-01-10',1),
(2,'2024-01-15',2),
(3,'2024-02-01',3),
(4,'2024-02-10',4),
(5,'2024-03-05',5)
insert into Match_Results values
(1,1),(2,2),(3,4),(4,5),(5,7)

insert into Players values
(1,'Virat','Kohli','1988-11-05','Batsman',1),
(2,'Rohit','Sharma','1987-04-30','Batsman',1),
(3,'KL','Rahul','1992-04-18','Batsman',1),
(4,'Hardik','Pandya','1993-10-11','All-Rounder',1),
(5,'Jasprit','Bumrah','1993-12-06','Bowler',1),
(6,'Steve','Smith','1989-06-02','Batsman',2),
(7,'David','Warner','1986-10-27','Batsman',2),
(8,'Pat','Cummins','1993-05-08','Bowler',2),
(9,'Mitchell','Starc','1990-01-30','Bowler',2),
(10,'Glenn','Maxwell','1988-10-14','All-Rounder',2),
(11,'MS','Dhoni','1981-07-07','Wicket Keeper',3),
(12,'Ravindra','Jadeja','1988-12-06','All-Rounder',3),
(13,'Ruturaj','Gaikwad','1997-01-31','Batsman',3),
(14,'Deepak','Chahar','1992-08-07','Bowler',3),
(15,'Moeen','Ali','1987-06-18','All-Rounder',3),
(16,'Cristiano','Ronaldo','1985-02-05','Forward',4),
(17,'Bruno','Fernandes','1994-09-08','Midfielder',4),
(18,'Marcus','Rashford','1997-10-31','Forward',4),
(19,'Harry','Maguire','1993-03-05','Defender',4),
(20,'Luke','Shaw','1995-07-12','Defender',4),
(21,'Karim','Benzema','1987-12-19','Forward',5),
(22,'Luka','Modric','1985-09-09','Midfielder',5),
(23,'Toni','Kroos','1990-01-04','Midfielder',5),
(24,'Vinicius','Junior','2000-07-12','Forward',5),
(25,'Thibaut','Courtois','1992-05-11','Goalkeeper',5),
(26,'Lionel','Messi','1987-06-24','Forward',6),
(27,'Pedri','Gonzalez','2002-11-25','Midfielder',6),
(28,'Gavi','Paez','2004-08-05','Midfielder',6),
(29,'Robert','Lewandowski','1988-08-21','Forward',6),
(30,'Frenkie','de Jong','1997-05-12','Midfielder',6),
(31,'LeBron','James','1984-12-30','Forward',7),
(32,'Anthony','Davis','1993-03-11','Center',7),
(33,'Stephen','Curry','1988-03-14','Guard',8),
(34,'Klay','Thompson','1990-02-08','Guard',8),
(35,'Draymond','Green','1990-03-04','Forward',8),
(36,'Manpreet','Singh','1992-06-26','Midfielder',9),
(37,'PR','Sreejesh','1988-05-08','Goalkeeper',9),
(38,'Harmanpreet','Singh','1996-01-06','Defender',9),
(39,'Mandeep','Singh','1995-01-25','Forward',9),
(40,'Akashdeep','Singh','1999-12-02','Forward',9),
(41,'Rafael','Nadal','1986-06-03','Singles',10),
(42,'Carlos','Alcaraz','2003-05-05','Singles',10),
(43,'Pablo','Carreno','1991-07-12','Singles',10),
(44,'Roberto','Bautista','1988-04-14','Singles',10),
(45,'David','Ferrer','1982-04-02','Singles',10),
(46,'Ben','Stokes','1991-06-04','All-Rounder',2),
(47,'Jos','Buttler','1990-09-08','Batsman',2),
(48,'Erling','Haaland','2000-07-21','Forward',4),
(49,'Kevin','De Bruyne','1991-06-28','Midfielder',4),
(50,'Jude','Bellingham','2003-06-29','Midfielder',5),
(51,'Nikola','Jokic','1995-02-19','Center',8),
(52,'Joel','Embiid','1994-03-16','Center',8),
(53,'Jimmy','Butler','1989-09-14','Forward',7),
(54,'Austin','Reaves','1998-05-29','Guard',7),
(55,'Rui','Hachimura','1998-02-08','Forward',7),
(56,'Shubman','Gill','1999-09-08','Batsman',1),
(57,'Mohammed','Shami','1990-09-03','Bowler',1),
(58,'Bhuvneshwar','Kumar','1990-02-05','Bowler',1),
(59,'Ansu','Fati','2002-10-31','Forward',6),
(60,'Sania','Mirza','1986-11-15','Doubles',10),
(61,'Neeraj','Chopra','1997-12-24','Thrower',9),
(62,'Andrew','Wiggins','1995-02-23','Forward',8),
(63,'Chris','Paul','1985-05-06','Guard',8),
(64,'Dangelo','Russell','1996-02-23','Guard',7),
(65,'Mitchell','Marsh','1991-10-20','All-Rounder',2)

insert into Player_Stats values
(1,1,250,12000),
(2,16,300,820),
(3,33,900,21000),
(4,31,1400,38000),
(5,41,1200,0),
(6,48,100,95),
(7,49,180,120)

insert into Player_Contracts values
(1,1,'2022-01-01','2025-12-31',1500000),
(2,16,'2021-01-01','2024-12-31',2200000),
(3,31,'2020-01-01','2026-12-31',3000000),
(4,33,'2019-01-01','2025-12-31',2800000)

insert into Awards values
(1,'Player of the Year',1,2023),
(2,'Golden Boot',16,2022),
(3,'MVP',31,2021),
(4,'Best Shooter',33,2020)

insert into Injuries values
(1,5,'Back Injury',45),
(2,19,'Hamstring',30),
(3,32,'Knee Injury',60) 

select * from Sports
select * from Teams 
select * from Players
select * from Coaches
select * from Team_Coaches
select * from Venues
select * from Matches
select * from Match_Results
select * from Player_Stats
select * from Player_Contracts
select * from Awards
select * from Injuries

-- 1.Count total Players
select count(*) from Players

-- 2.Show players ordered by birth date
select * from Players order by dob

-- 3. Find all Batsmen
select * from Players where position = 'Batsman'

-- 4. Display teams playing cricket
select t.team_name
from Teams t join Sports s
on t.sport_id = s.sport_id
where s.sport_name = 'Cricket'

-- 5. Show distinct player position
select distinct position from Players

-- 6. Find oldest player
select * from Players order by dob limit 1

-- 7. Count players in each team
select team_id, count(*) from Players group by team_id

-- 8. Count teams under each sport
select sport_id, count(*) from Teams group by sport_id

-- 9. Display teams having more than 5 players
select team_id from Players
group by team_id having count(*)>5

-- 10. Find players born after 1995
select * from Players where dob>'1995-01-01'

-- 11. Show players whose first name starts with "S"
select * from Players where first_name like "S"

-- 12. Display team names with their sport
select t.team_name, s.sport_name
from Teams t join Sports s
on t.sport_id = s.sport_id

-- 13. Find players without a position
select * from Players where position is null

-- 14.Get youngest player in each team
select team_id, max(dob)
from Players group by (team_id)

-- 15. Show teams with no player
select t.team_id,t.team_name
from Teams t left join Players p
on t.team_id = p.team_id
where p.player_id is null

-- 16.Update a player's position
update Players set position='All-Rounder'
where player_id=1

-- 17. Delete players older than 40
delete from Players
where dob<'1985-01-01'

-- 18. Find teams playing football
select team_name from Teams
where sport_id = (select sport_id from Sports where sport_name='Football')

-- 19. Display total players per sport
select s.sport_name, count(p.player_id)
from Sports s
join Teams t on s.sport_id=t.sport_id
join Players p on t.team_id=p.team_id
group by s.sport_name

-- 20. Show players who are goalkeepers
select * from Players where position='Goalkeeper'

-- 21. Find the average age of players
select avg(year(curdate())-year(dob)) from Players
    
-- 22. Find team with maximum players
select team_id, count(*) as total
from Players group by team_id
order by total desc limit 1

-- 23. Display sport having highest number of teams
select sport_id, count(*) as total
from Teams group by sport_id
order by total desc limit 1

-- 24. List players who never played a match
select * from Players
where player_id not in (select player_id from Player_Stats)

-- 25. Show players with contracts expiring this year
select * from Player_Contracts
where year(end_date)=year(curdate())

-- 26. Find teams without coaches
select t.team_name
from Teams t left join Team_Coaches tc
on t.team_id=tc.team_id
where tc.coach_id is null

-- 27. Get top scorer from each team
select p.player_id, p.first_name,p.last_name, p.team_id, ps.goals_scored
from Players p
join Player_Stats ps on p.player_id = ps.player_id
where (p.team_id, ps.goals_scored)
in (select p2.team_id, max(ps2.goals_scored)
    from Players p2
    join Player_Stats ps2 on p2.player_id = ps2.player_id
    group by p2.team_id)

-- 28. Display teams that never won a match
select team_id from Teams 
where team_id not in (select winner_team_id from Match_Results)

-- 29. Rank players by range
select first_name,
rank() over (order by dob)
from Players

-- 30. Use VIEW to show player and team details
create view PlayerTeamView as
select p.first_name, t.team_name
from Players p join Teams t
on p.team_id=t.team_id

-- 31. Use JOIN to display player, team and sport
select p.first_name, t.team_name, s.sport_name
from Players p
join Teams t on p.team_id=t.team_id
join Sports s on t.sport_id=s.sport_id

-- 32. Create a trigger to update team count
create trigger after_insert
after insert on Players
for each row
update Teams set team_id=team_id

-- 33. Use subquery to find the senior-most player
select * from Players
where dob =(select min(dob) from Players)

-- 34. Create an index on player name
create index idx_player
on Players(first_name)

-- 35. Create a transaction for player transfer
start transaction
update Players set team_id=5 where player_id=2
commit