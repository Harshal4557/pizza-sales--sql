-- join relevant table to find the category-wise distrubution pizzas 
SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;