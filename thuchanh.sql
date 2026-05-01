
create database cinema_management;
use cinema_management;

create table movies (
    id int primary key auto_increment,
    title varchar(100) not null,
    duration_minutes int,
    age_restriction int check (age_restriction in (0,13,16,18))
);

create table rooms (
    id int primary key auto_increment,
    name varchar(50),
    max_seats int,
    status varchar(20) check (status in ('active','maintenance'))
);

create table showtimes (
    id int primary key auto_increment,
    movie_id int,
    room_id int,
    start_time datetime,
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table tickets (
    id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(100),
    foreign key (showtime_id) references showtimes(id)
);

insert into movies (title, duration_minutes, age_restriction) values
('Avengers: Secret Wars', 150, 13),
('Fast & Furious 11', 140, 16),
('Doraemon Movie 2026', 100, 0),
('The Nun 2', 120, 18);

insert into rooms (name, max_seats, status) values
('Phòng 1', 100, 'active'),
('Phòng 2', 80, 'active'),
('Phòng 3', 120, 'maintenance');

insert into showtimes (movie_id, room_id, start_time) values
(1, 1, '2026-05-01 09:00:00'),
(2, 1, '2026-05-01 12:00:00'),
(3, 2, '2026-05-01 10:00:00'),
(4, 2, '2026-05-01 14:00:00'),
(1, 1, '2026-05-01 18:00:00');

insert into tickets (showtime_id, customer_name) values
(1, 'An'),
(1, 'Bình'),
(2, 'Chi'),
(2, 'Dũng'),
(3, 'Hà'),
(3, 'Lan'),
(4, 'Minh'),
(4, 'Nam'),
(5, 'Phúc'),
(5, 'Trang');

