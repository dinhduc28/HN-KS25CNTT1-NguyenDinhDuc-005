create database ktr2;
use ktr2;

-- đội bóng 
create table teams(
	team_id varchar(5) primary key not null,
    team_name varchar(100)  not null unique,
    stadium varchar(100) not null,
    coach varchar(100) not null,
    market_value decimal(15,2) not null,
    status varchar(20) not null 
);

-- cầu thủ 
create table player (
	player_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    position varchar (50) not null,
    nationality varchar(50) not null,
    team_id varchar(5) not null,
    salary decimal(15,2) not null,
    foreign key (team_id) references teams(team_id)
);

-- trận đấu 
create table matches(
	match_id int primary key auto_increment,
    team_id varchar(5) not null,
    opponent_name varchar(100) not null,
    match_date datetime not null,
    ticket_sold int,
    foreign key(team_id) references teams(team_id)
);

-- thống kê cầu thủ 
create table statistic(	
	stat_id int primary key auto_increment,
    match_id int not null,
    player_id varchar(5) not null ,
    goals int not null ,
    assists int not null,
    foreign key(match_id) references matches(match_id),
    foreign key(player_id) references player(player_id)
);

-- 1. CHECK
alter table teams
add constraint chk_market_value
check (market_value > 0);

-- 2. DEFAULT
alter table teams
alter status set default 'Active';

-- 3. thêm birth_year
alter table player
add column birth_year int;



insert into teams
values
('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');


insert into player(player_id,full_name,position,nationality,team_id,salary,birth_year)
values
('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002);

insert into matches values
(1, 'T01', 'Arsenal', '2025-11-10 20:00:00', 55000), 
(2, 'T03', 'Manchester United', '2025-11-12 18:30:00', 60000), 
(3, 'T05', 'Manchester City', '2025-11-15 22:00:00', 40000), 
(4, 'T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

insert into statistic values
(1, 1, 'P01', 2, 0),
(2, 1, 'P02', 1, 1), 
(3, 2, 'P03', 1, 0), 
(4, 3, 'P01', 1, 0),
(5, 3, 'P05', 0, 1);



update teams
set coach= 'Ruud van Nistelrooy'
where team_id='T04';

update player 
set salary = salary * 1.1
where nationality ='Anh';

delete from statistic
where goals = 0 and assists = 0;

update teams
set status='Relegated'
where market_value < 900000000;


update matches
set ticket_sold = 0
where ticket_sold is null
and month(match_date) = 11
and year(match_date) = 2025;



select full_name 
from player 
where salary between 200000 and 400000;

select full_name, position 
from player
where full_name LIKE '%b%';

select team_name, stadium 
from teams
order by market_value desc;


select full_name 
from player
order by birth_year desc
limit 3;


select match_date 
from matches
where month(match_date) = 11
and year(match_date) = 2025;


select p.full_name, s.goals
from statistic s
join player p on s.player_id = p.player_id
where s.goals between 1 and 3;