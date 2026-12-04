set serveroutput on
@input/day3input.sql

select count(*)as nr_of_squares
from trees tl
JOIN trees tr
  ON tr.y = tl.y
 AND tr.x > tl.x         
JOIN trees bl
  ON bl.x = tl.x
 AND bl.y > tl.y          
JOIN trees br
  ON br.x = tr.x
 AND br.y = bl.y
 and br.x - bl.x = br.y - tr.y;
 
select count(*)as nr_of_rotated_squares
from trees tl
JOIN trees tr
  ON tr.y <= tl.y
 AND tr.x > tl.x         
JOIN trees bl
  ON bl.x = tl.x -(tr.y - tl.y)
 AND bl.y = tl.y + (tr.x-tl.x)          
JOIN trees br
  ON br.x = tr.x - (tr.y-tl.y) 
 AND br.y = bl.y + (tr.y-tl.y);
