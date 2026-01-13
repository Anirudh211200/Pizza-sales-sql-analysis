-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.


select category,name,revenue
from
(select category,name,revenue,rank() over (partition by category order by revenue desc) as rn
from
(select pizza_types_clean_final.category, pizza_types_clean_final.name,
sum(orders_details.quantity*pizzas.price ) as revenue
from pizza_types_clean_final join pizzas 
on pizza_types_clean_final.pizza_type_id = pizzas.pizza_type_id 
join orders_details 
on orders_details.pizza_id = pizzas.pizza_id
group by pizza_types_clean_final.category, pizza_types_clean_final.name) as a) as b
where rn <= 3;