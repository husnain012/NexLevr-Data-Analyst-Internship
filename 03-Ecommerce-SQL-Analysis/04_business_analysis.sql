-- project: olist e-commerce business analysis
-- database: olist_ecommerce
-- database engine: postgresql

----------------------------------------------------------------------------------------

-- analytical assumptions:
-- product sales revenue excludes freight charges.
-- sales analysis considers delivered orders only.
-- customer spending is based on recorded payments.
-- unique customers are identified by customer_unique_id.
-- monetary values are reported in brl.
-- cancellation analysis considers all order statuses.

----------------------------------------------------------------------------------------

-- question 1: overall business performance
-- calculate total sales revenue, delivered orders,
-- unique customers and average order value

select 
	round(sum(price),2) as total_sales_revenue,
	count(distinct o.order_id) as delivered_orders,
	count(distinct c.customer_unique_id) as unique_customers,
	round(sum(price)/count(distinct o.order_id), 2) as average_order_value
	from order_items oi join orders o on oi.order_id = o.order_id
	join customers c on c.customer_id = o.customer_id
where order_status = 'delivered';

-- explanation:
-- joins orders, order items and customers to calculate
-- overall business performance for delivered orders.
-- distinct counts prevent duplicate counting of orders
-- and customers caused by multiple order items.

-- key insight:
-- the business generated approximately 13.22 million brl
-- in product sales from 96478 delivered orders and
-- 93358 unique customers, with an average order value
-- of 137.04 brl.

----------------------------------------------------------------------------------------

-- question 2: monthly sales revenue and growth
-- analyze monthly sales trends and calculate
-- month-over-month revenue growth

with monthly_sales as (select date_trunc('month', order_purchase_timestamp) as sales_month,
	round(sum(price),2) as monthly_revenue
	from orders o join order_items oi 
	on o.order_id = oi.order_id 
	where order_status = 'delivered' 
	group by date_trunc('month', order_purchase_timestamp) 
	),
previous_sales as (select sales_month,monthly_revenue,
 	case
    	when lag(sales_month) over (order by sales_month) = sales_month - interval '1 month'
		then lag(monthly_revenue) over (order by sales_month)
		else null
	end as previous_month_revenue
	from monthly_sales)

select
    to_char(sales_month, 'YYYY-MM') as sales_month,
    monthly_revenue,
    previous_month_revenue,
    round((monthly_revenue - previous_month_revenue)/nullif(previous_month_revenue,0) * 100,2) as mom_growth_pct
from previous_sales
order by sales_month;

-- explanation:
-- the first cte calculates monthly product sales revenue.
-- the second cte retrieves previous month revenue using lag().
-- case when and interval ensure consecutive month comparison.
-- nullif prevents division-by-zero errors.
-- the final query calculates month-over-month revenue growth.

-- key insights:
-- sales revenue showed an overall upward trend during 2017.
-- november 2017 recorded the highest revenue of 987765.37 brl.
-- december 2017 recorded the largest monthly decline of 26.50%.
-- monthly revenue remained relatively stable during 2018.

-- business recommendation:
-- investigate the factors behind november's peak performance
-- and subsequent revenue decline to improve sales planning.

-- analytical limitations:
-- missing months are excluded from consecutive month comparisons.
-- unusually low previous revenue creates extreme growth rates.
-- incomplete months should be interpreted with caution.
-- the analysis covers delivered orders only.

----------------------------------------------------------------------------------------

-- question 3: top 10 customers by spending
-- identify high-value customers based on total recorded
-- spending and delivered order frequency

select customer_unique_id, 
	count(distinct o.order_id) as total_orders,
	round(sum(payment_value),2) as total_spending
	from customers c join orders o on c.customer_id = o.customer_id
	join order_payments op on o.order_id = op.order_id
    where order_status = 'delivered'
    group by customer_unique_id 
order by total_spending desc limit 10;

-- explanation:
-- joins customers, orders and order payments to calculate
-- total recorded spending for each unique customer.
-- distinct order counts prevent duplicate counting
-- caused by multiple payment records.

-- key insights:
-- the highest-spending customer spent 13664.08 brl.
-- eight of the top ten customers placed only one delivered order.
-- the tenth-ranked customer placed four delivered orders.

-- business recommendation:
-- consider both customer spending and purchase frequency
-- when developing targeted retention strategies.

-- limitation:
-- delivered orders without payment records are excluded.

----------------------------------------------------------------------------------------

-- question 4: top 10 product categories by revenue
-- identify the highest revenue-generating product categories
-- based on delivered orders and total units sold

select coalesce(product_category_name_english, 'unknown') as product_category,	
	count(order_item_id) as total_units_sold,
	round(sum(price),2) as total_sales_revenue
	from products p left join category_translation ct
	on p.product_category_name = ct.product_category_name
	join order_items oi on p.product_id = oi.product_id
	join orders o on o.order_id = oi.order_id
    where order_status = 'delivered'
group by product_category order by total_sales_revenue desc limit 10;

-- explanation:
-- joins products, category translations, order items
-- and orders to calculate category-level sales performance.
-- left join and coalesce retain missing product categories.
-- count(order_item_id) calculates total units sold.
-- categories are ranked by total product sales revenue.

-- key insights:
-- health_beauty generated the highest revenue of 1233131.72 brl.
-- bed_bath_table recorded the highest sales volume
-- among the top ten revenue-generating categories.
-- watches_gifts ranked second in revenue despite fewer units sold.

-- business recommendation:
-- prioritize high-revenue categories in sales planning
-- while considering sales volume, pricing and profit margins.

-- limitation:
-- revenue does not represent profitability.
-- missing categories are grouped under unknown.

----------------------------------------------------------------------------------------

-- question 5: sales revenue by customer state
-- analyze geographical sales performance and
-- calculate each state's contribution to total revenue

with state_revenue as (select customer_state,
	count(distinct o.order_id) as total_orders,
	round(sum(price),2) as total_sales_revenue
	from customers c join orders o on c.customer_id = o.customer_id
	join order_items oi on oi.order_id = o.order_id 
	where order_status = 'delivered'
group by customer_state)

select customer_state, total_orders, total_sales_revenue,
	round(total_sales_revenue/nullif(sum(total_sales_revenue) over(),0)*100,2) as revenue_contribution_pct
from state_revenue
order by total_sales_revenue desc;

-- explanation:
-- the cte calculates delivered orders and sales revenue
-- for each customer state.
-- sum() over() calculates overall revenue without
-- collapsing individual state records.
-- each state's revenue is divided by overall revenue
-- to calculate its percentage contribution.

-- key insights:
-- sao paulo generated the highest revenue of 5067633.16 brl.
-- the top three states contributed approximately 63.38%
-- of overall sales revenue.
-- roraima recorded the lowest revenue contribution of 0.05%.

-- business recommendation:
-- prioritize major revenue-generating markets and
-- evaluate growth opportunities in other regions.

-- limitation:
-- regional population and market size are not considered.

----------------------------------------------------------------------------------------

-- question 6: payment method analysis
-- identify preferred payment methods and analyze
-- their usage share and total recorded payment value

with payment_methods as(select payment_type, 
	count(distinct o.order_id) as total_orders,
	round(sum(payment_value),2) as total_payment_value
    from orders o join order_payments op on o.order_id = op.order_id
    where order_status = 'delivered' and payment_value > 0 
group by payment_type)

select payment_type,total_orders,total_payment_value,
	round(total_orders/nullif(sum(total_orders)
	over(),0)*100,2) as payment_usage_pct
    from payment_methods 
order by total_orders desc;

-- explanation:
-- the cte calculates distinct orders and total payment
-- value for each payment method.
-- zero-value payments are excluded from the analysis.
-- sum() over() calculates the combined order-method count
-- to determine each payment method's usage percentage.

-- key insights:
-- credit_card is the most used payment method at 75.31%.
-- credit_card and boleto account for 94.76% of payment usage.
-- debit_card has the lowest usage share at 1.51%.

-- business recommendation:
-- prioritize a reliable credit card checkout experience
-- while maintaining boleto as an alternative payment option.

-- limitation:
-- a single order may use multiple payment methods.
-- usage percentages represent order-method combinations,
-- not the percentage of unique customers or orders.

----------------------------------------------------------------------------------------

-- question 7: customer retention and repeat purchase rate
-- analyze customer purchase frequency and identify
-- the proportion of customers making repeat purchases

with customer_orders as (select customer_unique_id,
	count(distinct o.order_id) as total_orders
	from customers c join orders o on c.customer_id = o.customer_id
     where order_status = 'delivered' 
group by customer_unique_id),

customer_summary as (select count(customer_unique_id) as total_customers,
	sum(case 
		when total_orders = 1 then 1 else 0
	end) as one_time_customers,
	sum(case
		when total_orders > 1 then 1 else 0
	end) as repeat_customers	
from customer_orders)

select total_customers, 
	one_time_customers,
	repeat_customers,
    round(repeat_customers*100.0/nullif(total_customers,0),2) as repeat_purchase_rate_pct
from customer_summary;

-- explanation:
-- the first cte calculates delivered orders per unique customer.
-- the second cte uses conditional aggregation to classify
-- customers as one-time or repeat customers.
-- the final query calculates the repeat purchase rate.

-- key insights:
-- 90557 customers made only one delivered purchase.
-- 2801 customers made multiple delivered purchases.
-- the overall repeat purchase rate was 3.00%.

-- business recommendation:
-- explore loyalty programs and targeted follow-up campaigns
-- to encourage repeat purchases.

-- limitation:
-- repeat purchase rate does not represent actual churn
-- or time-based customer retention.

----------------------------------------------------------------------------------------

-- question 8: customer inactivity and potential churn
-- identify inactive customers based on their last purchase
-- date and estimate potential churn using a 90-day threshold

with customer_last_purchase as (select customer_unique_id as customers, 
	max(order_purchase_timestamp)::date as last_purchase_date
	from customers c 
	join orders o on c.customer_id = o.customer_id
where order_status = 'delivered' group by customer_unique_id),

customer_reference as (select customers, last_purchase_date,
	max(last_purchase_date) over() as reference_date
from customer_last_purchase),

customer_recency as (select customers, last_purchase_date,
	reference_date,
	reference_date - last_purchase_date as days_since_last_purchase
from customer_reference),

customer_summary as (select count(customers) as total_customers,
	sum(
		case
			when days_since_last_purchase <= 90 then 1 else 0
		end) as active_customers,
	sum(
		case
			when days_since_last_purchase > 90 then 1 else 0
		end) as inactive_customers
from customer_recency)

select total_customers,
	active_customers, inactive_customers,
	round(inactive_customers*100.0/nullif(total_customers,0),2) as potential_churn_rate_pct
from customer_summary;

-- explanation:
-- the first cte identifies each customer's last purchase date.
-- the second cte determines the historical reference date.
-- the third cte calculates days since the last purchase.
-- the fourth cte classifies and counts active and inactive customers.
-- the final query calculates the potential churn rate.

-- key insights:
-- 18520 customers were active within the 90-day threshold.
-- 74838 customers were classified as inactive.
-- the estimated potential churn rate was 80.16%.

-- business recommendation:
-- test targeted re-engagement campaigns and personalized
-- offers to encourage inactive customers to purchase again.

-- limitation:
-- the 90-day threshold is an analytical assumption.
-- customer inactivity does not represent confirmed churn.
-- the analysis uses a historical reference date of 2018-08-29.
-- the potential churn rate represents a historical
-- inactivity proxy, not confirmed customer churn.
-- future purchases beyond the observation period
-- are not available in the dataset.

----------------------------------------------------------------------------------------

-- question 9: delivery performance analysis
-- evaluate delivery efficiency by calculating average
-- delivery duration, on-time delivery and late delivery rates

with valid_deliveries as (select order_id, order_purchase_timestamp::date as purchase_date,
	order_delivered_customer_date::date as actual_delivery_date,
	order_estimated_delivery_date::date as estimated_delivery_date
    from orders 
    where order_status = 'delivered' 
	and order_delivered_customer_date is not null
and order_delivered_customer_date >= order_purchase_timestamp),

delivery_duration as (select order_id, 
	purchase_date,
	actual_delivery_date,
	estimated_delivery_date,
	actual_delivery_date - purchase_date as delivery_days
from valid_deliveries),

delivery_summary as (select count(order_id) as total_analyzed_orders,
	sum(
		case
			when actual_delivery_date <= estimated_delivery_date then 1 else 0
	    end) as on_time_orders,
	sum(
		case
			when actual_delivery_date > estimated_delivery_date then 1 else 0
	    end) as late_orders,
		round(avg(delivery_days),2) as avg_delivery_days
from delivery_duration)

select
    total_analyzed_orders,
    avg_delivery_days,
    on_time_orders,
    late_orders,
    round(on_time_orders*100.0/nullif(total_analyzed_orders,0),2) as on_time_delivery_pct,
    round(late_orders*100.0/nullif(total_analyzed_orders,0),2) as late_delivery_pct
from delivery_summary;

-- explanation:
-- the first cte filters valid delivered orders.
-- the second cte calculates delivery duration in calendar days.
-- the third cte calculates average delivery days and
-- counts on-time and late deliveries.
-- the final query calculates delivery performance percentages.

-- key insights:
-- the average delivery duration was 12.50 days.
-- 89936 orders were delivered on time, representing 93.23%.
-- 6534 orders were delivered late, representing 6.77%.

-- business recommendation:
-- investigate late deliveries across regions and sellers
-- to identify opportunities for logistics improvement.

-- limitation:
-- eight delivered orders with missing delivery dates were excluded.
-- delivery duration is measured in calendar days.
-- industry performance benchmarks are not considered.

----------------------------------------------------------------------------------------

-- question 10: order cancellation analysis
-- calculate overall and state-level cancellation rates
-- to identify regions with higher cancellation risks

with state_order_summary as (select customer_state,
	count(order_id) as total_orders,
    sum(
		case
			when order_status = 'canceled' then 1 else 0
	    end) as canceled_orders
	from customers c join orders o on
	c.customer_id = o.customer_id
group by customer_state)

select customer_state, total_orders,
	canceled_orders,
	round(canceled_orders*100.0/nullif(total_orders,0),2) as cancellation_rate_pct,
	round(sum(canceled_orders) over()*100.0/nullif(sum(total_orders) over(),0),2) as overall_cancellation_rate_pct
from state_order_summary
order by cancellation_rate_pct desc;

-- explanation:
-- the cte calculates total and canceled orders by state.
-- the final query calculates state-level cancellation rates.
-- window functions calculate the overall cancellation rate
-- across all states.

-- key insights:
-- the overall cancellation rate was 0.63%.
-- roraima had the highest cancellation rate of 2.17%.
-- sao paulo recorded 327 cancellations, accounting for
-- 52.32% of all canceled orders.

-- business recommendation:
-- prioritize investigating cancellations in sao paulo
-- due to its high cancellation volume.

-- limitation:
-- states with low order volumes may have misleadingly
-- high cancellation rates.
-- unavailable orders are not classified as canceled.
-- the analysis does not establish cancellation causes.