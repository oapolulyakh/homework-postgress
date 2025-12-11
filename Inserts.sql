insert into genres (name)
values 
	('k-pop'),
	('rap'),
	('pop');

insert into performers (name)
values
	('BABYMONSTER'),
	('Гарри Топор'),
	('Тони Раут'),
	('TRITIA'),
	('LISA'),
	('Jennie'),
	('X:IN'),
	('ЯМАУГЛИ');

insert into performers_genres (performer_id, genre_id)
values
	(1,1),
	(2,2),
	(2,3),
	(3,2),
	(3,3),
	(4,2),
	(5,1),
	(5,2),
	(5,3),
	(6,1),
	(6,2),
	(6,3),
	(7,1),
	(8,1);

insert into albums (release_date, name)
values
	('2025-10-10', 'WE GO UP'),
	('2024-11-01', 'DRIP'),
	('2025-05-07', 'Ghost'),
	('2025-07-01', 'HOT SAUSE'),
	('2025-11-14', 'Виноград'),
	('2025-09-05', 'Si, mi amor'),
	('2025-05-16', 'SEKIRA'),
	('2024-10-25', 'Кракен'),
	('2025-12-05', 'Это все ты'),
	('2025-02-28', 'Alter ego'),
	('2025-03-07', 'Ruby'),
	('2025-09-07', 'RRRUN'),
	('2025-12-05', 'прости меня'),
	('2019-09-13', 'Hostel'),
	('2020-07-01', 'Пока не положат в гроб');

insert into albums_performers (album_id, performer_id)
values
	(1, 1),
	(2, 1),
	(3, 1), 
	(4, 1),
	(5, 2),
	(6, 2),
	(7, 2),
	(8, 3),
	(9, 4),
	(10, 5),
	(11, 6),
	(12, 7),
	(13, 8),
	(14, 2),
	(14, 3),
	(15, 3);
	
insert into tracks (name, duration, album_id)
values
	('WE GO UP', 186, 1),
	('PSYCHO', 195, 1),
	('DRIP', 180, 2),
	('Ghost', 182, 3),
	('HOT SAUSE', 148, 4),
	('Виноград', 233, 5),
	('Si mi amor', 144, 6),
	('SEKIRA', 127, 7),
	('Кракен', 164, 8),
	('Это все ты', 182, 9),
	('Elastigirl', 178, 10),
	('Thunder', 169, 10),
	('Rockstar', 138, 10),
	('FXCK UP THE WORLD', 158, 10),
	('Mantra', 136, 11),
	('Like Jennie', 123, 11),
	('RRRUN', 198, 12),
	('прости меня', 210, 13),
	('My idol', 223, 12),
	('Check-in', 198, 14),
	('Дольче', 202, 14),
	('Пила', 177, 14),
	('Королевство кривых зеркал', 185, 14),
	('Sorry ma', 177, 14),
	('Пока не положат в гроб', 227, 15),
	('Me, myself and I', 215, 11);
	
	insert into collections (name, year_release)
	values
		('ГТТР', 2025),
		('Run', 2025),
		('k-pop', 2024),
		('russian rap', 2023),
		('favorites', 2019),
		('your 2020', 2020);
	
	insert into collections_tracks (collection_id, track_id)
	values
		(1, 6),
		(1, 7),
		(1, 8),
		(1, 9),
		(2, 1),
		(2, 2),
		(2, 3),
		(2, 4),
		(2, 5),
		(2, 11),
		(2, 12),
		(2, 13),
		(3, 1),
		(3, 2),
		(3, 3),
		(3, 10),
		(3, 11),
		(3, 12),
		(3, 13),
		(3, 14),
		(4, 6),
		(4, 7),
		(4, 8),
		(5, 1),
		(5, 2),
		(5, 3),
		(5, 10);