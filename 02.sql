-- Calculate the total revenue generated from pizza sales .
SELECT 
    ROUND(SUM(orders_details_id.quantity_id * pizzas.price),0	) AS sales
FROM
    orders_details_id
        JOIN
    pizzas ON pizzas.pizza_id = orders_details_id.pizza_id;	