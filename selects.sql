-- task 2.1
select name, duration 
from tracks t 
order by duration desc
limit 1

-- task 2.2
select name
from tracks t 
where duration >= 210

-- task 2.3
select name
from collections c 
where year_release between 2018 and 2020

-- task 2.4
select *
from performers p 
where length(name) - length(replace(name, ' ',''))+1 = 1tas

-- task 2.5
select name
from tracks
where lower(name) like '%my%' or lower(name) like '%мой%'

-- task 3.1
select g."name", count(*)
from performers_genres pg
left join genres g on pg.genre_id = g.genre_id 
group by g.genre_id


-- task 3.2
select count(*)
from tracks t 
left join albums a on t.album_id = a.album_id 
where date_part('year', release_date) between 2019 and 2020

-- task 3.3
select a.name, round(avg(duration),2)
from tracks t 
left join albums a on t.album_id = a.album_id
group by a.album_id 

-- task 3.4
select *
from performers p 
where "name" not in 
		(select p.name
		from albums_performers ap 
		left join albums a on ap.album_id = a.album_id 
		left join performers p on ap.performer_id = p.performer_id 
		where date_part('year', release_date) = 2020)
		
-- task 3.5
select distinct c."name" 
from collections_tracks ct 
left join tracks t on ct.track_id = t.track_id 
left join collections c on ct.collection_id = c.collection_id 
where t.album_id in (
					select album_id
					from albums_performers ap
					left join performers p on ap.performer_id = p.performer_id
					where p."name" = 'LISA')

-- task 4.1

with 
perf_cnt_genres as
	(
	select performer_id, count(*)
	from performers_genres pg 
	group by performer_id 
	having  count(*) >= 2
	),
perf_flag as (
	select performer_id
	from perf_cnt_genres
	),
album_flag as (
	select album_id
	from albums_performers ap 
	where performer_id in (select * from perf_flag)
)
select name
from albums a 
where album_id in (select * from album_flag)

-- task 4.2
select name
from tracks t 
where track_id not in (select track_id from collections_tracks ct)

-- task 4.3
with min_album_tr as
(
	select album_id
	from tracks t 
	where duration = (select min(duration) from tracks t)
),
perfom_id as 
(
	select performer_id 
	from albums_performers ap 
	where album_id in (select * from min_album_tr)
)
select name
from performers p 
where performer_id in (select * from perfom_id)

-- task 4.4
with tracks_count_alb as
(
	select album_id, count(*)
	from tracks t 
	group by album_id
)
select name
from albums a 
where album_id in 
(
	select album_id
	from tracks_count_alb
	where count = (select min(count) from tracks_count_alb)
)