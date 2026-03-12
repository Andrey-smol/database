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

