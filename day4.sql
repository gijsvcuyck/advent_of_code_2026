set serveroutput on

CREATE OR REPLACE TYPE barcodet IS
    TABLE OF CHARACTER;
/

CREATE OR REPLACE FUNCTION checkbarcode (
    old_code    VARCHAR2,
    code_length IN NUMBER,
    barcode     OUT barcodet
) RETURN BOOLEAN IS
    i NUMBER := 1;
BEGIN
    barcode := barcodet(FOR i IN 1..code_length SEQUENCE => '?');
--    barcode:= {'?','?','?','?','?','?'};
    WHILE i <= length(old_code) LOOP
        IF barcode(MOD(i - 1, code_length) + 1) = '?' THEN
            barcode(MOD(i - 1, code_length) + 1) := substr(old_code, i, 1);
        END IF;

        IF substr(old_code, i, 1) = '?'
        OR substr(old_code, i, 1) = barcode(MOD(i - 1, code_length) + 1) THEN
            i := i + 1;
        ELSE
            RETURN FALSE;
        END IF;

    END LOOP;

    RETURN TRUE;
END checkbarcode;
/

CREATE OR REPLACE FUNCTION shortestcode (
    old_code VARCHAR2
) RETURN VARCHAR2 IS

    min_length NUMBER := 1;
    max_length NUMBER := length(old_code);
    code       barcodet;
    result     VARCHAR2 := '';
BEGIN
    WHILE
        min_length <= max_length
        AND NOT checkbarcode(old_code, min_length, code)
    LOOP
        min_length := min_length + 1;
    END LOOP;

    FOR i IN 1..min_length LOOP
        result := result || code(i);
    END LOOP;

    RETURN result;
END;
/

CREATE or replace TYPE num_array AS
    VARRAY(4) OF INT;
/

--Does not actually work
CREATE OR REPLACE FUNCTION reducecode (
    old_code in VARCHAR2
) RETURN VARCHAR2 IS
    result varchar2:=old_code;
    factors num_array := num_array(2,3,5,7);
    factor_index NUMBER := 1;
    factor number;
    skip_length number;
    do_reduce boolean := True;
BEGIN
    WHILE
        factor_index <= 4
    loop
        if mod(length(result), factors(factor_index)) = 0 then
            factor := factors(factor_index);
            skip_length := length(result)/factor;
            for i in 1..skip_length+1 loop
                if substr(result,i,1) = '?' or substr(result,i+skip_length,1) = '?' or substr(result,i,1) = substr(result,i+skip_length,1) 
                then
                    do_reduce := True;
                else
                    do_reduce := False;
                    exit;
                end if;
            END LOOP;
        else
            do_reduce := False;
        end if;
        if do_reduce then
            result := substr(result,1,skip_length);
            factor_index := 1;
        else
            factor_index := factor_index+1;
        end if;
        do_reduce := True;
    end loop;

    RETURN result;
END;
/

CREATE OR REPLACE FUNCTION shortestcode_v2 (
    old_code VARCHAR2
) RETURN PLS_INTEGER IS
    TYPE num_array IS TABLE OF PLS_INTEGER INDEX BY PLS_INTEGER;
    TYPE char_array IS TABLE OF char INDEX BY PLS_INTEGER;

    known_pos   num_array;
    known_chr   char_array;
    code        char_array;
    max_length  PLS_INTEGER := length(old_code);
    known_char_count PLS_INTEGER := 0;
    code_pos  PLS_INTEGER;
    c         char;
    fits      BOOLEAN;
    result    VARCHAR2(32767);
BEGIN
    FOR i IN 1..max_length LOOP
        c := substr(old_code, i, 1);
        IF c <> '?' THEN
            known_char_count := known_char_count + 1;
            known_pos(known_char_count) := i - 1;
            known_chr(known_char_count) := c;
        END IF;
    END LOOP;

    FOR len IN 1..max_length LOOP
        code := char_array();
        fits  := TRUE;

        FOR i IN 1..known_char_count LOOP
            code_pos := MOD(known_pos(i), len);
            IF NOT code.EXISTS(code_pos) THEN
                code(code_pos) := known_chr(i);
            ELSIF code(code_pos) <> known_chr(i) THEN
                fits := FALSE;
                EXIT;
            END IF;
        END LOOP;

        IF fits THEN
--            FOR j IN 0..len - 1 LOOP
--                result := result || CASE WHEN code.EXISTS(j) THEN code(j) ELSE '?' END;
--            END LOOP;
            RETURN len;
        END IF;
    END LOOP;
END shortestcode_v2;
/

--break on report
--compute sum label 'total' of codelengths on report

--WITH codes_t AS (
--    SELECT
--        CAST(barcode AS VARCHAR2(20)) AS old_codes,
--        CAST(shortestcode_v2(barcode) AS VARCHAR2(20)) AS codes
--    FROM
--        day4
--)
--SELECT
----    old_codes,
--    codes,
--    length(codes)      AS codelengths
--FROM
--    codes_t


WITH megacode AS (
    SELECT
        LISTAGG(barcode) WITHIN GROUP(
        ORDER BY
            line_no
        ) AS all_codes
    FROM
        day4_ordered
), megasolution AS (
    SELECT
        shortestcode_v2(all_codes) AS codes 
    FROM
        megacode
)
SELECT
    codes as solution
FROM
    megasolution;