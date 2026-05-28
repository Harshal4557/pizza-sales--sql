-- Identify the most comman size pizza ordered.
SELECT 
    pizzas.size, COUNT(orders_details_id.order_details_id) as order_count
FROM
    pizzas
        JOIN
    orders_details_id ON pizzas.pizza_id = orders_details_id.pizza_id
GROUP BY pizzas.size
ORDER BY order_count desc; 