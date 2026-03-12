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


