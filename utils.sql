CREATE OR REPLACE PACKAGE utils IS
    PROCEDURE print(text VARCHAR2);
    PROCEDURE parse_map(map_data VARCHAR2, table_name VARCHAR2, active_char CHARACTER);
END utils;
/

CREATE OR REPLACE PACKAGE BODY utils IS
    PROCEDURE print(text VARCHAR2) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(text);
    END print;
    
    PROCEDURE parse_map(map_data VARCHAR2, table_name VARCHAR2, active_char CHARACTER) IS
        l_table  VARCHAR2(130);
        l_insert VARCHAR2(500);
        l_char   VARCHAR2(1 CHAR);
        l_x      PLS_INTEGER := 0;
        l_y      PLS_INTEGER := 1;
        
    BEGIN
        l_table := DBMS_ASSERT.SIMPLE_SQL_NAME(table_name);
        EXECUTE IMMEDIATE
        'CREATE TABLE if not exists ' || l_table || '(
            x NUMBER NOT NULL,
            y NUMBER NOT NULL,
            CONSTRAINT ' || l_table || '_coords_pk PRIMARY KEY (x, y)
        );';
        
        execute immediate 'truncate table' || l_table;
        
        l_insert := 'INSERT INTO ' || l_table || ' (x, y) VALUES (:1, :2)';

        FOR i IN 1 .. LENGTH(map_data) LOOP
            l_char := SUBSTR(map_data, i, 1);
    
            IF l_char = '\n' THEN
                l_y := l_y + 1;
                l_x := 0;
            ELSE
                l_x := l_x + 1;
                IF l_char = active_char THEN
                    EXECUTE IMMEDIATE l_insert USING l_x, l_y;
                END IF;
            END IF;
        END LOOP;
        
        COMMIT;
    END parse_map;
END utils;

/