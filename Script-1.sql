 CREATE table if not EXISTS web_site (
	id SERIAL PRIMARY KEY,
	site_name varchar(60) NOT NULL
 );
 CREATE table if not EXISTS jenre (
 	id SERIAL PRIMARY key, 
 	jenre_name varchar(60) not null,
 	web_site_id integer not null references web_site(id)
 );
 CREATE table if not exists performes (
 	id SERIAL primary key,
 	performes_name varchar(60) not NULL
 );
 CREATE table if not exists jenre_performes (
 	id SERIAL primary key,
 	jenre_id integer not null references jenre(id),
 	performes_id integer not null references performes(id)
 );
 create table if not exists album (
 	id SERIAL primary key,
 	album_name varchar(60) not null,
 	year_create date
 );
 create table if not exists performes_album (
 	id SERIAL primary key,
 	jenre_id integer not null references jenre(id),
 	album_id integer not null references album(id)
 );
 create table if not exists track (
 	id SERIAL primary key,
 	track_name varchar(80) not null,
 	track_time time,
 	album_id integer not null references album(id)
 );
 create table if not exists collection (
 	id SERIAL primary key,
 	collection_name varchar(60) not null,
 	release date
 );
 create table if not exists track_collection (
 	id SERIAL primary key,
 	track_id integer not null references track(id),
 	collection_id integer not null references collection(id)
 );

    
   
 