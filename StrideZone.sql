select * from transactions;
select * from stores;

select
right(t.store_id,3) as store_id,
city,upper(state) as state,
region,store_type,
t.order_datetime,t.product_name,t.brand,
t.category,t.gender,t.size,
abs(t.quantity) as quantity,
t.unit_price,
t.discount_pct,t.payment_method,t.order_status,t.channel
from stores s 
join transactions t 
on t.store_id=s.store_id;