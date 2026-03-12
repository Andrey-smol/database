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
