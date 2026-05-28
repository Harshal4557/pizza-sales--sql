-- analyse the cumulative revenue generated over time
select order_date ,
round(sum(revenue) over (order by order_date),0) as cum_revenue
from 
(select 
orders.order_date ,
sum(orders_details_id.quantity_id * pizzas.price) as revenue
from orders_details_id join pizzas
on orders_details_id.pizza_id = pizzas.pizza_id
join orders 
on orders.order_id = orders_details_id.order_id
group by orders.order_date  )as sales;