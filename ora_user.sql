SELECT table_name FROM user_tables;

CREATE TABLE orders (
  order_id     NUMBER(12,0),
  order_date   DATE,
  order_mode   VARCHAR2(8 BYTE),
  customer_id  NUMBER(6,0),
  order_status NUMBER(2,0),
  order_total  NUMBER(8,2) DEFAULT 0,
  sales_rep_id NUMBER(6,0),
  promotion_id NUMBER(6,0),
  CONSTRAINT pk_order PRIMARY KEY (order_id),
  CONSTRAINT ck_order_mode CHECK (order_mode IN ('direct', 'online'))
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

CREATE SEQUENCE orders_seq
  MINVALUE 1
  MAXVALUE 99999999
  INCREMENT BY 1
  START WITH 1000
  NOCYCLE
  NOCACHE;