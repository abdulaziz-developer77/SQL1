select * from HR.REGIONS

select instr(region_name, 'nia'),
from HR.REGIONS

SELECT LPAD('123', 4, '0') FROM dual;

SELECT RPAD('123', 5, '*') FROM dual;

select trim('  hello.  ') from dual;

select replace('Abdulaziz salom', 'Abdulaziz', 'Abdurahmon') from dual 


sQl daSTurLaSh

select lower(trim('   sQl daSTurLaSh  ')) from dual 

select substr('database', 3, 4) from dual 

select LPAD('Ali')

SELECT LPAD('Ali', LENGTH('Ali') + 3, '*') || RPAD('', 2, '#') AS modified_name
FROM dual;

SELECT LPAD('Ali', LENGTH('Ali') + 3, '*') || '##' AS modified_name
FROM dual;

SELECT INITCAP(REPLACE('Hello_Oracle_World', '_', ' ')) AS result
FROM dual;

SELECT INITCAP(trim(LENGTH '  adadasdas ' )) from dual

SELECT INITCAP((TRIM('  adadasdas  '))) AS result
FROM dual;


SELECT INITCAP(TRIM('   jaVa prOgramMing   ')) from dual 

SELECT lower(REPLACE('DATABASE', 'data', '')) from dual

SELECT upper (SUBSTR('DATABASE', 5, 4)) from dual 

SELECT LPAD('sql', LENGTH('sql' +4, '*',) || RPAD('', 50, '#') as modifed from dual)
SELECT LPAD('sql', LENGTH('sql') + 4, '*') || '###' AS modified_text
FROM dual;

SELECT upper(REPLACE('Hello-World-SQL', '-', ' ')) from dual


select SUBSTR('oracle', 2, 3) from dual;

SELECT LPAD(SUBSTR('oracle', 2, 3), 6, '0') from dual 


select length(trim(' backend developer  ')) from dual 

select instr('fornted', 5, 3) from dual 

SELECT INSTR('fornted', 'n', 3, 1) AS pos FROM dual;

-- Asl matn
SELECT INSTR('FRONTEND', 'END', 3) 
FROM dual;

-------------- Lower
--- lower barcha harflarni kichik qilib beradi 

select lower('Hello World') as result from dual


-- upper

select upper('Hello World ') as result from dual 

---initCap 
SELECT INITCAP('hello world') as result from dual 

-- initcap har bir sozni bosh harifini katta qilib beradi 

--- lower+trim 

select lower(TRIM('   SQL Developer')) as result from dual 

-- trim nima qiladi trim bu matndan bosh joylarni olib tashlaydi 

-- Upper+replace 

select upper(replace('hello-oracle', '-', ' ')) as result from dual 

-- replace nima qiladi 
-- replace bu mantnda qaysidur qismini boshqa bir qismga change qilib beradi 
-- sintaksisi replace('text', 'nima ozgartirmoqchi bolsam', ' ')


-- initcap+replace bosh joyga alamstirib beradi va bosh harfini katta qilib ber 

SELECT INITCAP(REPLACE('hello_oracle_world', '_', ' ')) AS result FROM dual;

-- lowe bilan concat concat mantdagi sozlarni bir biriga qoshadi 

SELECT Lower('Frontend' || '_DEVELOPER') as result from dual

-- upper bilan substr - matnni qirqib katta qilamiz 

SELECT Upper(substr('backend developer', 1, 10)) as result from dual;
-- substr matndan kerak li joyini olib beradi masalan Abdulaziz bolsa abdulaziz ismi 9 ta harfdan iborat shu 9 tadan faqat manga 4 tasi kerak boshidagisi bolsa mana bunday yoziladi 
SELECT substr('Abdulaziz', 1, 4) as result from dual  
-- mana shu harf olib berdi boshidan  agar faqat z harfi kerak bolsa mana bunday olaman 
select substr('Abdulaziz', 5, 1) as result from dual 

SELECT replace('Abdulaziz axvollarin qale ', 'axvollarin qale', 'Boyqoziyev') as result from dual 

--- initcap + replace 

select INITCAP(replace('abdulaziz ios developer', 'ios', 'backend data analyser')) as result from dual 

--- lower+concat 

select lower('Abu' || 'Developer')as result from dual;

--- upper bilan substr 

select lower(substr('BACkend developer', 1, 7)) as result from dual 
-- lower matnni kichraytirayabdi 
-- substr 1 brinchi harfdan boshlab 7 ta harf qolib ber dayabdi 


-- initcap + trim bosh joyashni olib bosh harfni katta qilib beradi 

select initCap(TRIM('  abdulaziz boyqozuyev erkinjon ogli'                )) as result from dual;


-- lower, upper, initcap 
-- lower kichik qilib beradi upper katta qilib beradi initcap har bir sozni boshini katta qilib beradi 

select Lower('LOWER'), Upper('upper'), initCap('initcap example') as result from dual 

SELECT
    LOWER('HELLO WORLD') AS lower_example,
    UPPER('hello world') AS upper_example,
    INITCAP('hello world') AS initcap_example,
    LOWER(TRIM('   SQL Developer   ')) AS lower_trim,
    UPPER(REPLACE('hello-oracle', '-', ' ')) AS upper_replace,
    INITCAP(REPLACE('hello_oracle_world', '_', ' ')) AS initcap_replace,
    LOWER('Frontend' || '_DEVELOPER') AS lower_concat,
    UPPER(SUBSTR('backend developer', 1, 7)) AS upper_substr,
    INITCAP(TRIM('   java programming   ')) AS initcap_trim,
    LENGTH(TRIM(' backend developer  ')) AS length_trim
FROM dual;

-- lower -> barcha harflarni kichik qilib ber 
-- upper ->  upper barcha harflarni katta qilib beradi 
-- initcap ->  soz boshidagi harfni katta qilib beradi 
-- trim ->  matnda ong yooki chap tarafidagi space larni ochiradi 
-- replace -> malumotlarni almahtiradi yani bitta sozni orniga boshqa soz qoyadi 
-- || -> concat hisoblanadi oracle da || mana shundan ishlatiladi 
-- substr ->  substr vazifasi uzun sozdan kerakli joylarini olib beradi 
-- length ->  bu soz yoki matnni uznligini yopib olchab beradi 


-- String functions: Lpad Rpad, concat, replace, trim, substr, initcap, upper, lower


-- oddiy 

SELECT Lpad('SQL', 5, '*') as padded_left, 
Rpad ('SQL', 6, '#') as padded_right
from dual;

-- orta 

SELECT INITCAP(REPLACE('hello_oracle_world', '_', ' ')) AS formatted_name,
       TRIM('   backend developer   ') AS trimmed_text,
       LOWER('Frontend_DEVELOPER') AS lower_text
FROM dual;

-- bu yerda nima boldi bu yerda selectdan keyin initcap ishlatilindi init cap vazifasi nima initcap zolarni boshini katta harfda qilib beradi 
-- uni ichida replace bor replace bu sozlarni ozgartirib beradi birinchi sozlarni yozamiz keyin nimani olib tashamoqchimiz 'ichiga yoziladi' keyin esa keyingi 'shuni ichiga yangi belgi yoki soz qoyamiz'
--keyim tim nima qilyabdi trim sozni olidagi space bosh jopylarni delete qilib beryabdi 
-- lower katta harfdagi sozlarni kichkina qilib beryabdi 

-- Biroz murakkab 

select LPAD(SUBSTR('oracle', 2, 5), 6, '*') || RPAD('sql', 4, '#') as result from dual;


-- bu yerda oracle -> matn 
-- 2 -> 2-harfdan boslash 
-- 5 -> 5 ta harf olish 

-- lpad - chapdan belgi qoshish 

-- LPAD(matn, umumiy_uzunlik, qoshimcha_belgi)
-- RPAD(matn, umumiz, uzunlik, qoshimcha_belgi)
-- || mana bu operator matnni birlashtiradi 

-- 2 Conversion Functions: to_date, to_char

-- oddiy 
select to_date('2026-03-04', 'YYYY-MM-DD') as my_Date, 
to_char(sysdate, 'DD-MON-YYYY') as today_char
from dual;

-- to_date matndan sanaga 
-- to_char sanadan matnga ozgartiradi 

select * from dual 
where order_date = to_date('04-03-2026','DD-MM-YYYY')

-- ortacha 
select to char(to_date('15-02-2026', 'DD-MM-YYYY'), 'DD MONTH YYYY') AS formatted_date from dual;
-- Murakkab 
select to_char(sysdate, 'HH24:MI:SS') || ' on ' || to_char(sysdate, 'DAY, DD-MON-YYYY') AS current_datetime from dual


--3) number functions: round, trunc, mod

-- oddiy 
select round(123.456, 1) as round_1, 
trunc(123.456, 2) as trunc_2, 
mod(10,3) as mod_example from dual;


-- Oddiy
SELECT ADD_MONTHS(SYSDATE,3) AS three_months_later,
       MONTHS_BETWEEN(TO_DATE('2026-12-31','YYYY-MM-DD'), SYSDATE) AS months_diff
FROM dual;

-- O'rtacha
SELECT NEXT_DAY(SYSDATE,'FRIDAY') AS next_friday,
       LAST_DAY(SYSDATE) AS end_of_month,
       TRUNC(SYSDATE,'MM') AS start_of_month,
       ROUND(SYSDATE,'YY') AS start_of_year
FROM dual;

-- Murakkab
SELECT EMPLOYEE_ID,
       HIRE_DATE,
       ADD_MONTHS(HIRE_DATE,6) AS review_date,
       MONTHS_BETWEEN(SYSDATE,HIRE_DATE) AS months_worked,
       NEXT_DAY(HIRE_DATE,'MONDAY') AS next_monday
FROM HR.EMPLOYEES
WHERE ROWNUM <= 5;