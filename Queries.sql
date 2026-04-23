1. Which industry had the highest CO2 emissions in the most recent year?
   SELECT MSN, MAX(VALUE) AS MAX_VALUE FROM CARBON WHERE YYYYMM=(SELECT MAX(YYYYMM) FROM CARBON) 
   GROUP BY MSN ORDER BY MAX_VALUE+0 DESC LIMIT 1;


2. What has been the trend of total emissions across sectors over the last decade?
   SELECT FLOOR(yyyymm / 100) AS year, SUM(value) AS total_emission 
   FROM carbon WHERE yyyymm % 100 <= 12 AND FLOOR(yyyymm / 100) < ( SELECT MAX(FLOOR(yyyymm / 100)) FROM carbon) 
   GROUP BY year ORDER BY year DESC LIMIT 10;


3. Which industries showed a decline in emissions over the years?
   select msn,
   sum(case
   when floor(yyyymm / 100 ) = (select min(floor(yyyymm / 100)) from carbon)
   then value else 0 end) as min_year_emission,
   sum(case 
   when floor(yyyymm / 100) = (select max(floor(yyyymm / 100)) from carbon)
   then value else 0 end) as max_year_emission,
   sum(case 
   when floor(yyyymm / 100) = (select max(floor(yyyymm / 100)) from carbon)
   then value else 0 end)-sum(case
   when floor(yyyymm / 100 ) = (select min(floor(yyyymm / 100)) from carbon)
   then value else 0 end) as difference
   from carbon where yyyymm % 100 <= 12 group by msn order by difference asc;


4. How does the emission share differ across continents or economic zones?
   select msn, 
   sum(value) as total_emission,
   (sum(value)*100.0 / (select sum(value) from carbon where yyyymm % 100 <= 12))
   as emission_share_percentage
   from carbon where yyyymm % 100 <= 12
   group by msn
   order by emission_share_percentage desc;


5. Identify the top three emitting industries and their year-wise emission pattern.
   select c.msn, floor(c.yyyymm / 100) as years, sum(c.value) as total_emission
   from carbon c join (select msn from carbon where yyyymm % 100 <= 12 group by msn
   order by sum(value) desc limit 3) top3 on c.msn = top3.msn where c.yyyymm % 100 <= 12
   group by c.msn, years order by c.msn, years;