select * from breweries;

--1. Within the space of the last three years, what was the profit worth of the breweries,
--inclusive of the anglophone and the francophone territories?
select years , sum(profit) as total_profit from breweries
where years in (2019,2018,2017)
group by years;

-- 2. Compare the total profit between these two territories in order 
--for the territory manager, Mr. Stone made a strategic decision 
-- that will aid profit maximization in 2020.
select countries as territories, sum(profit) from breweries
where years = 2019 group by territories;

-- 3. Country that generated the highest profit in 2019 
select countries, sum(profit) as highest_profit from breweries 
where years = 2019 group by countries order by highest_profit desc 
limit 1;

--  Help him find the year with the highest profit. 
select years, sum(profit) as highest_profit from breweries
group by years order by highest_profit desc limit 1;

-- Which month in the three years was the least profit generated? 
select months, sum(profit) as least_profit
from breweries where years in (2019,2018,2017)
group by months order by least_profit 
limit 1;

--  What was the minimum profit in the month of December 2018?
select min(profit) as Min_profit from breweries
where years = 2018 and months = 'December';

-- Compare the profit in percentage for each of the month in 2019 
select months, round((sum(profit)/sum(costs)) * 100,2) as profit_percent 
from breweries
where years = 2019 
group by months;

-- Which particular brand generated the highest profit in Senegal?
select brands, sum(profit) as highest_profit
from breweries
where countries = 'Senegal'
group by brands
order by highest_profit desc
limit 1;

-- Within the last two years, the brand manager wants to know the top three brands 
--consumed in the francophone countries 

select brands, sum(quantity) as total_consumption
from breweries
where countries in ('Togo','Senegal','Benin')
and years in (2019,2018)
group by brands
order by total_consumption desc
limit 3;

--  Find out the top two choice of consumer brands in Ghana
select brands, sum(quantity) as total_consumption
from breweries
where countries = 'Ghana'
group by brands
order by total_consumption desc
limit 2;

-- Find out the details of beers consumed in the past three years in the most oil reached 
--country in West Africa. 
select * from breweries
 where countries = 'Nigeria'
 and brands in ('trophy','budweiser','castle lite','eagle lager','hero')
 and years in (2019,2018,2027)

 -- Favorites malt brand in Anglophone region between 2018 and 2019 
 select brands, sum(quantity) as total_consumption from breweries
 where countries in ('Nigeria','Ghana')
 and brands like '%malt%'
 and years between 2018 and 2019
 group by brands
 order by total_consumption desc
 limit 1;

 -- Which brands sold the highest in 2019 in Nigeria?
 select brands, sum(quantity) as total_sold
 from breweries
 where countries = 'Nigeria'
 and years = 2019
 group by brands
 order by total_sold desc
 limit 1;

 -- Favorites brand in South_South region in Nigeria 
 select brands as favourite_brand, sum(quantity) as total_consumption
 from breweries
 where countries = 'Nigeria'
 and region = 'southsouth'
 group by brands
 order by total_consumption desc
 limit 1;

 --  Bear consumption in Nigeria 
 select brands, sum(quantity) as total_consumption
 from breweries
 where countries = 'Nigeria'
 and brands in ('trophy','budweiser','castle lite','eagle lager','hero')
 group by brands
 order by total_consumption desc;

 -- . Level of consumption of Budweiser in the regions in Nigeria
 select region, sum(quantity) as budweiser_consumption
 from breweries
 where countries = 'Nigeria'
 and brands = 'budweiser'
 group by region

--  Level of consumption of Budweiser in the regions in Nigeria in 2019 (Decision on Promo)
select region, sum(quantity) as budweiser_consumption
 from breweries
 where countries = 'Nigeria'
 and brands = 'budweiser'
 and years = 2019
 group by region
 
 -- Country with the highest consumption of beer.
 select countries, sum(quantity) as highest_consumption
 from breweries
 where brands in ('trophy','budweiser','castle lite','eagle lager','hero')
 group by countries 
 order by highest_consumption
 desc limit 1;
 
 -- Highest sales personnel of Budweiser in Senegal
 select sales_rep, sum(quantity) as highest_sold
 from breweries
 where countries = 'Senegal'
 and brands = 'budweiser'
 group by sales_rep
 order by highest_sold desc
 limit 1;

 -- Country with the highest profit of the fourth quarter in 2019
 select countries , sum(profit) as highest_profit
 from breweries
 where years = 2019
 and months in ('October','November','December')
 group by countries
 order by highest_profit desc
 limit 1 ;
 
 


