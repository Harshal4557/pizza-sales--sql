-- join  the neccesary table to find the total quantity of each pizzas category ordered 
SELECT 
    pizza_types.category, 
    SUM(orders_details_id.quantity_id) AS quantity
FROM pizza_types
JOIN pizzas 
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN orders_details_id
    ON orders_details_id.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;