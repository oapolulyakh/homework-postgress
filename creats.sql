
create table if not exists genres (
	genre_id SERIAL primary key,
	name VARCHAR(100)
	);

create table if not exists performers ( 
performer_id SERIAL primary key,
name VARCHAR(100) not NULL
);

create table if not exists performers_genres ( 
	genre_performer_id SERIAL primary key,
	performer_id INT not null,
	genre_id INT not null,
	constraint fk_performer foreign key(performer_id) references performers(performer_id) on delete cascade,
	constraint fk_genre foreign key(genre_id) references genres(genre_id) on delete cascade	
);

create table if not exists albums ( 
	album_id SERIAL primary key,
	release_date date not null,
	name varchar(100) not null,
	constraint check_date check (release_date > '1400-01-01')
);
	
create table if not exists albums_performers (
	album_performer_id serial primary key,
	album_id int not null,
	performer_id int not null,
	constraint fk_performer foreign key(performer_id) references performers(performer_id) on delete cascade,
	constraint fk_album foreign key(album_id) references albums(album_id) on delete cascade
);

create table if not exists tracks (
	track_id serial primary key,
	name varchar(255) not null,
	duration integer not null,
	album_id int not null,
	constraint fk_album foreign key(album_id) references albums(album_id) on delete cascade
);

create table if not exists collections (
	collection_id serial primary key,
	name varchar(100) not null,
	year_release integer not null,
	constraint year_relese_check check(year_release > 1400)
	);

create table if not exists collections_tracks (
	collection_track_id serial primary key,
	collection_id int not null,
	track_id int not null,
	constraint fk_collection foreign key(collection_id) references collections(collection_id) on delete cascade,
	constraint fk_track foreign key(track_id) references tracks(track_id) on delete cascade
);
