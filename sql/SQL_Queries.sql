use sales_db;

/*-- 1. Top 10 profitable products*/
select product_id,product_name,
Round(sum(profit),2) as Total_profit
from orders
group by product_id,product_name
order by Total_profit desc
limit 10
;

/* -- 2.  Top 10 customers by sales*/
select customer_name,
round(sum(sales),2) as total_sales
from orders
group by customer_name
order by total_sales desc
limit 10

;


/*-- 3.Region-wise total sales*/
select region,
round(sum(sales),2)as total_sales
from orders
group by region
order by total_sales desc
;


/*-- 4. Category-wise average profit*/
select category,
round(avg(profit),2)as Average_profit
from orders
group by category
order by Average_profit desc
;

/*-- 5. Highest discount category */

select category,
max(discount) as Max_discount
from orders
group by category
order by Max_discount desc
limit 1
;

/*-- 6. Orders with negative profit*/
SELECT order_id, order_date, customer_name, product_name,
       sales, discount, profit
from orders
where profit<0
order by profit asc
;


/* --7.  Monthly sales trend*/
select year(order_Date)as Years,
month(order_date) as Months,
round(sum(sales),2)as total_sales
from orders
group by year(order_date),month(order_date)
order by Years,months asc
;

/* --8. Market-wise revenue analysis*/

SELECT market,
       SUM(sales) AS total_revenue,
       ROUND(SUM(profit), 2) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY market
ORDER BY total_revenue DESC;

/* --9. Top-performing sub-categories */
select sub_category,
sum(sales) as total_sales,
ROUND(SUM(profit), 2) AS total_profit
from orders
group by sub_category
order by total_profit desc
limit 10
;

/* --10.Ship mode usage analysis*/

select ship_mode,
COUNT(DISTINCT order_id) AS total_orders,
Round(100*count(*)/(select count(*) from orders),2) as pct_ship_usage,
SUM(sales) AS total_sales
from orders
group by ship_mode
order by total_orders desc
;



/* =====================================================
   INSIGHTS BASED ON THE SQL ANALYSIS
   =====================================================

   1. The Canon imageCLASS 2200 Advanced Copier is the most
      profitable product by a wide margin (about 25.2K profit),
      more than double the second product (Hoover Stove, 10.3K).

   2. Tom Ashbrook is the top customer (about 40.5K in sales),
      followed by Tamara Chand (37.5K) and Greg Tran (35.6K).
      The top 10 customers each spend between 30K and 40K.

   3. Central is the highest-selling region (about 2.82M),
      well ahead of South (1.60M) and North (1.25M). Canada is
      the lowest (about 66K).

   4. Technology earns the highest average profit per order line
      (about 65.46), then Furniture (29.00). Office Supplies is
      the lowest (16.58).

   5. Furniture has the highest average discount (about 16.8%),
      and discounts reach up to 85% in this category. This
      heavy discounting is a likely reason for its weaker profit.

   6. Sales grew steadily every year, from about 2.26M in 2011
      to about 4.29M in 2014 (nearly double). Sales peak in
      November and December and are lowest in January and
      February, which shows a clear seasonal pattern. The best
      single month was November 2014 (about 555K).

   7. APAC is the top market (about 3.58M revenue, 437K profit,
      5,436 orders), followed by EU (2.94M) and US (2.30M).
      Canada is the smallest (66K). EMEA has a low profit margin
      (about 5.4%) compared with its sales.

   8. Copiers (about 258K profit) and Phones (217K) are the best
      performing sub-categories, followed by Bookcases (162K).
      Tables is a loss-making sub-category overall (about -64K).

   9. Standard Class is by far the most used shipping mode
	  (15,149 orders, about 60% of all rows). Second Class is
	  next (5,114), then First Class (3,821). Same Day is used
	  the least (1,347, about 5%).

   OVERALL CONCLUSION
   Revenue and profit are growing every year, driven mainly by
   Technology products and the APAC, EU and US markets. The
   main problem is heavy discounting, which causes about a
   quarter of all order lines to lose money.
   Reducing discounts on Furniture and Office Supplies, and
   focusing on Technology and Copiers/Phones, would improve
   profitability.
   ===================================================== */