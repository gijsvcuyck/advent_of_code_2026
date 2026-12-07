with buttons as (select button from day5),
three_presses (op_name, val, rec) as(
    select 'start' as op_name, 0 as val, 0 as rec
    
    union ALL
    select three_presses.op_name || ', ' || buttons.button.op_name, buttons.button.apply(val), three_presses.rec +1
    from three_presses
    cross join buttons
    where rec < 3
)
select any_value(op_name),val, sum(val) over () as total
from three_presses
group by val;

--select * from day5;