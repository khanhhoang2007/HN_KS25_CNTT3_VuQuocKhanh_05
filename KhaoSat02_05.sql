create database de05;
use de05;
-- Tạo bảng 
create table teams(
	team_id varchar(5) primary key not null,
    team_name varchar(100) not null unique,
    stadium varchar(100) not null,
    coach varchar(100) not null,
    market_value decimal(15,2) not null,
    team_status varchar(20)
);

create table players(
	player_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    player_position varchar(50) not null,
    nationality varchar(50) not null,
    team_id varchar(5) not null,
    salary decimal(15,2),
    foreign key (team_id) references teams(team_id)
);

create table matches(
	match_id int primary key not null auto_increment,
    team_id varchar(5) not null,
    opponent_name varchar(100) not null,
    match_date datetime not null,
    ticket_sold int,
    foreign key (team_id) references teams(team_id)
);

create table statistics(
	stat_id int primary key not null auto_increment,
    match_id int not null,
    player_id varchar(5) not null,
    goals int not null,
    assists int not null,
    foreign key (match_id) references matches(match_id),
	foreign key (player_id) references players(player_id)
);

-- Thêm ràng buộc
alter table teams
add constraint chk_market_value
check (market_value > 0);

alter table teams
alter column team_status set default 'Active';

alter table players
add column birth_year int;

-- Chèn dữ liệu vào bảng 
insert into teams(team_id,team_name,stadium,coach,market_value,team_status)
values ('T01', 'Manchester City', 'Etihad', 'Pep Guardiola', 1200000000.00, 'Active'), 
		('T02', 'Arsenal', 'Emirates', 'Mikel Arteta', 1100000000.00, 'Active'), 
		('T03', 'Liverpool', 'Anfield', 'Arne Slot', 900000000.00, 'Active'), 
		('T04', 'Manchester United', 'Old Trafford', 'Erik ten Hag', 850000000.00, 'Suspended'), 
		('T05', 'Chelsea', 'Stamford Bridge', 'Enzo Maresca', 950000000.00, 'Active');
        

insert into players(player_id,full_name,player_position,nationality,team_id,salary,birth_year)
values ('P01', 'Erling Haaland', 'Tiền đạo', 'Na Uy', 'T01', 400000.00, 2000), 
		('P02', 'Bukayo Saka', 'Tiền vệ', 'Anh', 'T02', 300000.00, 2001), 
		('P03', 'Mohamed Salah', 'Tiền đạo', 'Ai Cập', 'T03', 350000.00, 1992), 
		('P04', 'Bruno Fernandes', 'Tiền vệ', 'Bồ Đào Nha', 'T04', 250000.00, 1994), 
		('P05', 'Cole Palmer', 'Tiền đạo', 'Anh', 'T05', 150000.00, 2002); 

insert into matches(match_id,team_id,opponent_name,match_date,ticket_sold) 
values (1, 'T01', 'Arsenal', '2025-11-10 20:00:00', 55000), 
		(2, 'T03', 'Manchester United', '2025-11-12 18:30:00', 60000), 
		(3, 'T05', 'Manchester City', '2025-11-15 22:00:00', 40000), 
		(4, 'T02', 'Liverpool', '2025-12-01 21:00:00', 60000);

insert into statistics(match_id,player_id,goals,assists)
values  (1, 'P01', 2, 0),
		(1, 'P02', 1, 1),
		(2, 'P03', 1, 0),
		(3, 'P01', 1, 0),
		(3, 'P05', 0, 1);  
-- Cập nhật coach của đội bóng 'T04' thành 'Ruud van Nistelrooy'.
update teams
set coach = 'Ruud van Nistelrooy'
where team_id = 'T04';
-- Tăng lương tuần (salary) thêm 10% cho tất cả cầu thủ có quốc tịch 'Anh'. 
update players
set salary = salary * 1.1
where nationality = 'Anh';
-- Xóa các thống kê (Statistics) của cầu thủ không ghi bàn
-- và không kiến tạo (goals = 0 và assists = 0).
delete from statistics
where goals = 0
and assists = 0;
-- Cập nhật status của các đội bóng có giá trị 
-- đội hình dưới 900,000,000 thành 'Relegated'.
update teams
set team_status = 'Relegated'
where market_value < 900000000;
-- Cập nhật ticket_sold thành 0 cho các trận đấu diễn ra 
-- trong tháng 11/2025 mà số vé đang để trống (NULL).  
update matches
set ticket_sold = 0
where ticket_sold is null
and match_date between '2025-11-01' and '2025-11-30';

-- 1, Liệt kê các cầu thủ có mức lương tuần từ 200,000 đến 400,000 Euro.
select *
from players
where salary between 200000 and 400000;

-- 2, Lấy full_name, position của cầu thủ có họ 'b' .
 select
	 full_name,
	 player_position
 from players
 where full_name like '%b%';
 
-- 3, Hiển thị team_name, stadium, sắp xếp theo market_value giảm dần.
select
	team_name,
    stadium,
    market_value
from teams
order by market_value desc;

-- 4, Lấy ra 3 cầu thủ trẻ nhất (dựa trên birth_year).
select *
from players
order by birth_year desc
limit 3;

-- 5, Hiển thị danh sách các trận đấu diễn ra trong tháng 11/2025.
select *
from matches
where match_date between '2025-11-01' and '2025-11-30';

-- 6, Tìm đội bóng có tên bắt đầu bằng 'Man' hoặc kết thúc bằng 'City'.
select *
from teams
where team_name like 'Man%' or team_name like '%City';

-- 7, Lấy thông tin cầu thủ có số bàn thắng trong một trận đấu từ 1 đến 3 bàn. 
select p.*
from players p
join statistics s on p.player_id = s.player_id
where s.goals between 1 and 3;
-- 8, Sắp xếp danh sách đội bóng theo tên sân vận động (stadium) từ A-Z..


-- Nâng cao
-- 1, Hiển thị match_id, full_name (cầu thủ), goals, match_date của các cầu thủ thuộc quốc tịch 'Na Uy'.
select 
    m.match_id,
    p.full_name,
    s.goals,
    m.match_date
from players p
join statistics s on p.player_id = s.player_id
join matches m on s.match_id = m.match_id
where p.nationality = 'Na Uy';

-- 2, Thống kê mỗi quốc tịch (nationality) hiện có bao nhiêu cầu thủ trong giải đấu.
select 
    nationality,
    count(*) as total_players
from players
group by nationality;

-- 3, Liệt kê tên đội bóng và tổng số trận đấu mà họ đã tham gia với tư cách là đội chủ nhà (hiển thị cả đội chưa đá trận chủ nhà nào).
select 
    t.team_name,
    count(m.match_id) as total_home_matches
from teams t
left join matches m on t.team_id = m.team_id
group by t.team_id, t.team_name;

-- 4, Tìm các cầu thủ chưa từng ghi bàn hoặc kiến tạo trong bất kỳ trận đấu nào.
select *
from players p
where p.player_id not in (
    select player_id
    from statistics
    where goals > 0 or assists > 0
);

-- 5, Tính tổng số tiền lương tuần mà mỗi đội bóng phải chi trả (dựa trên danh sách cầu thủ hiện có).
select 
    t.team_name,
    sum(p.salary) as total_salary
from teams t
join players p on t.team_id = p.team_id
group by t.team_id, t.team_name;

-- 6, 