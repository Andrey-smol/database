-- Название треков, которые содержат слово «мой» или «my».
insert into "Track".track (name, duration) values 
('by myself by', 259), ('myself by', 286), ('beemy', 256),
('myself', 259), ('by myself', 286), ('beemy self', 256),
('premyne', 259), ('my own', 286), ('own my', 256),
('my', 259), ('oh my god', 286);


select "name"
from "Track".track
where "name" ilike 'мой %' or
		"name" ilike 'my %' or
		"name" ilike '% мой %' or
		"name" ilike '% my %' or
		"name" ilike '% мой' or
		"name" ilike '% my' or
		"name" ilike 'мой' or
		"name" ilike 'my';
		
select "name"
from "Track".track
where string_to_array(LOWER("name"), ' ') && ARRAY['my', 'мой'];


select t."name"
from "Track".track t
where t."name" ~* '\m(мой|my)\M';
