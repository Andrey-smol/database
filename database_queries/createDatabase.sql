CREATE DATABASE music_service;

CREATE SCHEMA if not exists "Track";
CREATE SCHEMA if not exists "Performer";
CREATE SCHEMA if not exists "Genre";

CREATE table if not exists "Genre".genre (
   id SERIAL PRIMARY key,
   name VARCHAR(25) not NULL unique
   check(name != '')
); 

-- **************************************************************************************
CREATE table if not exists "Track".album (
   id SERIAL PRIMARY key,
   name VARCHAR(25) not NULL,
   year DATE
); 

CREATE table if not exists "Track".collection (
   id SERIAL PRIMARY key,
   name VARCHAR(25) not NULL,
   year DATE default now()
); 


CREATE table if not exists "Track".track (
   id SERIAL PRIMARY key,
   name VARCHAR(25) not NULL,
   duration TIME,
   album_id INT REFERENCES "Track".album (id)
); 

CREATE table if not exists "Track".collection_track (
	collection_id INT REFERENCES "Track".collection (id),
	track_id INT REFERENCES "Track".track (id),
	PRIMARY key (collection_id, track_id)
);

-- **************************************************************************************
CREATE table if not exists "Performer".performer (
   id SERIAL PRIMARY key,
   name VARCHAR(25) not NULL
); 

CREATE table if not exists "Performer".performer_album (
	performer_id INT,
	album_id INT,
	FOREIGN key (performer_id) REFERENCES "Performer".performer (id),
	FOREIGN key (album_id) REFERENCES "Track".album (id),
	PRIMARY key (performer_id, album_id)
);

CREATE table if not exists "Performer".music (
	performer_id INT REFERENCES "Performer".performer (id),
	genre_id INT REFERENCES "Genre".genre (id),
	PRIMARY key (performer_id, genre_id)
);

alter table "Track".track
alter column duration type int using extract(epoch from duration)::int;

alter table "Track".track 
add constraint check_duration CHECK(duration > 0 and duration < 3600);

alter table "Track".track
alter column name type varchar(50);

alter table "Track".album
alter column year type int using extract('year' from year)::int;

alter table "Track".album 
add constraint check_year CHECK(year > 1900 and year < date_part('year', CURRENT_DATE));

alter table "Track".album
alter column name type VARCHAR(50);


-- **********************************************************************
insert into "Genre".genre (name) values
('Блюз'),
 ('Джаз'),
 ('Рок'),
 ('Поп-музыка'),
 ('Диско');

insert into "Performer".performer (name) values 
('Юрий Наумов'), -- блюз
('Андрей Резников'), -- джаз
('Алиса'), -- рок
('Ненси'), -- поп
('Мираж'), -- поп
('Олег Газманов'); -- диско;

insert into "Performer".performer (name) values
('параллельные');

insert into "Performer".music (performer_id, genre_id) values
(1,1),(2,2),(3,3),(4,4),(5,4),(6,5);

insert into "Performer".music (performer_id, genre_id) values
(7,3),(7,4);

insert into "Track".album (name, year) values 
('Депрессия', 1983),
('Блюз в тысячу дней', 1986),
('Не поддающийся проверке', 1987),
('Перекати-поле', 1989),
('Фиолетовый Альбом', 1996),
('Гитарные истории', 2001),
('Эскапист', 2018),

('За друзей', 2020),
('Кажется', 2021),
('Хрустальные сердца', 2021),
('Такси', 2020),
('За тобой', 2020),
('Курок', 2019),
('По пути', 2019),
('Давайте вспомним всех', 2019),
('Рэй Бены', 2024),

('Энергия', 1985),
('Для тех, кто свалился с Луны', 1993),
('Изгой', 2005),
('Саботаж', 2012),
('Цирк', 2014),

('Дым сигарет с ментолом', 1993),
('Ты далеко, или волшебный мир', 1997),
('Сантанави', 2005),
('Дым сигарет с ментолом 15 лет', 2008),
('На земле и на небе с музыкой SB', 2019),
('Ментоловая феерия', 2023),

('Звёзды нас ждут', 1987),
('Снова вместе', 1988),
('Не в первый раз', 2008),
('Тысяча звёзд', 2009),
('Отпусти меня!', 2013),

('Эскадрон', 1990),
('Морячка', 1991),
('Мои ясные дни', 2003),
('Семь футов под килем', 2008),
('Не прощайтесь с любимыми', 2015);


insert into "Track".album (name, year) values 
('Шёл дождь', 2019);

insert into "Performer".performer_album (performer_id, album_id) values 
(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),
(2,8),(2,9),(2,10),(2,11),(2,12),(2,13),(2,14),(2,15),(2,16),
(3,17),(3,18),(3,19),(3,20),(3,21),
(4,22),(4,23),(4,24),(4,25),(4,26),(4,27),
(5,28),(5,29),(5,30),(5,31),(5,32),
(6,33),(6,34),(6,35),(6,36),(6,37);

insert into "Performer".performer_album (performer_id, album_id) values 
(7,38);

insert into "Track".track (name, duration, album_id) values 
('Депрессия', 259, 1), ('Поросёнок', 286, 1), ('Время беспощадно', 256, 1),
('Отдавшим сердце рок-н-роллу', 292, 2), ('Когда не остаётся слов', 309, 2), ('Кошка на крыше', 307, 2), ('Рождён чтоб играть', 399, 2),
('Мой Гимн', 177, 3), ('Переведи на нейтраль', 279, 3), ('Блюз № 666', 313, 3), ('Где мой дом', 300, 3), ('Звёздная Ночь', 208, 3),
('Сумерки', 196, 4), ('Ты не права, мама', 277, 4), ('Блюз о недобитом времени', 295, 4), ('Кто-нибудь ждёт', 279, 4), ('Возвращение блудного сына', 366, 4),
('Песня Последнего Неба', 412, 5), ('Та, с Которой Шёл', 367, 5), ('Ночной Полёт', 212, 5), ('Поролоновый Город', 609, 5), ('Сюрреалист', 281, 5),
('Шкодный блюз', 150, 6), ('Свингующая кошка', 221, 6), ('Вода', 104, 6), ('Пинг-понг блюз', 284, 6), ('Октябрь', 267, 6), ('Ночной кабачок', 117, 6),
('Миниатюры', 343, 7), ('Никак не похоже на блюз', 372, 7), ('Пепел на ветру', 464, 7), ('Всемирный закон торможения', 423, 7),

('За друзей', 222, 8),
('Кажется', 141, 9),
('Хрустальные сердца', 169, 10),
('Такси', 192, 11),
('За тобой', 193, 12),
('Курок', 168, 13),
('По пути', 201, 14),
('Давайте вспомним всех', 192, 15),
('Рэй Бены', 180, 16),

('Мы вместе', 162, 17), ('Волна',  224, 17), ('Меломан', 239, 17), ('Доктор Буги', 227, 17), ('Плохой рок-н-ролл', 197, 17), ('Моё поколение', 236, 17),
('Театр', 228, 18), ('Для тех, кто свалился с Луны', 337, 18), ('Республика', 477, 18), ('Камикадзе', 287, 18), ('Кибитка', 346, 18),
('Солнце — Иерусалим', 572, 19), ('Слово', 262, 19), ('Бойся, проси и верь!', 200, 19), ('Звери', 199, 19), ('Rock-n-roll крест', 287, 19),
('Ангел', 300, 20), ('Черви', 297, 20), ('Чёрная полоса', 360, 20), ('Сны', 321, 20), ('Саботаж', 270, 20), ('Рок', 198, 20), ('Левша', 301, 20),
('Шанс', 448, 21), ('Шаги', 204, 21), ('Засада', 285, 21), ('Прыг-скок', 189, 21), ('Музыка', 234, 21),

('Игрушка', 200, 22), ('Не уходи', 305, 22), ('Дым сигарет с ментолом', 298, 22), ('Алёнка', 305, 22), ('Как любил я тебя', 260, 22),
('Баю-Бай', 217, 23), ('Ты Далеко', 297, 23), ('Солнышко', 257, 23), ('Я Люблю Тебя', 228, 23), ('Волшебный Вечер', 211, 23), ('Мама', 234, 23),
('Левая — левая', 309, 24), ('Поцелуй меня', 298, 24), ('История эта', 307, 24), ('Это только сон', 200, 24),
('Чистый лист', 319, 25), ('Ночной вокзал', 255, 25), ('Светлана', 197, 25), ('Отель', 289, 25), 
('Розы на краю стола', 286, 26), ('Просто выходной', 328, 26), ('Ночной вокзал', 169, 26), ('Я стану ветром', 299, 26), ('Моя любимая женщина', 250, 26), ('Танцы на крышах Москвы', 308, 26),
('Ива', 225, 27), ('Отель', 287, 27), ('Туман-туман', 311, 27),

('Солнечное лето', 270, 28), ('Звёзды нас ждут', 301, 28), ('Безумный мир', 229, 28), ('Эта ночь', 266, 28),
('«Музыка нас связала', 266, 29), ('Наступает ночь', 300, 29), ('Я не шучу', 195, 29), ('Где я', 301, 29), ('Снова вместе', 352, 29), ('Я снова вижу тебя', 230, 29),
('Ты словно тень', 273, 30), ('Дух ночи', 245, 30), ('Отпусти меня', 211, 30), ('Ты где-то здесь', 256, 30), ('Скорость', 264, 30), ('Эхо', 221, 30), 
('Тысяча звёзд', 234, 31), ('Мерцает ночь', 249, 31), ('Звёзды молчат', 238, 31), ('Вернись', 305, 31), ('Я выбираю сама', 202, 31), ('Слепой город', 209, 31), 
('Отпусти меня', 222, 32), ('Солнечный зайчик', 251, 32), ('Дух ночи', 240, 32), ('Скорость', 216, 32), ('Не в первый раз', 245, 32), ('Брось', 210, 32), ('Звезда', 371, 32), 

('Моя девчонка', 241, 33), ('Дождись', 250, 33), ('Ламбада', 211, 33), ('Свежий ветер', 301, 33), ('Трубочист', 297, 33), 
('Морячка', 232, 34), ('Под стук колёс', 302, 34), ('Я не верю', 280, 34), ('Питер', 269, 34), ('Тень буревестника', 270, 34),
('Летние дожди', 300, 35), ('Здравствуй, Питер', 269, 35), ('Я такой, как ты, не встречу никогда', 250, 35), ('Белый снег', 221, 35), ('Родники', 298, 35), 
('Семь футов под килем', 200, 36), ('Паруса', 240, 36), ('Солдаты', 253, 36), ('Два орла', 300, 36), ('Отговорила роща золотая', 256, 36), ('Марк, Матфей, Иоанн и Лука', 270, 36),
('Ненаглядная', 200, 37), ('Не прощайтесь с любимыми', 247, 37), ('Вороной', 306, 37), ('Именно она!', 289, 37), ('Глаза в глаза', 248, 37), ('Друг', 231, 37), ('За минуту до снега', 296, 37);


update  "Track".track 
set duration = 104
where id in (99, 100, 103);

insert into "Track".collection ("name", "year") values 
('мой сборник', '2025-03-12'),
('сборник Игоря', '2014-10-15'),
('сборник Бориса', '2020-05-06'),
('сборник Светланы', '1999-09-28');

insert into "Track".collection ("name", "year") values 
('сборник Васи', '2020-09-16'),
('сборник Пети', '1970-09-28');

insert into "Track".collection_track (collection_id, track_id) values 
(1, 10), (1, 5), (1, 20), (1, 26), (1, 27), (1, 30), (1, 31), (1, 32), (1, 36),
(2, 2), (2, 5), (2, 11), (2, 6), (2, 7), (2, 35), (2, 36), (2, 37),
(3, 2), (3, 6), (3, 7), (3, 12), (3, 27), (3, 30), (3, 21), (3, 22), (3, 26),
(4, 10), (4, 25), (4, 27), (4, 28), (4, 29), (4, 30), (4, 37), (4, 32), (4, 36);

insert into "Track".collection_track (collection_id, track_id) values 
(5, 10), (5, 5), (5, 99), (5, 120), (5, 27), (5, 30), (5, 31), (5, 32), (5, 110),
(6, 2), (6, 5), (6, 130), (6, 60), (6, 71), (6, 55), (6, 36), (6, 140);


/*
 Задание 2
 
Написать SELECT-запросы, которые выведут информацию согласно инструкциям ниже.

Внимание: результаты запросов не должны быть пустыми, учтите это при заполнении таблиц.

Название и продолжительность самого длительного трека.
Название треков, продолжительность которых не менее 3,5 минут.
Названия сборников, вышедших в период с 2018 по 2020 год включительно.
Исполнители, чьё имя состоит из одного слова.
Название треков, которые содержат слово «мой» или «my». 
 */

--Название и продолжительность самого длительного трека.
select t."name" as name_track, t.duration as duration_sec
from "Track".track t
where t.duration = (
	select max(duration) 
	from "Track".track); 

-- Название треков, продолжительность которых не менее 3,5 минут.
select t."name" as name_track, t.duration as duration_sec
from "Track".track t
where t.duration >= 3 * 60 + 30
order by duration_sec;

-- Названия сборников, вышедших в период с 2018 по 2020 год включительно.
select "name" 
from "Track".collection
where "year" between '2018-01-01' and '2020-12-31';

-- Исполнители, чьё имя состоит из одного слова
select "name"
from "Performer".performer
where "name" similar to '[^ ]+';

-- Название треков, которые содержат слово «мой» или «my».
select "name"
from "Track".track
where "name" like '%мой%' or "name" like '%my%';

select "name"
from "Track".track
where "name" ~ '.*мой|my.*';


/*
 * Задание 3
Написать SELECT-запросы, которые выведут информацию согласно инструкциям ниже.

Внимание: результаты запросов не должны быть пустыми, при необходимости добавьте данные в таблицы.

Количество исполнителей в каждом жанре.
Количество треков, вошедших в альбомы 2019–2020 годов.
Средняя продолжительность треков по каждому альбому.
Все исполнители, которые не выпустили альбомы в 2020 году.
Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).
 */

-- Количество исполнителей в каждом жанре
select g."name" as genre, count(*) as count_performer
from "Genre".genre g 
join "Performer".music m on g.id = m.genre_id 
group by g."name";


-- Количество треков, вошедших в альбомы 2019–2020 годов.
select count(*) as count_tracks
from "Track".track t
where t.album_id in (
	select id 
	from "Track".album
	where "year" between 2019 and 2020);


-- Средняя продолжительность треков по каждому альбому.
select a."name", avg(duration) as avg_duration_sec 
from "Track".track t 
join "Track".album a on t.album_id = a.id 
group by a."name";


-- Все исполнители, которые не выпустили альбомы в 2020 году
select p."name"
from "Performer".performer p
where p.id not in (
	select distinct a.performer_id 
	from "Performer".performer p 
	join "Performer".performer_album a on a.performer_id = p.id and a.album_id in (
		select id 
		from "Track".album 
		where "year" = '2020'));
	
select  p."name" 
from "Performer".performer p
where p.id not in (
    select distinct pa.performer_id
    from "Performer".performer_album pa
    join "Track".album al on pa.album_id = al.id
    where al."year" = '2020');

-- Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).
select distinct c."name" 
from "Track".collection c 
join "Track".collection_track t on c.id = t.collection_id 
where t.track_id in (
	select distinct t.id
	from "Track".track t
	where t.album_id in (
		select al.album_id 
		from "Performer".performer p 
		join "Performer".performer_album al on p.id=al.performer_id
		where p."name" = 'Мираж'));


/*
 * Задание 4(необязательное)
Написать SELECT-запросы, которые выведут информацию согласно инструкциям ниже.

Внимание: результаты запросов не должны быть пустыми, при необходимости добавьте данные в таблицы.

Названия альбомов, в которых присутствуют исполнители более чем одного жанра.
Наименования треков, которые не входят в сборники.
Исполнитель или исполнители, написавшие самый короткий по продолжительности трек, — теоретически таких треков может быть несколько.
Названия альбомов, содержащих наименьшее количество треков.
 */

-- Названия альбомов, в которых присутствуют исполнители более чем одного жанра
select al."name"
from "Track".album al
join "Performer".performer_album pa on al.id = pa.album_id
join "Performer".performer p on pa.performer_id = p.id
join "Performer".music m on p.id = m.performer_id 
group by p.id, al."name"
having count(p.id) > 1;

-- Наименования треков, которые не входят в сборники
select distinct t."name"
from "Track".track t
left join "Track".collection_track ct on t.id = ct.track_id
where ct.track_id is null;

-- Исполнитель или исполнители, написавшие самый короткий по продолжительности трек, — теоретически таких треков может быть несколько
select p."name", t.duration, t."name" track
from "Performer".performer p
join  "Performer".performer_album al on p.id = al.performer_id 
join "Track".track t on al.album_id = t.album_id 
where t.duration = (
	select min(duration) 
	from "Track".track);


-- Названия альбомов, содержащих наименьшее количество треков
select al."name"
from "Track".album al
join (
	select t.album_id, count(*) track_c
	from "Track".track t
	group by t.album_id) as tr_count on al.id = tr_count.album_id 
	where tr_count.track_c = (
		select MIN(count)
		from (
			select count(*) as count
			from "Track".track t
			group by t.album_id));



		
		
		
alter table "Performer".music
	add primary key (performer_id, genre_id);

alter table "Performer".performer_album
	add primary key (performer_id, album_id);

alter table "Track".collection_track
	add primary key (collection_id, track_id);

alter table "Genre".genre
add constraint unique_name unique(name);



drop database netology cascade;


SELECT advertising_id, created_at
FROM advertising
WHERE DATE(created_at) BETWEEN '2022-01-03' AND '2022-01-05';


SELECT advertising_id, amount, created_at, status
FROM advertising
WHERE DATE_PART('year', created_at) = 2022 
    AND status = 'Активно'
ORDER BY amount DESC
LIMIT 5;
