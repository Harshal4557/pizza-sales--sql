-- determine the top 3 most ordered pizzas type based on revenue
SELECT 
    pizza_types.name,
    SUM(orders_details_id.quantity_id * pizzas.price) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    orders_details_id ON orders_details_id.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3; 