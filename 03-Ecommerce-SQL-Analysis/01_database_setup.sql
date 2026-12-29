-- project: olist e-commerce business analysis
-- database: olist_ecommerce
-- database engine: postgresql
-- tool: pgadmin 4

-- create the olist_ecommerce database manually in pgadmin.
-- connect to the database before executing this script.
-- import the source csv files after creating all six tables.

-- 01 customers table creation 

create table customers(
	customer_id char(32) primary key,
    customer_unique_id char(32) not null,
    customer_zip_code_prefix char(5),
    customer_city varchar(100),
    customer_state char(2)
);

-- 02 category translation table creation

create table category_translation (
    product_category_name varchar(100) primary key,
    product_category_name_english varchar(100)
);

-- 03 products table creation

create table products (
    product_id char(32) primary key,
    product_category_name varchar(100),
    product_name_length int,
    product_description_length int,
    product_photos_qty int,
    product_weight_g decimal(10,2),
    product_length_cm decimal(10,2),
    product_height_cm decimal(10,2),
    product_width_cm decimal(10,2)
);

-- 04 orders table creation

create table orders (
    order_id char(32) primary key,
    customer_id char(32) not null,
    order_status varchar(20),
    order_purchase_timestamp timestamp,
    order_approved_at timestamp,
    order_delivered_carrier_date timestamp,
    order_delivered_customer_date timestamp,
    order_estimated_delivery_date timestamp,
    foreign key (customer_id) references customers(customer_id)
);

-- 05 order items table creation

create table order_items (
    order_id char(32),
    order_item_id int,
    product_id char(32) not null,
    seller_id char(32),
    shipping_limit_date timestamp,
    price decimal(10,2),
    freight_value decimal(10,2),
    primary key (order_id, order_item_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

-- 06 order payments table creation

create table order_payments (
    order_id char(32),
    payment_sequential int,
    payment_type varchar(30),
    payment_installments int,
    payment_value decimal(10,2),
    primary key (order_id, payment_sequential),
    foreign key (order_id) references orders(order_id)
);
