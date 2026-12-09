-- 1. calculate the total revenue 
select sum(sales) as total_revenue
from sales

-- 2. calculate the total profit
select sum(profit) as total_profit
from sales

-- 3. count number of unique orders
select count(distinct order_id) as total_unique_orders
from sales

-- 4. calculate total quantity of products sold
select sum(quantity) as total_quantity
from sales

-- 5. calculate the average order value
select round(sum(sales) / count(distinct order_id), 2) as average_order_value
from sales

-- 6. calculate the total sales for each region
select region, sum(sales) as total_sales
from sales
group by region

-- 7. calculate total profit for each product category
select category, sum(profit) as total_profit
from sales
group by category

-- 8. find top10 products generating highest revenue
select product_name, sum(sales) as total_revenue
from sales
group by product_name
order by total_revenue desc limit 10

-- 9. count total number of unique customer
select count(distinct customer_id) as total_unique_customer
from sales

-- 10. calculate profit margin in percentage
select (sum(profit)/sum(sales)) * 100 as profit_margin
from sales

-- 11. calculate the total sales and profit for each month
select date_trunc('month', order_date)::date as order_month, sum(profit) as total_profit, sum(sales) as total_revenue
from sales
group by order_month
order by order_month

-- 12. top5 customer who spent most money
select customer_id, customer_name, sum(sales) as total_spending
from sales
group by customer_name, customer_id
order by total_spending desc
limit 5

-- 13. negative total profit products
select product_name, sum(profit) as total_profit
from sales
group by product_name 
having sum(profit) < 0
order by total_profit asc

-- 14. find subcategory generates highest sales
select sub_category, sum(sales) as total_sales
from sales
group by sub_category
order by total_sales desc limit 1

-- 15. total sales for each customer segment
select segment, sum(sales) as total_sales
from sales
group by segment
order by total_sales desc

-- 16. popular payment method
select payment_mode,count(distinct order_id) as total_orders
from sales
group by payment_mode
order by total_orders desc

-- 17. calculate the average discount for each category
select category, round(avg(discount) * 100,2) as average_dis
from sales
group by category
order by average_dis desc

-- 18. shipping took more than 4 days
select order_id, order_date,ship_date, (ship_date - order_date) as shipping_days
from sales
where (ship_date - order_date) > 4
order by shipping_days desc

-- 19. find region with highest profit margin
select region, round((sum(profit)/sum(sales) * 100),2) as profit_margin
from sales
group by region 
order by profit_margin desc

-- 20. three highest revenue product in each category
with product_revenue as (
	select category, product_name, sum(sales) as total_revenue
	from sales
	group by category, product_name
),
ranked_products as (
	select category, product_name,total_revenue, row_number() over (partition by category order by total_revenue desc) as product_rank
	from product_revenue
)

select category,product_name,total_revenue,product_rank
from ranked_products
where product_rank <=3
order by category,product_rank

-- 21. rank regions by revenue
with region_revenue as (
	select region, sum(sales) as total_revenue 
	from sales
	group by region
),
rank_regions as (
	select region, total_revenue, row_number() over (order by total_revenue desc) as region_rank
	from region_revenue
)
select region,total_revenue,region_rank
from rank_regions
order by region_rank

-- 22. monthly revenue growth
with monthly_revenue as (
	select date_trunc('month', order_date)::date as order_month, sum(sales) as total_revenue
	from sales
	group by order_month
),
monthly_growth as (
	select order_month,total_revenue,lag(total_revenue) over (order by order_month) as previous_month_revenue
	from monthly_revenue
)
select order_month,total_revenue,previous_month_revenue,round((total_revenue - previous_month_revenue) / nullif(previous_month_revenue,0) * 100,2) as revenue_growth_percentage
from monthly_growth
order by order_month

-- 23. find the customer who place more than 3 new orders 
select customer_name,customer_id,count(distinct order_id) as total_orders
from sales
group by customer_name,customer_id
having count(distinct order_id) > 3
order by total_orders desc

-- 24. calculate the running total month by month
select date_trunc('month', order_date)::date as order_month, sum(sales) as total_revenue,sum(sum(sales)) over (order by date_trunc('month',order_date)::date) as running_total
from sales
group by order_month
order by order_month

-- 25. second highest product in total revenue
with ranked_products as (
	select product_name, sum(sales) as total_revenue, dense_rank() over (order by sum(sales) desc) as product_rank
	from sales
	group by product_name
)
select product_name, product_rank,total_revenue
from ranked_products
where product_rank = 2

-- 26. find percentage of overall sales comes from each product category.
with category_sales as (
	select category, sum(sales) as category_revenue
	from sales
	group by category
),
total_sales as (
	select sum(sales) as total_revenue
	from sales
)
select category, category_revenue, round((category_revenue/total_revenue) * 100,2) as category_percentage
from category_sales, total_sales
order by category_revenue desc


-- 27. find customers whose total_spending is above the average customer spending
with customer_spending as (
	select customer_id,customer_name,sum(sales) as total_spend
	from sales
	group by customer_id, customer_name
),
average_spending as (
	select round(avg(total_spend),2) as average_spend
	from customer_spending
)
select customer_name, customer_id, total_spend,average_spend
from customer_spending, average_spending
where total_spend > average_spend
order by total_spend desc

-- 28. top3 customer in each region
with region_customers as (
	select customer_name, customer_id, region, sum(sales) as total_spend
	from sales
	group by customer_name, customer_id,region
),
ranked_customers as (
	select customer_name, customer_id,region,total_spend, row_number() over (partition by region order by total_spend desc) as customer_rank
	from region_customers
)
select *
from ranked_customers
where customer_rank <= 3
order by region, customer_rank

-- 29. best month in each region
with region_revenue as (
	select region, date_trunc('month', order_date)::date as order_month,sum(sales) as total_revenue
	from sales
	group by order_month,region
),
ranked_months as (
	select order_month, region, total_revenue, row_number() over (partition by region order by total_revenue desc) as month_rank
	from region_revenue
)
select *
from ranked_months
where month_rank=1
order by region,month_rank

