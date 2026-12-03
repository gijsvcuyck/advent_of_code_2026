--CREATE TABLE if not exists trees (
--    x NUMBER NOT NULL,
--    y NUMBER NOT NULL,
--    CONSTRAINT coords_pk PRIMARY KEY (x, y)
--);
--truncate table trees;
--
--INSERT INTO trees (x, y)
--WITH input AS (
--    SELECT '#..#
--.##.
--.##.
--#..#' AS map
--),
--lines AS (
--    SELECT LEVEL AS y,
--           REGEXP_SUBSTR(map, '[^\n]+', 1, LEVEL) AS line
--    FROM input
--    CONNECT BY LEVEL <= REGEXP_COUNT(map, '[^\n]+')
--),
--cols AS (
--    SELECT LEVEL AS x
--    FROM (SELECT LENGTH(line) AS width FROM lines fetch first 1 rows only)
--    CONNECT BY LEVEL <= width
--)
--SELECT c.x, l.y
--FROM lines l
--cross JOIN cols c
--WHERE SUBSTR(l.line, c.x, 1) = '#';
--COMMIT;

BEGIN
    utils.parse_map('#..#
    .##.
    .##.
    #..#', 'trees', '#');
END;
/

SELECT
    x,
    y
FROM
    trees
ORDER BY
    y,
    x;