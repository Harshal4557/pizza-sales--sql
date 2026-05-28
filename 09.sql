-- group  the orders by date and calculate the average no of pizaas ordered per day

SELECT 
    ROUND(AVG(quantity), 0) as Avg_per_day
FROM
    (SELECT 
        orders.order_date,
            SUM(orders_details_id.quantity_id) AS quantity
    FROM
        orders
    JOIN orders_details_id ON orders.order_id = orders_details_id.order_id
    GROUP BY orders.order_date) AS order_q;