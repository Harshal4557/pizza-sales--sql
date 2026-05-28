-- determine the the top 3 most ordered pizza types based on revenune for each pizza category

select name , revenue from 
(select category , name, revenue,
rank() over(partition by  category order by revenue desc) as rn  
from 
(select pizza_types.category ,pizza_types.name,
   round(SUM(orders_details_id.quantity_id * pizzas.price),2) AS revenue 
   from pizza_types join pizzas
   on pizza_types.pizza_type_id = pizzas.pizza_type_id
   join orders_details_id 
   on orders_details_id.pizza_id = pizzas.pizza_id
   group by pizza_types.category ,pizza_types.name  )as CNR) as output
   where rn<= 3;