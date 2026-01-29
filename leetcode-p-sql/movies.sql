

create table actors(author_id serial primary key,
	first_name varchar(150),
	last_name varchar(150),
	gender char(1),
	dateOfBirth Date,
	updatedDate date
);





create table directors(director_id serial primary key,
	first_name varchar(150),
	last_name varchar(150),
	date_of_birth date,
	nationality varchar(50)
);

drop table directors;






create table movies(movie_id serial primary key,
	movie_name varchar(100),
	movie_length int,
	movie_lang varchar(20),
	age_certificate varchar(200),
	release_date date,
	director_id int references directors(director_id)
);

drop table movies;




create table movies_revenue(revenue_id serial primary key,
movie_id int references movies(movie_id),
revenue_domestic numeric(10,2),
revenue_international numeric(10,2)
);

drop table movies_revenue;


--create the junction table

create table movies_actors(movie_id int references movies(movie_id),
	actors_id int references movies_actors(director_id),
	primary key(movie_id,director_id)
	);

drop table movies_actors;


INSERT INTO directors (first_name,last_name,date_of_birth,nationality) VALUES
('Tomas','Alfredson','1965-04-01','Swedish'),
('Paul','Anderson','1970-06-26','American'),
('Wes','Anderson','1969-05-01','American'),
('Richard','Ayoade','1977-06-12','British'),
('Luc','Besson','1959-03-18','French'),
('James','Cameron','1954-08-16','American'),
('Guillermo','del Toro','1964-10-09','Mexican'),
('Victor','Fleming','1889-02-23','American'),
('Francis','Ford Coppola','1939-04-07','American'),
('Kinji','Fukasaku','1930-07-03','Japanese'),
('Florian ','Henckel von Donnersmarck','1973-05-02','German'),
('Terry','Jones','1942-02-01','British'),
('Stanley','Kubrick','1928-07-26','American'),
('John','Lasseter','1957-01-12','American'),
('Ang','Lee','1954-10-23','Chinese'),
('Bruce','Lee','1940-11-27','Chinese'),
('George','Lucas','1944-05-14','American'),
('Martin','McDonagh','1970-03-26','British'),
('James','McTeigue','1967-12-29','Australian'),
('Fernando','Meirelles','1955-11-09','Brazilian'),
('Hayao ','Miyazaki','1941-01-05','Japanese'),
('Paulo','Morelli','1966-03-10','Brazilian'),
('Chan-wook','Park','1963-08-23','South Korean'),
('Sam','Raimi','1959-10-23','American'),
('Mark','Romanek','1959-09-18','American'),
('Martin','Scorsese','1942-11-17','American'),
('Ridley','Scott','1937-11-30','British'),
('Tony','Scott','1944-06-21','British'),
('Zack','Snyder','1966-03-01','American'),
('Sion','Sono','1961-12-18','Japanese'),
('Steven','Spielberg','1946-12-18','American'),
('Robert','Stevenson','1905-03-31','British'),
('Quentin','Tarantino','1963-03-27','American'),
('Robert','Wise','1914-09-10','American'),
('Kar Wai','Wong','1958-07-17','Chinese'),
('Robert','Zemeckis','1952-05-14','American'),
('Yimou','Zhang','1950-04-02','Chinese');


INSERT INTO movies (movie_name,movie_length,movie_lang,release_date,age_certificate,director_id) VALUES
('A Clockwork Orange','112','English','1972-02-02','18','13'),
('Apocalypse Now','168','English','1979-08-15','15','9'),
('Battle Royale ','111','Japanese','2001-01-04','18','10'),
('Blade Runner ','121','English','1982-06-25','15','27'),
('Chungking Express','113','Chinese','1996-08-03','15','35'),
('City of God','145','Portuguese','2003-01-17','18','20'),
('City of Men','140','Portuguese','2008-02-29','15','22'),
('Cold Fish','108','Japanese','2010-09-12','18','30'),
('Crouching Tiger Hidden Dragon','139','Chinese','2000-07-06','12','15'),
('Eyes Wide Shut','130','English','1999-07-16','18','13'),
('Forrest Gump','119','English','1994-07-06','PG','36'),
('Gladiator','165','English','2000-05-05','15','27'),
('Gone with the Wind','123','English','1939-12-15','PG','8'),
('Goodfellas','148','English','1990-09-19','15','26'),
('Grand Budapest Hotel','117','English','2014-07-03','PG','3'),
('House of Flying Daggers','134','Chinese','2004-03-12','12','37'),
('In the Mood for Love','124','Chinese','2001-02-02','12','35'),
('Jaws','134','English','1975-06-20','12','31'),
('Leon','123','English','1994-11-18','15','5'),
('Let the Right One In','128','Swedish','2008-10-24','15','1'),
('Life of Brian','126','English','1979-08-17','15','12'),
('Life of Pi','129','English','2012-11-21','PG','15'),
('Mary Poppins','87','English','1964-08-29','U','32'),
('Never Let Me Go','117','English','2010-09-15','15','25'),
('Oldboy','130','Korean','2005-03-25','18','23'),
('Pans Labyrinth','98','Spanish','2006-12-29','PG','7'),
('Ponyo','107','Japanese','2009-08-14','U','21'),
('Pulp Fiction','136','English','1994-10-14','15','33'),
('Raging Bull','132','English','1980-11-14','18','26'),
('Rushmore','104','English','1998-11-12','12','3'),
('Spider-Man','118','English','2002-05-03','PG','24'),
('Spider-Man 2','115','English','2004-06-30','PG','24'),
('Spider-Man 3','112','English','2007-05-04','PG','24'),
('Spirited Away','120','Japanese','2001-06-19','U','21'),
('Star Wars: A New Hope','123','English','1977-05-25','PG','17'),
('Star Wars: Empire Strikes Back','150','English','1980-05-21','PG','17'),
('Star Wars: Return of the Jedi','139','English','1983-05-25','PG','17'),
('Submarine','115','English','2011-06-03','15','4'),
('Taxi Driver','117','English','1976-02-7','15','26'),
('The Darjeeling Limited','119','English','2007-09-29','PG','3'),
('The Fifth Element','149','English','1997-05-09','12','5'),
('The Lives of Others','165','German','2007-02-09','15','11'),
('The Shining','126','English','1980-05-23','18','13'),
('The Sound of Music','91','English','1965-03-02','U','34'),
('The Wizard of Oz','120','English','1939-08-25','U','8'),
('There Will Be Blood','168','English','2007-12-26','15','2'),
('Three Billboards Outside Ebbing, Missouri ','134','English','2017-11-10','15','18'),
('Titanic','143','English','1997-12-19','12','6'),
('Top Gun','121','English','1986-05-16','12','28'),
('Toy Story','95','English','1995-11-22','U','14'),
('V for Vendetta','140','English','2006-03-17','12','19'),
('Watchmen','138','English','2009-03-06','12','29'),
('Way of the Dragon ','99','Chinese','1972-06-01','12','16');




INSERT INTO movies_revenue (revenue_id,movie_id,revenue_domestic,revenue_international) VALUES
('1','45','22.2','1.3'),
('2','13','199.4','201.2'),
('3','23','102.1',NULL),
('4','44','158.7',NULL),
('6','1','27.1',NULL),
('7','53',NULL,NULL),
('17','18','260.3','210.9'),
('9','39','28.1',NULL),
('5','35','461.2','314.2'),
('13','2','83.4',NULL),
('15','21','19.6',NULL),
('8','36','290.3','247.8'),
('11','43','44.1',NULL),
('12','29','23.1',NULL),
('14','4','33.3',NULL),
('10','37','309.1','166.2'),
('16','49','180.1','177.3'),
('18','14','46.6',NULL),
('21','11','330.3','348.1'),
('20','28','107.9','106.2'),
('19','19',NULL,NULL),
('23','50','192.1','182.4'),
('22','5',NULL,NULL),
('27','41','64.1','200.3'),
('24','48','659.2','1528.1'),
('25','30','16.9',NULL),
('26','10','55.7','106.3'),
('30','12','188.2','273.4'),
('28','9','128.1','85.1'),
('29','3',NULL,NULL),
('32','17','2.9','10.2'),
('31','34','11.1','265.4'),
('33','31','404.1','418.1'),
('37','6','8.2','23.5'),
('35','16','11.1','82.5'),
('36','32','374.1','410.4'),
('34','25','1.1','13.8'),
('38','51','71.2','62.5'),
('40','26','37.8','46.4'),
('48','42','11.3','66.1'),
('39','33','337','554'),
('51','40','11.9','23.2'),
('41','46','39.9','35.8'),
('42','7','0.3','2.2'),
('49','20','2.1','9.1'),
('45','52','107.5','77.5'),
('44','27','15.1','186.7'),
('47','8',NULL,NULL),
('46','24','2.4','7.1'),
('43','38','0.5','0.4'),
('50','22','124.9','484.1'),
('52','15','59.3','115.5'),
('53','47','54.5','104.7');



create table movies_actors(movie_id int references movies(movie_id),
actor_id int references actors(actor_id),
primary key(movie_id,actor_id));


drop table movies_actors;

INSERT INTO movies_actors (movie_id,actor_id) VALUES
('1','52'),
('2','50'),
('3','23'),
('4','26'),
('5','14'),
('6','6'),
('7','2'),
('8','15'),
('8','40'),
('9','20'),
('10','38'),
('11','9'),
('12','21'),
('13','9'),
('14','17'),
('15','25'),
('16','9'),
('17','21'),
('18','38'),
('19','47'),
('20','30'),
('21','43'),
('22','12'),
('23','10'),
('23','49'),
('24','7'),
('25','15'),
('25','31'),
('25','32'),
('25','33'),
('26','46'),
('27','46'),
('28','14'),
('28','29'),
('28','39'),
('29','8'),
('30','48'),
('31','47'),
('32','27'),
('33','31'),
('33','32'),
('33','33'),
('34','43'),
('35','15'),
('36','6'),
('37','35'),
('37','36'),
('37','37'),
('38','2'),
('38','4'),
('38','35'),
('38','36'),
('38','37'),
('39','39'),
('40','31'),
('40','32'),
('40','33'),
('41','46'),
('42','3'),
('43','8'),
('44','13'),
('45','30'),
('46','9'),
('47','24'),
('48','45'),
('49','42'),
('50','15'),
('51','52'),
('52','35'),
('53','52');

drop table actors;

create table actors(actor_id serial primary key,first_name varchar(150),last_name varchar(150),gender char(1),date_of_birth date);

INSERT INTO actors (first_name,last_name,gender,date_of_birth) VALUES
('Malin','Akerman','F','1978-05-12'),
('Tim','Allen','M','1953-06-13'),
('Julie','Andrews','F','1935-10-01'),
('Ivana','Baquero','F','1994-06-11'),
('Lorraine','Bracco','F','1954-10-02'),
('Alice','Braga','F','1983-04-15'),
('Marlon','Brando','M','1924-04-03'),
('Adrien','Brody','M','1973-04-14'),
('Peter','Carlberg','M','1950-12-08'),
('Gemma','Chan','F','1982-11-29'),
('Chen','Chang','M','1976-10-14'),
('Graham','Chapman','M','1941-01-08'),
('Pei-pei','Cheng','F','1946-12-04'),
('Maggie ','Cheung','F','1964-09-20'),
('Min-sik','Choi','M','1962-05-30'),
('Yun-fat','Chow','M','1955-05-18'),
('John','Cleese','M','1939-10-27'),
('Paddy','Considine','M','1973-09-05'),
('Abbie','Cornish','F','1982-08-07'),
('Brian','Cox','M','1946-06-01'),
('Scatman','Crothers','M','1910-05-23'),
('Russell','Crowe','M','1964-04-07'),
('Tom','Cruise','M','1962-07-03'),
('Darlan','Cunha','M','1988-07-26'),
('Willem','Dafoe','M','1955-07-22'),
('Paul','Dano','M','1984-06-19'),
('Daniel','Day-Lewis','M','1957-04-29'),
('Robert','De Niro','M','1943-08-17'),
(null,'Denden','M','1950-01-23'),
('Leonardo','DiCaprio','M','1974-11-11'),
('Peter','Dinklage','M','1969-06-11'),
('Hiroki','Doi','M','1999-08-10'),
('Kirsten','Dunst','F','1982-04-30'),
('Shelley','Duvall','F','1949-07-07'),
('Ralph','Fiennes','M','1962-12-22'),
('Leandro','Firmino','M','1978-06-23'),
('Carrie','Fisher','F','1956-10-21'),
('Harrison','Ford','M','1942-07-13'),
('Jodie','Foster','F','1962-11-19'),
('James','Franco','M','1978-04-19'),
('Dillon','Freasier','M','1996-03-06'),
('Tatsuya','Fujiwara','M','1982-05-15'),
('Mitsuru','Fukikoshi','M','1965-02-17'),
('Clark','Gable','M','1901-02-01'),
('Mason','Gamble','M','1986-01-16'),
('Xian','Gao','M',null),
('Andrew','Garfield','M','1983-08-20'),
('Judy','Garland','F','1922-06-10'),
('Martina','Gedeck','F','1961-09-14'),
('Jeff','Goldblum','M','1952-10-22'),
('Carla','Gugino','F','1971-08-29'),
('Alec','Guiness','M','1914-04-02'),
('Jackey','Haley','M','1961-07-14'),
('Mark','Hamill','M','1951-09-25'),
('Tom','Hanks','M','1956-07-09'),
('Daryl','Hannah','F','1958-12-03'),
('Woody','Harrelson','M','1961-07-23'),
('Rutger','Hauer','M','1944-01-23'),
('Sally','Hawkins','F','1976-04-27'),
('Kare','Hedebrant','M','1995-06-28'),
('Rumi','Hiiragi','F','1987-08-01'),
('Ian','Holm','M','1931-09-12'),
('Dennis','Hopper','M','1936-05-17'),
('Eric','Idle','M','1943-03-29'),
('Miyu','Irino','M','1988-02-19'),
('Samuel','Jackson','M','1948-12-21'),
('Terry','Jones','M','1942-02-01'),
('Milla','Jovovich','F','1975-12-17'),
('Megumi','Kagurazaka','F','1981-09-28'),
('Takeshi','Kaneshiro','M','1973-10-11'),
('Hei-Jung','Kang','F','1982-01-04'),
('Irfan','Khan','M','1967-01-07'),
('Nicole','Kidman','F','1967-06-20'),
('Val','Kilmer','M','1959-12-31'),
('Takeshi','Kitano','M','1947-01-18'),
('Keira','Knightley','F','1985-03-26'),
('Sebastian','Koch','M','1962-05-31'),
('Asuka','Kurosawa','F','1971-12-22'),
('Andy','Lau','M','1961-09-27'),
('Jude','Law','M','1972-12-29'),
('Lina','Leandersson','F','1995-09-27'),
('Bruce','Lee','M','1940-11-27'),
('Vivien','Leigh','F','1913-11-05'),
('Tony','Leung','M','1962-06-27'),
('Ray','Liotta','M','1954-12-18'),
('Danny','Lloyd','M','1972-10-13'),
('Sihung','Lung','M','1930-01-01'),
('Aki','Maeda','F','1985-07-11'),
('Tobey','Maguire','M','1975-06-27'),
('Francis','McDormand','F','1957-06-23'),
('Malcolm','McDowell','M','1943-06-13'),
('Alfred','Molina','M','1953-05-24'),
('Cathy','Moriarty','F','1960-11-29'),
('Ulrich','Muhe','M','1953-06-20'),
('Carey','Mulligan','F','1985-05-28'),
('Bill','Murray','M','1950-09-21'),
('Mari','Natsuki','F','1952-05-02'),
('Jack','Nicholson','M','1937-04-22'),
('Connie','Nielsen','F','1965-07-03'),
('Ika','Nord','F','1960-04-29'),
('Chuck','Norris','M','1940-03-10'),
('Edward','Norton','M','1969-08-18'),
('Gary','Oldman','M','1958-03-21'),
('Yasmin','Paige','F','1991-06-24'),
('Michael','Palin','M','1943-05-05'),
('Rebecca','Pan','F','1931-12-29'),
('Joe','Pesci','M','1943-02-09'),
('Joaquin','Phoenix','M','1974-10-28'),
('Natilie','Portman','F','1981-06-09'),
('Per','Ragnar','M','1941-05-29'),
('Oliver','Reed','M','1938-02-13'),
('Jean','Reno','M','1948-07-30'),
('Tony','Revolori','M','1996-04-28'),
('Craig','Roberts','M','1991-01-21'),
('Sam','Rockwell','M','1968-11-05'),
('Alexandre','Rodrigues','M','1983-05-21'),
('Saoirse','Ronan','F','1994-04-12'),
('Roy','Scheider','M','1932-11-10'),
('Jason','Schwartzmann','M','1980-06-26'),
('Suraj','Sharma','M','1993-03-21'),
('Martin','Sheen','M','1940-08-03'),
('Douglas','Silva','M','1988-09-27'),
('Dandan','Song','F','1961-08-25'),
('Rafe','Spall','M','1983-03-10'),
('Tilda','Swinton','F','1960-11-05'),
('George','Tokoro','M','1955-01-26'),
('Noah','Taylor','M','1969-09-04'),
('Uma','Thurman','F','1970-04-29'),
('John','Travolta','M','1954-02-18'),
('Chris','Tucker','M','1971-08-31'),
('Dick','Van Dyke','M','1925-12-13'),
('Hugo','Weaving','M','1960-04-04'),
('Olivia','Williams','F','1968-07-26'),
('Mykelti','Williamson','M','1957-03-04'),
('Bruce','Willis','M','1955-03-19'),
('Luke','Wilson','M','1971-09-21'),
('Owen','Wilson','M','1968-11-18'),
('Patrick','Wilson','M','1973-07-03'),
('Kate','Winslet','F','1975-10-05'),
('Faye','Wong','F','1969-08-08'),
('Robin','Wright','F','1966-04-08'),
('Michelle','Yeoh','F','1962-08-06'),
('Ji-tae','Yoo','M','1976-04-13'),
('Jin-seo','Yoon','F','1983-08-05'),
('Sean','Young','F','1959-11-20'),
('Billy','Zane','M','1966-02-24'),
('Ziyi','Zhang','F','1979-02-09');



select * from actors;

select first_name,length(first_name) as length from actors a order by length desc;


select * from movies;

select movie_name, length(movie_name) as length_of_movie_name from movies order by length_of_movie_name desc;

select movie_name, length(movie_name) as movie_length from movies order by 2 desc;

select movie_name,length(movie_lang) as movie_length from movies order by 4 desc;

select movie_name,length(movie_lang) as movie_length from movies order by 2 desc;

select length('City of God');


select * from movies;

select * from actors;

select first_name,last_name,date_of_birth from actors order by first_name desc , date_of_birth asc ;

select first_name,last_name,date_of_birth from actors where last_name = 'Denden';

insert into actors (last_name,date_of_birth ) values ('Denden','1949-01-23');

create table num_sorting(num int);

insert into num_sorting(num) values(1);
insert into num_sorting(num) values(2);
insert into num_sorting(num) values(3);
insert into num_sorting(num) values(4);
insert into num_sorting(num) values(5);
insert into num_sorting(num) values(6);
insert into num_sorting(num) values(null);


select * from num_sorting;

select num from num_sorting order by num desc first null;

select num from num_sorting order by num asc;


select num from num_sorting order by num asc nulls last;

select num from num_sorting order by num desc nulls last;

select * from num_sorting order by num desc nulls first;

insert into num_sorting (num) values (6) returning *;

insert into num_sorting(num) values (7) returning *;


select * from num_sorting order by num desc nulls last;

select distinct(num) from num_sorting order by num asc nulls last ;


--get all records from the movies table
select * from movies ;


select movie_lang from movies;

--retrive the distinct records from movie_lang column of movies
select distinct(movie_lang) from movies order by 1;


select * from movies;

select distinct movie_lang , movie_length from movies;

select movie_lang from movies where movie_lang ='English';


select * from movies ; 

select * from movies where movie_lang = 'English' and age_certificate  = '18';

--get all the english or chinese movies

select * from movies where movie_lang = 'English' or movie_lang = 'Chinese';


select * from directors;


select * from directors order by date_of_birth asc limit 5;

select * from directors order by date_of_birth asc fetch first 5 rows only;


select * from directors order by date_of_birth asc fetch first 5 rows only;


select * from directors order by 1 asc fetch first 3 rows only;

select * from directors order by 2 asc nulls last fetch first 3 rows only;

select * from actors;

select * from actors where gender = 'F' order by date_of_birth desc fetch first 10 rows only offset 5;

select * from movies ;
select * from movies where movie_lang in ('English','Japanese','Chinese');

select * from movies where age_certificate in ('13','PG') order by age_certificate asc;


--get all movies where director id is not 13 or 10
select * from directors where director_id not in (13,10);

select * from actors where actor_id not in (1,2,3,4);

--get all the actors birth of date btween 1991 to 1995

select * from actors


select * from actors where date_of_birth between '01-01-1991' and '01-01-1995' order by date_of_birth asc;

select * from actors where date_of_birth between '01-02-1995' and '02-03-1997' order by date_of_birth asc;

select * from actors where date_of_birth between '01-02-1954' and '01-01-2002' order by date_of_birth asc;



--get all movies released between 1998 to 2000
select * from movies;

select * from movies where release_date between '01-01-1997' and '01-01-2002' order by release_date asc;

select * from movies_revenue ;

--get all the movies where movies revenue domestic is between 103 to 105

select * from movies_revenue mr where mr.revenue_domestic between 99 and 105;


select 'hello' like 'hello'

select 'hello' like 'h%'

select 'hello' like '%o%';

select 'hello' like '%e%';

select 'hello' like '__ll_';


select 'hello' like '_ell_'

select * from actors;


select first_name from actors where first_name like 'A%';


select first_name from actors where first_name like 'B%';


select first_name from actors where last_name like 'S%';


select * from actors where first_name like '_uraj' order by actor_id desc nulls last limit 1;


select * from actors where first_name like '_vana' order by first_name desc nulls first;


select * from actors where first_name like '%a%' fetch first 5 rows only;


select 'text' || ' ' || 'text';


select first_name,last_name , first_name || ' ' || last_name as full_name from actors ;

select cast('suraj' as character(10)) as name;

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

create table json_table(json_key uuid default uuid_generate_v4(), json_data json);


select * from json_table;

insert into json_table(json_data) values (
	('[1,2,3,4]'),
	('[3,4,5,6]'),
	('[7,8,9,0]'),
	('{"key": "value"}')
);



create table employees (emp_id int, emp_name varchar(50),dept_id int);

drop
 table employee ;

INSERT INTO employees VALUES
(1, 'Amit', 10),
(2, 'Neha', 20),
(3, 'Ravi', 10),
(4, 'Pooja', 30);

INSERT INTO departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance');


create table users(user_id int, user_name varchar(50), country varchar(50));

create table events(
	event_id int,
	user_id int,
	event_type varchar(30),
	event_date date 
	);

select * from events;


insert into users values
(1, 'suraj', 'India'),
(2, 'Rahul', 'India'),
(3, 'John', 'India');


insert into events values
(101,1,'login','2025-01-01'),
(102,2,'purchase','2025-01-02'),
(103,3,'login','2025-01-02'),
(104, 3, 'login', '2025-01-01');

insert into users (user_id,user_name,country) values
(4,'Raj','Ethopia')


select * from users;

--user name, country, event type, and event date
select u.user_id,u.user_name,u.country,e.event_type,e.event_date from users u inner join events e on u.user_id = e.user_id;


select u.user_id,u.user_name,u.country,e.event_type,e.event_date from users u inner join events e on u.user_id = e.user_id;



--Find daily active users (DAU) per country.
select count(distinct(u.user_id)) as active_users,u.country from users u inner join events e on u.user_id = e.user_id where e.event_type = 'login' group by u.country;

select * from users u ;
select * from events e;


select u.user_name,
u.country,
e.event_type, 
e.event_date
from users u
inner join events e on u.user_id = e.user_id ;

-- find the users who made more than 1 purchase
select 
u.user_name,
count(*) as purchase_count
from users u
inner join events e
on u.user_id = e.user_id
where e.event_type  = 'purchase'
group by u.user_name
having count(*) > 1;


select u.user_name,
count(*) as purchase_count
from users u
inner join events e
on u.user_id = e.user_id
where e.event_type = 'purchase'
group by u.user_name
having count(*) > 1;


drop table products;


create table customers(
	customer_id int,
	customer_name varchar(50),
	city varchar(30)
);

create table products(
	product_id int,
	product_name varchar(40),
	category varchar(30)
);

create table orders(
 order_id int,
 customer_id int,
 order_date Date
);


create table order_items(
	order_id int,
	product_id int,
	quantity int,
	price int
);







insert into customers values (1, 'Suraj','Pune'),
(2,'Rahul','Mumbai');


insert into products values 
(101,'Laptop','Electronics'),
(102,'Mouse','Electronics'),
(103,'Table','Furniture'),
(104,'Chai','Furniture')


insert into orders values
(1001,1,'2025-01-01'),
(1002,2,'2025-01-02')

insert into order_items values
(1001,101,1,60000),
(1001,102,2,1000),
(1002,103,1,5000);


insert into order_items values
(1001,101,1,60000),
(1001,102,2,1000),
(1002,103,1,5000);



select
c.customer_name,
p.product_name,
p.category,
oi.quantity * oi.price as total_price
from customers c
inner join orders o on c.customer_id = o.customer_id
inner join order_items oi on o.order_id = oi.order_id
inner join products p on oi.product_id = p.product_id;


--retruve the revenue per city

select c.city , sum (oi.quantity * oi.price) as revenue_per_city from customers c 
inner join orders o on c.customer_id = o.customer_id
inner join order_items oi on o.order_id = oi.order_id
group by c.city;


create table page_views(view_id int,user_id int,page_name varchar(50),view_time timestamp );



create table users_app(user_id int, signup_date Date, source varchar);

insert into users_app(user_id,signup_date, source) values 
(1, '2024-12-01','google'),
(2, '2024-12-02','facebook'),
(3, '2024-12-03','organic'),
(4, '2024-12-04','google'),
(5, '2024-12-05','referral'),
(6, '2024-12-06','google')





INSERT INTO page_views (view_id, user_id, page_name, view_time) VALUES
(101, 1, 'home',     '2024-12-01 10:05:00'),
(102, 1, 'product',  '2024-12-01 10:10:00'),
(103, 1, 'checkout', '2024-12-01 10:15:00'),

(104, 2, 'home',     '2024-12-02 11:00:00'),
(105, 2, 'product',  '2024-12-02 11:05:00'),

(106, 3, 'home',     '2024-12-03 09:30:00'),
(107, 3, 'checkout', '2024-12-03 09:45:00'),

(108, 4, 'home',     '2024-12-04 14:00:00'),

(109, 5, 'home',     '2024-12-05 16:00:00'),
(110, 5, 'product',  '2024-12-05 16:10:00'),
(111, 5, 'checkout', '2024-12-05 16:20:00');


--find the user who signed up and visited checkout page
select u.user_id, u.signup_date,p.page_name from users_app u inner join page_views p on u.user_id = p.user_id where p.page_name = 'checkout';


create table accounts(account_id int, accounts_status varchar(20));

create table transactions(txn_id int, account_id int,amount int,txn_date Date);


INSERT INTO accounts (account_id, accounts_status) VALUES
(101, 'ACTIVE'),
(102, 'ACTIVE'),
(103, 'SUSPENDED'),
(104, 'CLOSED'),
(105, 'ACTIVE'),
(106, 'ACTIVE'),
(107, 'SUSPENDED');




INSERT INTO transactions (txn_id, account_id, amount, txn_date) VALUES
(1, 101, 5000, '2024-01-05'),
(2, 101, -1200, '2024-01-10'),
(3, 101, 3000, '2024-02-01'),

(4, 102, 10000, '2024-01-03'),
(5, 102, -2500, '2024-01-15'),
(6, 102, -1500, '2024-02-10'),

(7, 103, 7000, '2024-01-08'),
(8, 103, -3000, '2024-01-20'),

(9, 104, 2000, '2023-12-25'),

(10, 105, 15000, '2024-02-05'),
(11, 105, -5000, '2024-02-12'),
(12, 105, -2000, '2024-02-20'),

(13, 106, 8000, '2024-01-18'),

(14, 108, 4000, '2024-02-25'); -- account_id not present in accounts



--fetch only transactions from active accounts
select a.account_id,a.accounts_status,t.txn_id, t.account_id,t.amount,t.txn_date from accounts a inner join transactions t on a.account_id = t.account_id where a.accounts_status = 'ACTIVE'

CREATE TABLE source_orders (
    order_id INT,
    updated_at TIMESTAMP
);

CREATE TABLE target_orders (
    order_id INT,
    last_loaded_at TIMESTAMP
);

INSERT INTO source_orders (order_id, updated_at) VALUES
(1, '2024-01-01 10:00:00'),
(2, '2024-01-01 11:30:00'),
(3, '2024-01-02 09:15:00'),
(4, '2024-01-03 14:45:00'),
(5, '2024-01-04 16:20:00');



INSERT INTO target_orders (order_id, last_loaded_at) VALUES
(1, '2024-01-01 10:00:00'),
(2, '2024-01-01 11:30:00'),
(3, '2024-01-02 09:15:00');



select s.order_id,s.updated_at
from source_orders s inner join target_orders t on s.order_id = t.order_id where s.updated_at > t.last_loaded_at ;


CREATE TABLE payments (
    payment_id INT,
    order_id INT,
    amount INT
);

CREATE TABLE orders (
    order_id INT,
    order_status VARCHAR(20)
);

drop table orders;

INSERT INTO orders (order_id, order_status) VALUES
(1001, 'CREATED'),
(1002, 'COMPLETED'),
(1003, 'COMPLETED'),
(1004, 'CANCELLED'),
(1005, 'CREATED'),
(1006, 'COMPLETED');


INSERT INTO payments (payment_id, order_id, amount) VALUES
(1, 1001, 500),
(2, 1002, 1500),
(3, 1002, 500),
(4, 1003, 2000),
(5, 1004, 700),
(6, 1007, 1000);  -- order_id not present in orders


select o.order_id , p.payment_id from orders o inner join payments p on o.order_id = p.order_id;

create table dim_customer(
	customer_id int,
	city varchar(30),
	start_date Date,
	end_date Date
);


create table fact_sales(
	sale_id int,
	customer_id int,
	sale_date Date,
	amount INT
);

drop table fact_sales;

--get customer city at the time of sale
INSERT INTO dim_customer (customer_id, city, start_date, end_date) VALUES
-- Customer 1 moved from Pune to Mumbai
(1, 'Pune',   '2023-01-01', '2023-08-31'),
(1, 'Mumbai', '2023-09-01', '9999-12-31'),

-- Customer 2 moved from Delhi to Bangalore
(2, 'Delhi',      '2022-05-01', '2023-12-31'),
(2, 'Bangalore',  '2024-01-01', '9999-12-31'),

-- Customer 3 never changed city
(3, 'Chennai', '2023-03-01', '9999-12-31');










INSERT INTO fact_sales (sale_id, customer_id, sale_date, amount) VALUES
(101, 1, '2023-03-15', 1200),  -- Pune
(102, 1, '2023-10-10', 1500),  -- Mumbai

(103, 2, '2023-06-20', 2000),  -- Delhi
(104, 2, '2024-02-05', 2500),  -- Bangalore

(105, 3, '2023-04-10', 1800),
(106, 3, '2024-01-15', 2200);







select f.sale_id,f.customer_id,d.city,f.sale_date,
f.amount from fact_sales f inner join dim_customer d on f.customer_id = d.customer_id;

select * from movies;

--select movies name,director name, domestic revenue for all japanese movies
select mv.movie_name,mv.movie_lang,d.first_name,mr.revenue_domestic from movies mv
inner join directors d  on mv.director_id  = d.director_id
inner join movies_revenue mr on mv.movie_id = mr.movie_id where mv.movie_lang = 'Japanese'

select movie_name, director_name for all English, Chinese, Japanese, movies where domestic revenue is greater than 100

select mv.movie_name,d.first_name,mv.movie_lang  from movies mv
inner join directors d on mv.director_id = d.director_id 
inner join  movies_revenue mr on mv.movie_id = mr.movie_id where mv.movie_lang in ('English', 'Chinese', 'Japanese') and mr.revenue_domestic > 100;



--assign rows to all imports for a country say france

select year,
imports,
row_number() over(order by imports)
from trades
where country  = 'USA';

--get the 4th import from each country order by year;
select * from (select year , country , imports , row_number() over(partition by country order by year) from trades
) as t 
where row_number = 4;



select * from ( select country, year, imports, row_number() over (partition by country order by year ) as row_number from trades) as t where row_number = 5;

select * from 
(select country, year, imports, row_number() over(partition by country order by year asc) as row_number from trades) as t where row_number = 5;

select * from 
(select country, year , imports , row_number() over(partition by country order by year asc ) as row_number from trades) as t where row_number = 7 ;



select * from employee




select * from employees;


select table_schema, table_name
from information_schema."tables"
where table_type = 'BASE TABLE' and table_name like 'emp%'
order by table_schema, table_name;


drop table departments;
drop table employees;


create table department (department_id int primary key,
department_name varchar(50));

drop table employee;

create table employee(employee_id int primary key,
employee_name varchar(50),
salary int,
department_id int,
constraint fk_department
	foreign key (department_id)
	references department(department_id)
);


select * from employee;


INSERT INTO department (department_id, department_name) VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales'),
(4, 'Finance');




INSERT INTO employee (employee_id, employee_name, salary, department_id) VALUES
(101, 'Amit',   60000, 2),
(102, 'Neha',   55000, 1),
(103, 'Ravi',   70000, 2),
(104, 'Pooja',  50000, 3),
(105, 'Kiran',  65000, 4);




select e.employee_id,
e.employee_name,
e.salary,
d.department_name ,row_number() over(partition by salary order by e.employee_id asc) as row_number from employee e
join department d on e.department_id = d.department_id;



select * from employee;

select * from department;


select distinct salary from 



--commulative total using window function
select 
	first_name,
	salary,
	sum(salary) over() as total_salary,
	sum(salary) over(order by salary desc rows between)
from employees;


select * from employee;


select 
	employee_id,
	employee_name,
	sum(salary) over() as total_salary,
	salary,
	sum(salary) over(order by salary desc rows between unbounded preceding and current row ) as commulative_salary
from employee;

--comapre the salary with next values
select employee_name, salary, salary - lead(salary,2) over(order by salary desc) as diff_next
from employee 
order by salary desc;

select * from employee;

insert into employee(employee_id,employee_name, salary, department_id) values (106,'Raj', 10000000, 3);


select employee_name, salary, salary + lead(salary,2) over(order by salary desc) as salary_diff from employee;


select employee_name, lead(salary,1) over (order by salary desc) as salary_diff from employee;





select employee_name, salary - last_value(salary) over w as more,
last_value(salary) over(order by salary desc)
from employee
window w as (order by salary desc rows between unbounded preceding and unbounded following );


select  lower(employee_name) from employee;

select upper(employee_name) from employee;


select initcap(employee_name) from employee;

select CHAR_LENGTH(employee_name) , employee_name from employee;

--removing characters
select trim(employee_name) from employee;

create table employee_trim(
	emp_id int,
	name varchar(50),
	email varchar(90),
	city varchar(50),
	code varchar(70),
	account_no varchar(80),
	username varchar(80),
	phone varchar(70)
);


insert into employee_trim(emp_id,name, email,city,code,account_no,username,phone) values (1, '  Amit  ', '   amit@gmail.com', 'Mumbai   ', '##A123##', '00012345', ' admin ', '(+91)9876543210'),
(2, 'Neha', 'neha@gmail.com   ', '  Pune', '**N456**', '00123456', 'user', '(+91)9123456780'),
(3, ' Ravi ', ' ravi@gmail.com ', 'Delhi ', '##R789##', '00098765', ' admin', '(+91)9988776655'),
(4, 'Pooja', 'pooja@gmail.com', '  Chennai  ', '**P321**', '00011122', 'manager ', '(+91)9090909090'),
(5, '  Amit', 'amit@gmail.com', 'Mumbai', '##A123##', '00012345', 'admin', '(+91)9876543210'); 


select * from employee_trim;


select trim(name) from employee_trim;

--remove the only leading the spaces from name;

select ltrim(name) from employee_trim;


select rtrim(name) from employee_trim;


select code from employee_trim;

select emp_id, trim(both '#' from code) as clean_code
from employee_trim;



select emp_id, trim(both '#' from code) as clean_code from employee_trim;


select * from employee_trim et ;


create table users_regex (
	id int,
	name text,
	email text,
	phone text,
	username text
);



--  ~ match and case sensitive
-- ~* matched and case insensitive
-- !~ not matched and case sensitive
-- !~* not matched and case insensitive


select * from users_regex;


INSERT INTO users_regex VALUES
(1, 'Amit', 'amit@gmail.com', '(+91)9876543210', ' admin '),
(2, 'neha123', 'neha@company.in', '987654321', 'user'),
(3, 'Ravi', 'ravi@yahoo.com', '+91-9988776655', ' Admin'),
(4, 'Pooja', 'pooja@gmail', '9090909090', 'manager'),
(5, 'Anil$', 'anil@abc.com', '98a7654321', ' admin');



select * from users_regex where name ~'^A';


select * from users_regex ;

--match name start with r case sensitive

select name from users_regex where name ~'^R';

select * from users_regex;


select * from users_regex where name ~* 'N';

select * from users_regex where name ~'^K';
select * from users_regex where name ~ 'a$';

select * from users_regex where name ~ '[0-9]$'

select * from users_regex where phone ~ '^[0-9]{10}$';

select * from users_regex;

select email, regexp_matches(email, '@(.+)$')
from users_regex;

select * from employee;
insert into employee(employee_id,employee_name,salary,department_id)

select salary from
(select salary, dense_rank() over(order by salary desc) as rank
from employee
) as t where rank = 3




drop table employees;
drop table customers;





create table employees (emp_id serial, name varchar, department varchar, salary int, city varchar);
insert into employees(name , department, salary, city) values 
('Amit','IT',60000,'Mumbai'),
('Neha','HR',50000,'Pune'),
('Ravi','IT',70000,'Delhi'),
('Pooja','Sales',45000,'Mumbai'),
('Kiran','HR',55000,'Pune'),
('Anil','IT',60000,'Chennai')


create table customers (cust_id serial, cust_name varchar(60), country varchar(50));

insert into customers (cust_name, country) values 
('Rahul', 'India'),
('John', 'USA'),
('Smith', 'UK'),
('Asha', 'India'),
('Devid', 'USA')


select * from employees;


select * from customers;

--Write a query to select all columns from the Employees table.
select * from employees;


--Write a query to select only name and salary from Employees.

select name, salary from employees;


--display the names of all employee
select name from employees;


--Display employee names and cities.

select * from employees;

select name, city from employees;


--find the distincts departments from the employees
select distinct department from employees;

--find the distinct cities from employee

select distinct city from employees; 


--Intermediate level
--find the employees who work in the it departments
select * from employees;

select name , department from employees where department = 'IT';

--find the employees whose salary is greater than 55000
select name , salary from employees where salary > 55000;

--Display employees ordered by salary ascending
select name , salary from employees order by salary asc;

--display employee order by name
select name from employees order by name desc;

Find employees who work in IT and earn more than 60000.
select name, salary, department from employees where department = 'IT' and salary > 60000;

--find employee wh work in hr or sales
select name , department from employees where department = 'HR' or  department = 'Sales'


select name , city from employees where city <> 'Mumbai'


select name from employees where name like 'A%'

select name from employees where name ~ '^A';


select * from employees where name = 'Amit' and city = 'Mumbai';


--find emploees name whose name count is exactly 4 characters
select name , char_length(name)  
from employees where char_length(name) = 4;



select name , char_length(name) from employees where char_length(name) = 4;


--find the employee city contains u

select name, city from employees where city like '%u%';

--find the employee who works in IT and HR using in-
select name, department from employees where department in ('HR','IT');


--find customer who belongs to india or USA
select cust_name from customers where country in ('India','USA');

--find the employees salary is between 50000 and 60000
select name,salary from employees where salary between 50000 and 60000;

--find the employees whoese emp_id is betwween 2 and 5

select * from employees;

select * from employees;

select * from employees where emp_id between 2 and 5;


select * from employees;
select * from customers;

select name from employees, "employees" as table_name union select cust_name, table_name as "customers" from customers;

select name, 'employees' as table_name from employees
union
select cust_name, 'customer' as table_name from customers;


--find employees from pune whose salary is not between 45000 and 55000
select name from employees where city = 'Pune' and salary not between 45000 and 55000

--find employees whose name start with A and city is mumbai
select name , city from employees where name like 'A%' and city = 'Mumbai';


select * from employees where name ilike 'a%' and city ilike 'Mumbai';

select * from employees;

--list employees who work in it or live in delhi order by salary
select name , department, salary,city from employees where department = 'IT' or city = 'Delhi' order by salary desc;


select distinct department from employees where salary > 55000;

select * from products;

create table product_sample (product_id int , product_name varchar(50), category varchar(50) ,price int, brand varchar(50))

INSERT INTO product_sample (product_id, product_name, category, price, brand)
VALUES
(1, 'iPhone 14', 'Mobile', 80000, 'Apple'),
(2, 'Galaxy S23', 'Mobile', 75000, 'Samsung'),
(3, 'MacBook Air', 'Laptop', 110000, 'Apple'),
(4, 'ThinkPad', 'Laptop', 90000, 'Lenovo'),
(5, 'AirPods', 'Accessories', 20000, 'Apple');



CREATE TABLE orders_sample (
    order_id INT PRIMARY KEY,
    customer VARCHAR(50),
    country VARCHAR(30),
    amount INT
);

INSERT INTO orders_sample (order_id, customer, country, amount)
VALUES
(101, 'Rahul', 'India', 50000),
(102, 'John', 'USA', 90000),
(103, 'Asha', 'India', 20000),
(104, 'Smith', 'UK', 75000),
(105, 'David', 'USA', 60000);

--(Amazon) Select all products from the Products table.
select * from product_sample;

select * from users;

create table users(
	name text,
	email text,
	phone text
);


INSERT INTO users VALUES
('Amit', 'amit@gmail.com', '9876543210'),
('neha', 'neha@yahoo.com', '9876501234'),
('Ravi', 'ravi@company.in', '9123456789'),
('John', 'john@GMAIL.com', '8888888888');



select name from users
where name ~ 'A.it';

select * from users;
select name from users where name ~ 'A.it';


--this is the query for the (.) will treated as any character and the symbol ~ refer for case sensitive
select * from users where name ~'A.it';

--start of the string  ^


select * from users where name ~ '^S';



select * from employees;

select emp_id ,
case when emp_id%2 !=0 and name not like 'M%' then salary
else 0
end
as bonus
from employees
order by emp_id;


create table BST (N int, P int);

insert into BST(N,P) values(1,2),
(3,2),
(6,8),
(9,8),
(2,5),
(8,5),
(5,null)


select * from bst;

select p,N from bst where p is not null;


select p,n from bst where p is null;


select * from employees;

select * from employees;


drop table employees;


create table employees (employee_id int, name varchar, salary int);

insert into employees(employee_id, name , salary) values 
(1,'Amit',4000),
(2,'Meena',5000),
(3,'Rahul',6000),
(4,'Mohan',4500),
(5,'Kiran',7000)


select * from employees;
select employee_id,
	if(employee_id % 2 = 1 and name not like 'M%',salary,0) as bonus from employees;


create or replace function check_number(num int)
returns text as $$
declare
	result text;
begin
	if num > 0 then
		result := 'Positive';
	elsif num < 0 then
		result := 'Negative';
	else
		result := 'Zero';
	end if;
	return result;
end;
$$ language plpgsql


select check_number(12);


CREATE TABLE film (
    film_id INT,
    title VARCHAR(100),
    rental_rate DECIMAL(3,2)
);



INSERT INTO film VALUES
(1, 'Action Hero', 0.99),
(2, 'Romantic Story', 2.99),
(3, 'Sci-Fi Blast', 4.99),
(4, 'Comedy Night', 0.99),
(5, 'Thriller Edge', 2.99),
(6, 'Horror House', 4.99),
(7, 'Drama Life', 2.99),
(8, 'Adventure Land', 0.99),
(9, 'Fantasy World', 4.99),
(10, 'Mystery Case', 0.99);



select * from film;


select sum(
	case
		when rental_rate = 0.99 then 1
		else 0
	end
) as "Mass",
sum(
	case 
		when rental_rate = 2.99 then 1
		else 0
	end
) as "Economic",
sum(
	case
		when rental_rate = 4.99 then 1
		else 0
	end
) as "Luxury"
from film;






select * from film;

select rental_rate,sum(rental_rate) from film group by rental_rate;

select rental_rate, count(rental_rate) as count_by_rental_Rate from film group by rental_rate ;

CREATE TABLE Customer (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    referee_id INT,
    FOREIGN KEY (referee_id) REFERENCES Customer(id)
);


INSERT INTO Customer (id, name, referee_id) VALUES
(1, 'Will', NULL),
(2, 'Jane', NULL),
(3, 'Alex', 2),
(4, 'Bill', NULL),
(5, 'Zack', 1),
(6, 'Mark', 2);


select * from customer where referee_id <> 2 or referee_id is null ;





CREATE TABLE sales_person (
    sales_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    commission_rate INT,
    hire_date DATE
);



INSERT INTO sales_person (sales_id, name, salary, commission_rate, hire_date) VALUES
(1, 'John', 100000, 6, '2006-04-01'),
(2, 'Amy', 12000, 5, '2010-05-01'),
(3, 'Mark', 65000, 12, '2008-12-25'),
(4, 'Pam', 25000, 25, '2005-01-01'),
(5, 'Alex', 5000, 10, '2007-02-03');


CREATE TABLE company (
    com_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);



INSERT INTO company (com_id, name, city) VALUES
(1, 'RED', 'Boston'),
(2, 'ORANGE', 'New York'),
(3, 'YELLOW', 'Boston'),
(4, 'GREEN', 'Austin');

drop table orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    com_id INT,
    sales_id INT,
    amount INT,
    FOREIGN KEY (com_id) REFERENCES company(com_id),
    FOREIGN KEY (sales_id) REFERENCES sales_person(sales_id)
);


INSERT INTO orders (order_id, order_date, com_id, sales_id, amount) VALUES
(1, '2014-01-01', 3, 4, 10000),
(2, '2014-02-01', 4, 5, 5000),
(3, '2014-03-01', 1, 1, 50000),
(4, '2014-04-01', 1, 4, 25000);



select s.name from sales_person s
left join Orders o on s.sales_id = o.sales_id 
left join Company c on o.com_id = c.com_id where c.name = 'RED';



select name from sales_person where sales_id not in
(select o.sales_id from Orders o 
left join Company c using(com_id) 
left join sales_person sp using(sales_id) where c.name = 'RED')


create table person (id int, email varchar(50));

insert into  person(id , email) values
(1,'suraj@gmail.com');

insert into person(id, email) values
(2,'suraj2@gmail.com'),
(3,'suraj3@gmail.com'),
(4,'suraj4@gmail.com'),
(5,'suraj1@gmail.com'),
(6,'suraj2@gmail.com')

drop table person;

WITH cte AS (
  SELECT id,
         ROW_NUMBER() OVER (PARTITION BY email ORDER BY id) rn
  FROM Person
)
DELETE FROM Person
WHERE id IN (SELECT id FROM cte WHERE rn > 1);

SELECT id,email,
         ROW_NUMBER() OVER (PARTITION BY email ORDER BY id) rn
  FROM Person order by rn asc;


with cte as (

	(select id , row_number() over(partition by email order by id) rn from person)
) select id from person
where id in (select id from cte where rn > 1);


select * FROM Person
WHERE id not IN (
    SELECT max(id)
    FROM Person
    GROUP BY email
);

select * from person;





select * from person;
create table person(id int , email varchar(50));
insert into person (id,email) values (4,'carol@example.com')

delete min(id) as id,email from Person group by email order by id asc;

select * from person where id in(
	select max(id),email from person where count(email) > 1 group by email
)


select * from person;


select email as Email from person having count(email) > 1 ;

select email as "Email" from person group by email having count(email) > 1;




