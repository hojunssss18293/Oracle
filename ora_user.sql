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