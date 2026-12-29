-- project: olist e-commerce business analysis
-- database: olist_ecommerce
-- phase: data validation
-- purpose: assess data quality before business analysis

-- verify the total number of imported customer records

select count(*) as total_records
from customers;

-- preview the first 5 records to verify column mapping

select *
from customers
limit 5;

-- verify the total number of imported category records

select count(*) as total_records
from category_translation;

-- preview sample records to verify category translations

select *
from category_translation
limit 5;

-- verify the total number of imported product records

select count(*) as total_records
from products;

-- preview sample records to verify product details

select *
from products
limit 5;

-- verify the total number of imported order records

select count(*) as total_records
from orders;

-- preview sample records to verify order details and timestamps

select *
from orders
limit 5;

-- verify the total number of imported order item records

select count(*) as total_records
from order_items;

-- preview sample records to verify product and pricing details

select *
from order_items
limit 5;

-- verify the total number of imported payment records

select count(*) as total_records
from order_payments;

-- preview sample records to verify payment details

select *
from order_payments
limit 5;

-- check missing values in customer attributes

select
    sum(case when customer_zip_code_prefix is null then 1 else 0 end) as missing_zip_code,
    sum(case when customer_city is null then 1 else 0 end) as missing_city,
    sum(case when customer_state is null then 1 else 0 end) as missing_state
from customers;

-- check missing values in category translations

select
    sum(case when product_category_name_english is null then 1 else 0 end) as missing_english_category
from category_translation;

-- check missing values in product attributes

select
    sum(case when product_category_name is null then 1 else 0 end) as missing_category,
    sum(case when product_name_length is null then 1 else 0 end) as missing_name_length,
    sum(case when product_description_length is null then 1 else 0 end) as missing_description_length,
    sum(case when product_photos_qty is null then 1 else 0 end) as missing_photos_qty,
    sum(case when product_weight_g is null then 1 else 0 end) as missing_weight,
    sum(case when product_length_cm is null then 1 else 0 end) as missing_length,
    sum(case when product_height_cm is null then 1 else 0 end) as missing_height,
    sum(case when product_width_cm is null then 1 else 0 end) as missing_width
from products;

-- check missing values in order status and timestamps

select
    sum(case when order_status is null then 1 else 0 end) as missing_status,
    sum(case when order_purchase_timestamp is null then 1 else 0 end) as missing_purchase_date,
    sum(case when order_approved_at is null then 1 else 0 end) as missing_approval_date,
    sum(case when order_delivered_carrier_date is null then 1 else 0 end) as missing_carrier_date,
    sum(case when order_delivered_customer_date is null then 1 else 0 end) as missing_delivery_date,
    sum(case when order_estimated_delivery_date is null then 1 else 0 end) as missing_estimated_date
from orders;

-- check missing values in order item attributes

select
    sum(case when seller_id is null then 1 else 0 end) as missing_seller_id,
    sum(case when shipping_limit_date is null then 1 else 0 end) as missing_shipping_date,
    sum(case when price is null then 1 else 0 end) as missing_price,
    sum(case when freight_value is null then 1 else 0 end) as missing_freight_value
from order_items;

-- check missing values in payment attributes

select
    sum(case when payment_type is null then 1 else 0 end) as missing_payment_type,
    sum(case when payment_installments is null then 1 else 0 end) as missing_installments,
    sum(case when payment_value is null then 1 else 0 end) as missing_payment_value
from order_payments;

-- check products with missing category and related attributes

select count(*) as incomplete_products
from products
where product_category_name is null
    and product_name_length is null
    and product_description_length is null
    and product_photos_qty is null;

-- investigate missing timestamps by order status

select
    order_status,
    count(*) as total_orders,
    sum(case when order_approved_at is null then 1 else 0 end) as missing_approval,
    sum(case when order_delivered_carrier_date is null then 1 else 0 end) as missing_carrier,
    sum(case when order_delivered_customer_date is null then 1 else 0 end) as missing_delivery
from orders
group by order_status
order by total_orders desc;

-- missing values assessment summary:

-- 610 products have missing category and related attributes.
-- missing categories will be reported as unknown during analysis.
-- missing product attributes are retained without imputation.
-- missing order timestamps are retained to preserve data integrity.
-- delivery analysis will exclude records with required timestamps missing.
-- no records were deleted during missing values assessment.

-- check whether order-specific customer ids appear in multiple orders

select
    customer_id,
    count(*) as total_orders
from orders
group by customer_id
having count(*) > 1;

-- duplicate records assessment:

-- primary key constraints prevent duplicate primary key values.
-- composite primary keys prevent duplicate item and payment identifiers.
-- repeated customer unique ids represent valid customer behaviour.
-- additional validation checks order-specific customer id uniqueness.

-- identify product categories without a matching english translation

select
    p.product_category_name,
    count(*) as total_products
from products p
left join category_translation ct
    on p.product_category_name = ct.product_category_name
where p.product_category_name is not null
    and ct.product_category_name is null
group by p.product_category_name;

-- referential integrity assessment:

-- foreign key constraints enforce valid references between related tables.
-- two unmatched product categories were identified and corrected.
-- revalidation returned zero unmatched non-null categories.

-- check empty strings and unnecessary spaces in customer attributes

select
    sum(case when trim(customer_city) = '' then 1 else 0 end) as empty_city,
    sum(case when trim(customer_state) = '' then 1 else 0 end) as empty_state,
    sum(case when trim(customer_zip_code_prefix) = '' then 1 else 0 end) as empty_zip_code,
    sum(case when customer_city <> trim(customer_city) then 1 else 0 end) as city_extra_spaces
from customers;

-- review payment types to identify inconsistent or unexpected values

select
    payment_type,
    count(*) as total_records
from order_payments
group by payment_type
order by total_records desc;

-- check empty category names and inconsistent formatting

select
    sum(case when trim(product_category_name) = '' then 1 else 0 end) as empty_category,
    sum(case when product_category_name <> trim(product_category_name) then 1 else 0 end) as extra_spaces,
    sum(case when product_category_name <> lower(product_category_name) then 1 else 0 end) as inconsistent_case
from products;

-- investigate undefined payment methods and associated order status

select
    p.order_id,
    p.payment_type,
    p.payment_installments,
    p.payment_value,
    o.order_status
from order_payments p
join orders o
    on p.order_id = o.order_id
where p.payment_type = 'not_defined';

-- data consistency assessment:

-- three undefined payment records belong to canceled orders.
-- all three records have zero payment value.
-- undefined payment methods are retained without modification.
-- no formatting corrections are required based on the completed checks.

-- check invalid numerical values in product attributes

select
    sum(case when product_name_length <= 0 then 1 else 0 end) as invalid_name_length,
    sum(case when product_description_length <= 0 then 1 else 0 end) as invalid_description_length,
    sum(case when product_photos_qty < 0 then 1 else 0 end) as invalid_photos_qty,
    sum(case when product_weight_g < 0 then 1 else 0 end) as negative_weight,
    sum(case when product_length_cm <= 0 then 1 else 0 end) as invalid_length,
    sum(case when product_height_cm <= 0 then 1 else 0 end) as invalid_height,
    sum(case when product_width_cm <= 0 then 1 else 0 end) as invalid_width
from products;

-- check invalid item identifiers, prices and freight charges

select
    sum(case when order_item_id <= 0 then 1 else 0 end) as invalid_item_id,
    sum(case when price < 0 then 1 else 0 end) as negative_price,
    sum(case when price = 0 then 1 else 0 end) as zero_price,
    sum(case when freight_value < 0 then 1 else 0 end) as negative_freight
from order_items;

-- check invalid payment identifiers, installments and payment values

select
    sum(case when payment_sequential <= 0 then 1 else 0 end) as invalid_payment_sequence,
    sum(case when payment_installments < 0 then 1 else 0 end) as negative_installments,
    sum(case when payment_installments = 0 then 1 else 0 end) as zero_installments,
    sum(case when payment_value < 0 then 1 else 0 end) as negative_payment,
    sum(case when payment_value = 0 then 1 else 0 end) as zero_payment
from order_payments;

-- investigate zero installments and zero-value payments

select
    p.order_id,
    p.payment_type,
    p.payment_installments,
    p.payment_value,
    o.order_status
from order_payments p
join orders o
    on p.order_id = o.order_id
where p.payment_installments = 0
    or p.payment_value = 0
order by p.payment_value;

-- numerical validation summary:

-- no invalid numerical values found in products and order items
-- based on the defined validation rules.
-- no negative payment values or installments were found.
-- nine zero-value payments were identified and retained.
-- two credit card payments have zero installments.
-- zero installments will be excluded from installment analysis.
-- no numerical values were modified or deleted.

-- identify the first and last purchase dates in the dataset

select
    min(order_purchase_timestamp) as first_order_date,
    max(order_purchase_timestamp) as last_order_date
from orders;

-- check inconsistent timestamps in the order lifecycle

select
    sum(case when order_approved_at < order_purchase_timestamp
        then 1 else 0 end) as approval_before_purchase,

    sum(case when order_delivered_carrier_date < order_purchase_timestamp
        then 1 else 0 end) as carrier_before_purchase,

    sum(case when order_delivered_carrier_date < order_approved_at
        then 1 else 0 end) as carrier_before_approval,

    sum(case when order_delivered_customer_date < order_purchase_timestamp
        then 1 else 0 end) as delivery_before_purchase,

    sum(case when order_delivered_customer_date < order_delivered_carrier_date
        then 1 else 0 end) as delivery_before_carrier,

    sum(case when order_estimated_delivery_date < order_purchase_timestamp
        then 1 else 0 end) as invalid_estimated_date
from orders;

-- check shipping deadlines that occur before the order purchase

select
    count(*) as invalid_shipping_dates
from order_items oi
join orders o
    on oi.order_id = o.order_id
where oi.shipping_limit_date < o.order_purchase_timestamp;

-- identify orders with timestamp inconsistencies by order status

select
    order_status,
    count(*) as affected_orders
from orders
where order_delivered_carrier_date < order_purchase_timestamp
    or order_delivered_carrier_date < order_approved_at
    or order_delivered_customer_date < order_delivered_carrier_date
group by order_status
order by affected_orders desc;

-- date and timestamp validation summary:

-- dataset covers september 2016 to october 2018.
-- 166 orders have carrier dates before purchase dates.
-- 1359 orders have carrier dates before approval dates.
-- 23 orders have delivery dates before carrier dates.
-- 1382 distinct orders have timestamp inconsistencies.
-- no invalid shipping deadlines were identified.
-- original timestamps are retained without modification.
-- inconsistent timestamps will be excluded from affected duration calculations.
-- no records were deleted.

-- investigate canceled orders with recorded delivery dates

select
    order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_customer_date
from orders
where order_status = 'canceled'
    and order_delivered_customer_date is not null;

-- identify orders without associated product records

select
    o.order_status,
    count(*) as orders_without_items
from orders o
left join order_items oi
    on o.order_id = oi.order_id
where oi.order_id is null
group by o.order_status;

-- identify orders without associated payment records

select
    o.order_status,
    count(*) as orders_without_payments
from orders o
left join order_payments p
    on o.order_id = p.order_id
where p.order_id is null
group by o.order_status;

-- calculate the expected amount for each order
with item_totals as (
    select
        order_id,
        sum(price + freight_value) as expected_amount
    from order_items
    group by order_id
),

-- calculate the total recorded payment for each order
payment_totals as (
    select
        order_id,
        sum(payment_value) as paid_amount
    from order_payments
    group by order_id
)

-- identify differences between order amounts and recorded payments

select
    o.order_status,
    count(*) as mismatched_orders
from orders o
join item_totals i
    on o.order_id = i.order_id
join payment_totals p
    on o.order_id = p.order_id
where abs(i.expected_amount - p.paid_amount) > 0.01
group by o.order_status
order by mismatched_orders desc;

-- investigate the magnitude of order-level monetary differences

with item_totals as (
    select
        order_id,
        sum(price + freight_value) as expected_amount
    from order_items
    group by order_id
),
payment_totals as (
    select
        order_id,
        sum(payment_value) as paid_amount
    from order_payments
    group by order_id
)
select
    count(*) as mismatched_orders,
    min(abs(i.expected_amount - p.paid_amount)) as min_difference,
    max(abs(i.expected_amount - p.paid_amount)) as max_difference,
    round(avg(abs(i.expected_amount - p.paid_amount)), 2) as avg_difference,
    sum(abs(i.expected_amount - p.paid_amount)) as total_absolute_difference
from item_totals i
join payment_totals p
    on i.order_id = p.order_id
where abs(i.expected_amount - p.paid_amount) > 0.01;

-- business rule validation summary:

-- six canceled orders have recorded delivery dates.
-- 775 orders have no associated item records.
-- all delivered orders have associated item records.
-- one delivered order has no associated payment record.
-- 303 orders have monetary differences greater than 0.01 brl.
-- the total absolute monetary difference is 3269.22 brl.
-- product sales and customer payments will be analyzed separately.
-- original order statuses and monetary values are retained.
-- no records were modified or deleted during business rule validation.




-- ==================================================
-- final data quality summary
-- ==================================================

-- dataset: olist brazilian e-commerce
-- database engine: postgresql
-- tool: pgadmin 4
-- source records: 448440
-- total tables: 6
-- data period: september 2016 to october 2018

-- data quality checks completed:
-- 1. record count verification
-- 2. missing values assessment
-- 3. duplicate records assessment
-- 4. referential integrity validation
-- 5. data consistency and formatting
-- 6. numerical value validation
-- 7. date and timestamp validation
-- 8. business rule validation

-- cleaning decisions:
-- missing values retained without artificial imputation.
-- two missing category translations added manually.
-- unusual payment records retained with analytical restrictions.
-- timestamp inconsistencies handled through metric-specific filters.
-- monetary differences documented as a data limitation.
-- original source csv files remain unchanged.
-- no source records were deleted.

-- data quality assessment completed.
-- dataset is suitable for business analysis with documented limitations.