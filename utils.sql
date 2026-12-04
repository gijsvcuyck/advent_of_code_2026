CREATE OR REPLACE PACKAGE utils AUTHID CURRENT_USER IS
    PROCEDURE print (
        text VARCHAR2
    );

    PROCEDURE parse_map (
        map_data    VARCHAR2,
        table_name  VARCHAR2,
        active_char CHARACTER
    );
    
    newline constant character := chr(10);
    quote constant character := chr(39);

END utils;
/

CREATE OR REPLACE PACKAGE BODY utils IS

    PROCEDURE print (
        text VARCHAR2
    ) IS
    BEGIN
        dbms_output.put_line(text);
    END print;

    PROCEDURE parse_map (
        map_data    VARCHAR2,
        table_name  VARCHAR2,
        active_char CHARACTER
    ) IS

        l_table  VARCHAR2(130);
        l_insert VARCHAR2(500);
        l_char   VARCHAR2(1 CHAR);
        l_x      PLS_INTEGER := 0;
        l_y      PLS_INTEGER := 1;
    BEGIN
        l_table := dbms_assert.simple_sql_name(table_name);
        EXECUTE IMMEDIATE 'CREATE TABLE if not exists '
                          || l_table
                          || '(
            x NUMBER NOT NULL,
            y NUMBER NOT NULL,
            CONSTRAINT '
                          || l_table
                          || '_coords_pk PRIMARY KEY (x, y)
        );';
        EXECUTE IMMEDIATE 'truncate table ' || l_table;
        l_insert := 'INSERT INTO '
                    || l_table
                    || ' (x, y) VALUES (:1, :2)';
        FOR i IN 1..length(map_data) LOOP
            l_char := substr(map_data, i, 1);
--            utils.print(quote || l_char || quote || '(' || ascii(l_char) ||')');
            IF l_char = newline THEN
                l_y := l_y + 1;
                l_x := 0;
            ELSE
                l_x := l_x + 1;
                IF l_char = active_char THEN
                    EXECUTE IMMEDIATE l_insert
                        USING l_x, l_y;
                END IF;
            END IF;
        END LOOP;

        COMMIT;
    END parse_map;

END utils;
/