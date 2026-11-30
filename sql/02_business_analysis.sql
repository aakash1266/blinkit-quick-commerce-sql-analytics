select products.category,SUM(order_items.quantity) as total_units ,
ROUND(SUM(order_items.quantity*order_items.unit_price),2) as total_revenue,
ROUND(AVG(products.margin_percentage),2) as average_profit_margin
from products join order_items on order_items.product_id=products.product_id
group by products.category
order by total_revenue;

SELECT products.category,SUM(inventoryNew.damaged_stock) as damaged_stock,
ROUND(SUM(inventoryNew.damaged_stock*products.price),2) as money_lost
from products
join inventoryNew on inventoryNew.product_id=products.product_id
group by products.category 
order by money_lost desc;
