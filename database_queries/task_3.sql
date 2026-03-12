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
