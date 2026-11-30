CREATE TABLE orders (
  order_id     NUMBER(12,0),
  order_date   DATE,
  order_mode   VARCHAR2(8 BYTE),
  customer_id  NUMBER(6,0),
  order_status NUMBER(2,0),
  order_total  NUMBER(8,2) DEFAULT 0,
  sales_rep_id NUMBER(6,0),
  promotion_id NUMBER(6,0),
  CONSTRAINT pk_order PRIMARY KEY (order_id)
);

CREATE TABLE order_items (
  order_id     NUMBER(12,0),
  line_item_id NUMBER(3,0),
  product_id   NUMBER(3,0),
  unit_price   NUMBER(8,2) DEFAULT 0,
  quantity     NUMBER(8,0) DEFAULT 0,
  CONSTRAINT pk_order_items PRIMARY KEY (order_id, line_item_id)
);

CREATE TABLE promotions (
  promo_id   NUMBER(6,0),
  promo_name VARCHAR2(20),
  CONSTRAINT pk_promotions PRIMARY KEY (promo_id)
);


CREATE TABLE ex3_6 (
  employee_id NUMBER(6),
  emp_name    VARCHAR2(80),
  salary      NUMBER(8,2),
  manager_id  NUMBER(6)
);

INSERT INTO ex3_6
SELECT employee_id, emp_name, salary, manager_id
  FROM employees
 WHERE manager_id = 124
   AND salary BETWEEN 2000 AND 3000;

COMMIT;




CREATE TABLE ex3_3 (
  employee_id NUMBER,
  bonus_amt   NUMBER DEFAULT 0
);

DELETE ex3_3;

INSERT INTO ex3_3 (employee_id)
SELECT e.employee_id
  FROM employees e, sales s
 WHERE e.employee_id = s.employee_id
   AND s.sales_month BETWEEN '200010' AND '200012'
 GROUP BY e.employee_id;

COMMIT;

MERGE INTO ex3_3 d
USING (SELECT employee_id, salary, manager_id
         FROM employees
        WHERE manager_id = 145) b
   ON (d.employee_id = b.employee_id)
 WHEN MATCHED THEN
      UPDATE SET d.bonus_amt = d.bonus_amt + b.salary * 0.01
 WHEN NOT MATCHED THEN
      INSERT (d.employee_id, d.bonus_amt)
      VALUES (b.employee_id, b.salary * 0.005);

COMMIT;

CREATE TABLE ex3_3 (
  employee_id NUMBER,
  bonus_amt   NUMBER DEFAULT 0
);

DELETE ex3_3;

INSERT INTO ex3_3 (employee_id)
SELECT e.employee_id
  FROM employees e, sales s
 WHERE e.employee_id = s.employee_id
   AND s.sales_month BETWEEN '200010' AND '200012'
 GROUP BY e.employee_id;

COMMIT;



MERGE INTO ex3_3 d
USING (SELECT employee_id, salary, manager_id
         FROM employees
        WHERE manager_id = 145) b
   ON (d.employee_id = b.employee_id)
 WHEN MATCHED THEN
      UPDATE SET d.bonus_amt = d.bonus_amt + b.salary * 0.01
 WHEN NOT MATCHED THEN
      INSERT (d.employee_id, d.bonus_amt)
      VALUES (b.employee_id, b.salary * 0.005);

COMMIT;



CREATE TABLE ex3_6 (
  employee_id NUMBER(6),
  emp_name    VARCHAR2(80),
  salary      NUMBER(8,2),
  manager_id  NUMBER(6)
);

INSERT INTO ex3_6
SELECT employee_id, emp_name, salary, manager_id
  FROM employees
 WHERE manager_id = 124
   AND salary BETWEEN 2000 AND 3000;

COMMIT;





CREATE TABLE ex3_3 (
  employee_id NUMBER,
  bonus_amt   NUMBER DEFAULT 0
);

DELETE ex3_3;

INSERT INTO ex3_3 (employee_id)
SELECT e.employee_id
  FROM employees e, sales s
 WHERE e.employee_id = s.employee_id
   AND s.sales_month BETWEEN '200010' AND '200012'
 GROUP BY e.employee_id;

COMMIT;

MERGE INTO ex3_3 d
USING (SELECT employee_id, salary, manager_id
         FROM employees
        WHERE manager_id = 145) b
   ON (d.employee_id = b.employee_id)
 WHEN MATCHED THEN
      UPDATE SET d.bonus_amt = d.bonus_amt + b.salary * 0.01
 WHEN NOT MATCHED THEN
      INSERT (d.employee_id, d.bonus_amt)
      VALUES (b.employee_id, b.salary * 0.005);

COMMIT;



SELECT employee_id, emp_name
  FROM employees
 WHERE commission_pct IS NULL
 ORDER BY employee_id;
 
 
 
 
 
 SELECT employee_id, salary
  FROM employees
 WHERE salary >= 2000
   AND salary <= 2500
 ORDER BY employee_id;
 
 
 
 
 SELECT employee_id, salary
  FROM employees
 WHERE salary = ANY (2000, 3000, 4000)
 ORDER BY employee_id;
 
 
 SELECT employee_id, salary
  FROM employees
 WHERE salary <> ALL (2000, 3000, 4000)
 ORDER BY employee_id;
 
 
 
 SELECT employee_id AS "사원번호",
       emp_name    AS "사원명",
       hire_date   AS "입사일자",
       TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) AS "근속년수"
  FROM employees
 WHERE MONTHS_BETWEEN(SYSDATE, hire_date) / 12 >= 10
 ORDER BY "근속년수" DESC;
 
 SELECT cust_name, cust_main_phone_number,
       REPLACE(cust_main_phone_number, '-', '/') AS new_phone
  FROM customers;
  
  SELECT cust_name, cust_main_phone_number,
       TRANSLATE(cust_main_phone_number, '0123456789', 'acielsifke') AS new_phone
  FROM customers;


SELECT cust_name, cust_year_of_birth,
       DECODE(TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10),
              3, '30대',
              4, '40대',
              5, '50대',
              '기타') AS generation
  FROM customers;
  
  
  
  SELECT cust_name, cust_year_of_birth,
       CASE WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 10 THEN '10대 미만'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 20 THEN '10대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 30 THEN '20대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 40 THEN '30대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 50 THEN '40대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 60 THEN '50대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 70 THEN '60대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 80 THEN '70대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 90 THEN '80대'
            ELSE '90대 이상'
       END AS generation
  FROM customers;
  
  
  
  
  
  SELECT TO_CHAR(hire_date, 'YYYY') AS hire_year,
       COUNT(*) AS cnt
  FROM employees
 GROUP BY TO_CHAR(hire_date, 'YYYY')
 ORDER BY hire_year;
 
 
 SELECT period, region, SUM(loan_jan_amt) AS total_jan
  FROM kor_loan_status
 WHERE period LIKE '2012%'
 GROUP BY period, region
 ORDER BY period, region;
 
 
 SELECT period, gubun, SUM(loan_jan_amt) AS totl_jan
  FROM kor_loan_status
 WHERE period LIKE '2013%'
 GROUP BY period, gubun
UNION ALL
SELECT period, NULL, SUM(loan_jan_amt)
  FROM kor_loan_status
 WHERE period LIKE '2013%'
 GROUP BY period
 ORDER BY period, gubun;
 
 SELECT period, SUM(loan_jan_amt) AS 주택담보대출액, 0 AS 기타대출액
  FROM kor_loan_status
 WHERE period = '201311'
   AND gubun = '주택담보대출'
 GROUP BY period
UNION ALL
SELECT period, 0, SUM(loan_jan_amt)
  FROM kor_loan_status
 WHERE period = '201311'
   AND gubun = '기타대출'
 GROUP BY period;
 
 
 
 
 SELECT region AS 지역,
       SUM(CASE WHEN period = '201111' THEN loan_jan_amt ELSE 0 END) AS "201111",
       SUM(CASE WHEN period = '201112' THEN loan_jan_amt ELSE 0 END) AS "201112",
       SUM(CASE WHEN period = '201210' THEN loan_jan_amt ELSE 0 END) AS "201210",
       SUM(CASE WHEN period = '201211' THEN loan_jan_amt ELSE 0 END) AS "201211",
       SUM(CASE WHEN period = '201212' THEN loan_jan_amt ELSE 0 END) AS "201212",
       SUM(CASE WHEN period = '201310' THEN loan_jan_amt ELSE 0 END) AS "201310",
       SUM(CASE WHEN period = '201311' THEN loan_jan_amt ELSE 0 END) AS "201311"
  FROM kor_loan_status
 GROUP BY region
 ORDER BY region;
 
 
 SELECT a.employee_id     AS 사번,
       a.emp_name        AS 사원명,
       d.job_title       AS job명칭,
       b.start_date      AS job시작일자,
       b.end_date        AS job종료일자,
       c.department_name AS job수행부서명
  FROM employees a, job_history b, departments c, jobs d
 WHERE a.employee_id   = b.employee_id
   AND b.department_id = c.department_id
   AND b.job_id        = d.job_id
   AND a.employee_id   = 101;
   
   
   SELECT a.department_id, a.department_name
  FROM departments a
 INNER JOIN employees b
    ON a.department_id = b.department_id
 WHERE b.salary > 3000
 ORDER BY a.department_name;
 
 
 SELECT a.department_id, a.department_name
  FROM departments a
 WHERE a.department_id IN (SELECT department_id
                             FROM job_history);
                             
                             
                             WITH emp AS (
  SELECT SUBSTR(a.sales_month, 1, 4) AS years,
         a.employee_id,
         SUM(a.amount_sold) AS amount_sold
    FROM sales a, customers b, countries c
   WHERE a.cust_id = b.cust_id
     AND b.country_id = c.country_id
     AND c.country_name = 'Italy'
   GROUP BY SUBSTR(a.sales_month, 1, 4), a.employee_id
),
sale AS (
  SELECT years,
         MAX(amount_sold) AS max_sold,
         MIN(amount_sold) AS min_sold
    FROM emp
   GROUP BY years
)
SELECT e.years,
       CASE WHEN e.amount_sold = s.max_sold THEN '최대' ELSE '최소' END AS 구분,
       e.employee_id,
       e2.emp_name,
       e.amount_sold
  FROM emp e, sale s, employees e2
 WHERE e.years = s.years
   AND e.amount_sold IN (s.max_sold, s.min_sold)
   AND e.employee_id = e2.employee_id
 ORDER BY e.years, 구분;
 
 
 SELECT department_id,
       SUBSTR(SYS_CONNECT_BY_PATH(emp_name, ','), 2) AS empnames
  FROM (SELECT emp_name,
               department_id,
               COUNT(*) OVER (PARTITION BY department_id) AS cnt,
               ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY emp_name) AS rowseq
          FROM employees
         WHERE department_id IS NOT NULL)
 WHERE rowseq = cnt
 START WITH rowseq = 1
CONNECT BY PRIOR rowseq + 1 = rowseq
       AND PRIOR department_id = department_id
 ORDER BY department_id;
 
 
 SELECT employee_id, emp_name, hire_date,
       LEAD(hire_date) OVER (ORDER BY hire_date) AS retire_date
  FROM employees
 WHERE job_id = 'SH_CLERK'
 ORDER BY hire_date;
 
 SELECT TRUNC((TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth) / 10) * 10 || '대' AS 연령대,
       SUM(s.amount_sold) AS 매출금액
  FROM sales s, customers c
 WHERE s.cust_id = c.cust_id
   AND s.sales_month = '200112'
 GROUP BY TRUNC((TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth) / 10)
 ORDER BY TRUNC((TO_CHAR(SYSDATE, 'YYYY') - c.cust_year_of_birth) / 10);
 
 
 
 WITH basis AS (
  SELECT s.sales_month, c.country_region, SUM(s.amount_sold) AS amt
    FROM sales s, customers b, countries c
   WHERE s.cust_id = b.cust_id
     AND b.country_id = c.country_id
   GROUP BY s.sales_month, c.country_region
),
ranked AS (
  SELECT sales_month, country_region, amt,
         RANK() OVER (PARTITION BY sales_month ORDER BY amt) AS rnk
    FROM basis
)
SELECT sales_month    AS 매출월,
       country_region AS "지역(대륙)",
       amt            AS 매출금액
  FROM ranked
 WHERE rnk = 1
 ORDER BY sales_month;
 
 
 WITH basis AS (
  SELECT region, gubun,
         SUM(CASE WHEN period = '201111' THEN loan_jan_amt ELSE 0 END) AS amt1,
         SUM(CASE WHEN period = '201112' THEN loan_jan_amt ELSE 0 END) AS amt2,
         SUM(CASE WHEN period = '201210' THEN loan_jan_amt ELSE 0 END) AS amt3,
         SUM(CASE WHEN period = '201211' THEN loan_jan_amt ELSE 0 END) AS amt4,
         SUM(CASE WHEN period = '201212' THEN loan_jan_amt ELSE 0 END) AS amt5,
         SUM(CASE WHEN period = '201310' THEN loan_jan_amt ELSE 0 END) AS amt6,
         SUM(CASE WHEN period = '201311' THEN loan_jan_amt ELSE 0 END) AS amt7
    FROM kor_loan_status
   GROUP BY region, gubun
)
SELECT region AS 지역,
       gubun  AS 대출종류,
       amt1 || '( ' || ROUND(RATIO_TO_REPORT(amt1) OVER (PARTITION BY region) * 100) || '% )' AS "201111",
       amt2 || '( ' || ROUND(RATIO_TO_REPORT(amt2) OVER (PARTITION BY region) * 100) || '% )' AS "201112",
       amt3 || '( ' || ROUND(RATIO_TO_REPORT(amt3) OVER (PARTITION BY region) * 100) || '% )' AS "201210",
       amt4 || '( ' || ROUND(RATIO_TO_REPORT(amt4) OVER (PARTITION BY region) * 100) || '% )' AS "201211",
       amt5 || '( ' || ROUND(RATIO_TO_REPORT(amt5) OVER (PARTITION BY region) * 100) || '% )' AS "201212",
       amt6 || '( ' || ROUND(RATIO_TO_REPORT(amt6) OVER (PARTITION BY region) * 100) || '% )' AS "201310",
       amt7 || '( ' || ROUND(RATIO_TO_REPORT(amt7) OVER (PARTITION BY region) * 100) || '% )' AS "201311"
  FROM basis
 ORDER BY region, gubun;
 
 
 SET SERVEROUTPUT ON

BEGIN
  FOR i IN 1..9 LOOP
    DBMS_OUTPUT.PUT_LINE('3 * ' || i || ' = ' || 3 * i);
  END LOOP;
END;
/

SET SERVEROUTPUT ON

DECLARE
  vs_emp_name employees.emp_name%TYPE;
  vs_email    employees.email%TYPE;
BEGIN
  SELECT emp_name, email
    INTO vs_emp_name, vs_email
    FROM employees
   WHERE employee_id = 201;

  DBMS_OUTPUT.PUT_LINE(vs_emp_name || ' - ' || vs_email);
END;
/

SELECT employee_id, emp_name, email, hire_date, department_id
  FROM employees
 WHERE emp_name = 'Harrison Ford';
 
 
 CREATE TABLE ch10_departments
AS
SELECT department_id, department_name
  FROM departments;

ALTER TABLE ch10_departments ADD CONSTRAINT pk_ch10_departments PRIMARY KEY (department_id);



CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
  p_department_id   ch10_departments.department_id%TYPE,
  p_department_name ch10_departments.department_name%TYPE,
  p_flag            VARCHAR2 )
IS
BEGIN
  IF p_flag = 'I' THEN
    INSERT INTO ch10_departments
    VALUES (p_department_id, p_department_name);
  ELSIF p_flag = 'U' THEN
    UPDATE ch10_departments
       SET department_name = p_department_name
     WHERE department_id = p_department_id;
  ELSIF p_flag = 'D' THEN
    DELETE ch10_departments
     WHERE department_id = p_department_id;
  END IF;
  COMMIT;
END;
/

EXEC ch10_iud_dep_proc (10, '총무기획부', 'I');


SET SERVEROUTPUT ON

CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
  p_department_id   ch10_departments.department_id%TYPE,
  p_department_name ch10_departments.department_name%TYPE,
  p_flag            VARCHAR2 )
IS
BEGIN
  IF p_flag = 'I' THEN
    INSERT INTO ch10_departments
    VALUES (p_department_id, p_department_name);
  ELSIF p_flag = 'U' THEN
    UPDATE ch10_departments
       SET department_name = p_department_name
     WHERE department_id = p_department_id;
  ELSIF p_flag = 'D' THEN
    DELETE ch10_departments
     WHERE department_id = p_department_id;
  END IF;
  COMMIT;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLCODE);
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/

EXEC ch10_iud_dep_proc (10, '총무기획부', 'I');




CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
  p_department_id   ch10_departments.department_id%TYPE,
  p_department_name ch10_departments.department_name%TYPE,
  p_flag            VARCHAR2 )
IS
  vn_cnt         NUMBER := 0;
  dept_exception EXCEPTION;
BEGIN
  IF p_flag = 'I' THEN
    INSERT INTO ch10_departments
    VALUES (p_department_id, p_department_name);
  ELSIF p_flag = 'U' THEN
    UPDATE ch10_departments
       SET department_name = p_department_name
     WHERE department_id = p_department_id;
  ELSIF p_flag = 'D' THEN
    SELECT COUNT(*)
      INTO vn_cnt
      FROM employees
     WHERE department_id = p_department_id;

    IF vn_cnt > 0 THEN
      RAISE dept_exception;
    END IF;

    DELETE ch10_departments
     WHERE department_id = p_department_id;
  END IF;
  COMMIT;
EXCEPTION
  WHEN dept_exception THEN
    DBMS_OUTPUT.PUT_LINE('해당 부서에 할당된 사원이 존재해 삭제할 수 없습니다!');
    ROLLBACK;
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLCODE);
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/



CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
  p_department_id   ch10_departments.department_id%TYPE,
  p_department_name ch10_departments.department_name%TYPE,
  p_flag            VARCHAR2 )
IS
  vn_cnt         NUMBER := 0;
  dept_exception EXCEPTION;
  PRAGMA EXCEPTION_INIT (dept_exception, -20000);
BEGIN
  IF p_flag = 'I' THEN
    INSERT INTO ch10_departments
    VALUES (p_department_id, p_department_name);
  ELSIF p_flag = 'U' THEN
    UPDATE ch10_departments
       SET department_name = p_department_name
     WHERE department_id = p_department_id;
  ELSIF p_flag = 'D' THEN
    SELECT COUNT(*)
      INTO vn_cnt
      FROM employees
     WHERE department_id = p_department_id;

    IF vn_cnt > 0 THEN
      RAISE dept_exception;
    END IF;

    DELETE ch10_departments
     WHERE department_id = p_department_id;
  END IF;
  COMMIT;
EXCEPTION
  WHEN dept_exception THEN
    DBMS_OUTPUT.PUT_LINE(SQLCODE);
    DBMS_OUTPUT.PUT_LINE('해당 부서에 할당된 사원이 존재해 삭제할 수 없습니다!');
    ROLLBACK;
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLCODE);
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;
/




CREATE OR REPLACE PROCEDURE ch10_iud_dep_proc (
  p_department_id   ch10_departments.department_id%TYPE,
  p_department_name ch10_departments.department_name%TYPE,
  p_flag            VARCHAR2 )
IS
  vn_cnt NUMBER := 0;
BEGIN
  IF p_flag = 'I' THEN
    INSERT INTO ch10_departments
    VALUES (p_department_id, p_department_name);
  ELSIF p_flag = 'U' THEN
    UPDATE ch10_departments
       SET department_name = p_department_name
     WHERE department_id = p_department_id;
  ELSIF p_flag = 'D' THEN
    SELECT COUNT(*)
      INTO vn_cnt
      FROM employees
     WHERE department_id = p_department_id;

    IF vn_cnt > 0 THEN
      RAISE_APPLICATION_ERROR(-20000, '해당 부서에 할당된 사원이 존재해 삭제할 수 없습니다!');
    END IF;

    DELETE ch10_departments
     WHERE department_id = p_department_id;
  END IF;
  COMMIT;
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE(SQLCODE);
    DBMS_OUTPUT.PUT_LINE(SQLERRM);
    ROLLBACK;
END;


/


EXEC ch10_iud_dep_proc (10, '', 'D');


CREATE OR REPLACE PROCEDURE my_dep_hier_proc
IS
  PROCEDURE print_dep (p_parent_id NUMBER, p_level NUMBER)
  IS
  BEGIN
    FOR c IN (SELECT department_id, department_name
                FROM departments
               WHERE (p_parent_id IS NULL AND parent_id IS NULL)
                  OR parent_id = p_parent_id
               ORDER BY department_id)
    LOOP
      DBMS_OUTPUT.PUT_LINE(c.department_id || ' ' ||
                           LPAD(' ', 3 * (p_level - 1)) || c.department_name || ' ' ||
                           p_level);
      print_dep(c.department_id, p_level + 1);
    END LOOP;
  END;
BEGIN
  print_dep(NULL, 1);
END;
/


SET SERVEROUTPUT ON
EXEC my_dep_hier_proc;


SET SERVEROUTPUT ON

DECLARE
  TYPE av_type IS TABLE OF employees.email%TYPE INDEX BY employees.emp_name%TYPE;
  vav_test av_type;
  vs_name  employees.emp_name%TYPE;
BEGIN
  FOR rec IN (SELECT emp_name, email FROM employees)
  LOOP
    vav_test(rec.emp_name) := rec.email;
  END LOOP;

  vs_name := vav_test.FIRST;
  WHILE vs_name IS NOT NULL
  LOOP
    DBMS_OUTPUT.PUT_LINE(vs_name || ' : ' || vav_test(vs_name));
    vs_name := vav_test.NEXT(vs_name);
  END LOOP;
END;
/


CREATE OR REPLACE TYPE nt_ch11_emp IS TABLE OF VARCHAR2(80);
/

CREATE OR REPLACE PROCEDURE ch11_emp_proc (p_dep_id departments.department_id%TYPE)
IS
  TYPE emp_rec IS RECORD (
    employee_id     employees.employee_id%TYPE,
    emp_name        employees.emp_name%TYPE,
    department_name departments.department_name%TYPE
  );
  TYPE emp_nt IS TABLE OF emp_rec;
  vnt_emp emp_nt;
BEGIN
  SELECT a.employee_id, a.emp_name, b.department_name
    BULK COLLECT INTO vnt_emp
    FROM employees a, departments b
   WHERE a.department_id = b.department_id
     AND a.department_id = p_dep_id;

  FOR i IN 1 .. vnt_emp.COUNT
  LOOP
    DBMS_OUTPUT.PUT_LINE(vnt_emp(i).employee_id || ' ' ||
                         vnt_emp(i).emp_name || ', ' ||
                         vnt_emp(i).department_name);
  END LOOP;
END;
/

SET SERVEROUTPUT ON
EXEC ch11_emp_proc(60);