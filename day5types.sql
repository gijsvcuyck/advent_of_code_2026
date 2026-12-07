-- Abstract base type
CREATE OR REPLACE TYPE button FORCE AS OBJECT (
  op_name VARCHAR2(30),
  NOT INSTANTIABLE MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
) NOT INSTANTIABLE NOT FINAL;
/

-- x
CREATE OR REPLACE TYPE add_op_t UNDER button (
  x NUMBER,
  CONSTRUCTOR FUNCTION add_op_t(p_x NUMBER) RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY add_op_t AS
  CONSTRUCTOR FUNCTION add_op_t(p_x NUMBER) RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := 'add ' || TO_CHAR(p_x);
    SELF.x := p_x;
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN p_value*10 + x;
  END;
END;
/

-- *x
CREATE OR REPLACE TYPE multiply_op_t UNDER button (
  x NUMBER,
  CONSTRUCTOR FUNCTION multiply_op_t(p_x NUMBER) RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY multiply_op_t AS
  CONSTRUCTOR FUNCTION multiply_op_t(p_x NUMBER) RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := 'multiply by ' || TO_CHAR(p_x);
    SELF.x := p_x;
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN p_value * x;
  END;
END;
/

-- /x
CREATE OR REPLACE TYPE divide_op_t UNDER button (
  x NUMBER,
  CONSTRUCTOR FUNCTION divide_op_t(p_x NUMBER) RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY divide_op_t AS
  CONSTRUCTOR FUNCTION divide_op_t(p_x NUMBER) RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := 'divide by ' || TO_CHAR(p_x);
    SELF.x := p_x;
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN trunc(p_value / x);
  END;
END;
/

-- x->Y
CREATE OR REPLACE TYPE replace_op_t UNDER button (
  x NUMBER,
  y NUMBER,
  CONSTRUCTOR FUNCTION replace_op_t(p_x NUMBER, p_y NUMBER) RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY replace_op_t AS
  CONSTRUCTOR FUNCTION replace_op_t(p_x NUMBER, p_y NUMBER) RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := TO_CHAR(p_x) || '->' || TO_CHAR(p_y);
    SELF.x := p_x;
    self.y := p_y;
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN to_number(replace(TO_CHAR(p_value),to_char(x),to_char(y)));
  END;
END;
/

-- Octal notation
CREATE OR REPLACE TYPE octal_op_t UNDER button (
  CONSTRUCTOR FUNCTION octal_op_t RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY octal_op_t AS
  CONSTRUCTOR FUNCTION octal_op_t RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := 'oct';
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
    n      NUMBER := ABS(p_value);
    result VARCHAR2(200);
  BEGIN

    IF p_value != TRUNC(p_value) THEN
      RAISE_APPLICATION_ERROR(-20001, 'Octal conversion requires an integer but recieved ' || to_char(p_value));
    END IF;

    LOOP
      result := TO_CHAR(MOD(n, 8)) || result;
      n := TRUNC(n / 8);
      EXIT WHEN n = 0;
    END LOOP;

    IF p_value < 0 THEN
      result := '-' || result;
    END IF;

    RETURN to_number(result);
  END;
END;
/

-- backspace
CREATE OR REPLACE TYPE backspace_op_t UNDER button (
  CONSTRUCTOR FUNCTION backspace_op_t RETURN SELF AS RESULT,
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY backspace_op_t AS
  CONSTRUCTOR FUNCTION backspace_op_t RETURN SELF AS RESULT IS
  BEGIN
    SELF.op_name := 'bksp';
    RETURN;
  END;
  
  OVERRIDING MEMBER FUNCTION apply(p_value NUMBER) RETURN NUMBER IS
  BEGIN
    RETURN trunc(p_value/10);
  END;
END;
/