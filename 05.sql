-- list the top 5 most ordered pizzas along with their quantity; 
SELECT 
    pizza_types.name,
    SUM(orders_details_id.quantity_id) AS quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    orders_details_id ON orders_details_id.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;
