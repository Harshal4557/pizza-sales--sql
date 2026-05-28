-- calculate the percentage cotribution  of each pizza type to total revenue
SELECT 
    pizza_types.category,
    ROUND(SUM(orders_details_id.quantity_id * pizzas.price) / (SELECT 
                    ROUND(SUM(orders_details_id.quantity_id * pizzas.price),
                                2) AS sales
                FROM
                    orders_details_id
                        JOIN
                    pizzas ON pizzas.pizza_id = orders_details_id.pizza_id) * 100,
            1) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    orders_details_id ON orders_details_id.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC; 