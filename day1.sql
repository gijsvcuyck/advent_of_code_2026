with best3 as (select count(value), value 
from day1
group by VALUE
order by count(value) desc
fetch first 3 rows only
),
worst3 as (select count(value), value 
from day1
group by VALUE
order by count(value) asc
fetch first 3 rows only
)
select (select round(exp(sum(ln(value))))  from best3) as part1,  (select round(exp(sum(ln(value))))  from worst3) as part2