--CREATE TABLE day4_ordered (
--    line_no NUMBER GENERATED ALWAYS AS IDENTITY,
--    barcode VARCHAR2(4000)
--);

--CREATE TABLE if not exists day5_test (
--    line_no NUMBER GENERATED ALWAYS AS IDENTITY,
--    button BUTTON
--);
--
--insert into day5_test(button) values (add_op_t(9));
--insert into day5_test(button) values (multiply_op_t(9));
--insert into day5_test(button) values (divide_op_t(2));
--insert into day5_test(button) values (replace_op_t(1,9));
--insert into day5_test(button) values (octal_op_t());
--insert into day5_test(button) values (backspace_op_t());


drop table day5 if exists;
CREATE TABLE if not exists day5 (
    line_no NUMBER GENERATED ALWAYS AS IDENTITY,
    button BUTTON
);

insert into day5(button) values (multiply_op_t(5));
insert into day5(button) values (multiply_op_t(6));
insert into day5(button) values (add_op_t(1));
insert into day5(button) values (octal_op_t());
insert into day5(button) values (replace_op_t(0,8));
insert into day5(button) values (backspace_op_t());
insert into day5(button) values (add_op_t(7));
insert into day5(button) values (divide_op_t(3));
insert into day5(button) values (replace_op_t(1,9));
commit;



