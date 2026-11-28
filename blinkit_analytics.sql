select 
count(*) as total_orders,
SUM(CASE when actual_delivery is NULL or TRIM(actual_delivery)='' then 1 else 0 end) as missing_actual_delivery,
SUM(case when delivery_partner is null then 1 else 0 end ) as unassigned_partner,
SUM(case when order_total is null or order_total<=0 then 1 else 0 end ) as invalid_entries
from orders;

select p.category,
SUM(oi.quantity) as quantity,
ROUND(SUM(oi.quantity*oi.unit_price),2) as total_revenue , 
ROUND(SUM(oi.quantity*oi.unit_price*(COALESCE(p.margin_percentag,0)/100)),2) AS total_profit
from products p
join order_items oi on oi.product_id = p.product_id
GROUP by p.category
ORDER by total_revenue desc;

WITH revenue as(
select
p.category,p.product_name,
SUM(oi.quantity )as unit_sold,
 DENSE_RANK() OVER(PARTITION BY category order by SUM(oi.quantity*oi.unit_price) desc ) as ranking
from products p
join order_items oi on oi.product_id = p.product_id
group by p.category,p.product_name)
select product_name, category, ranking,unit_sold
from revenue
where ranking<=2
order by category,ranking;






