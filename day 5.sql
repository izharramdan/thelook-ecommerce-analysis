select
o.order_id,
o.status,
o.created_at,
u.first_name,
u.last_name
from bigquery-public-data.thelook_ecommerce.orders o
inner join bigquery-public-data.thelook_ecommerce.users u
on o.user_id = u.id
limit 5

-- latihan

select
order_id, first_name, last_name, status,
case
when status = 'Complete' then 'Selesai'
when status = 'Shipped' then 'Dalam Pengiriman'
when status = 'Processing' then 'Diproses'
when status = 'Cancelled' then 'Dibatalkan'
else 'Lainnya'
end as order_category
from bigquery-public-data.thelook_ecommerce.orders o
inner join bigquery-public-data.thelook_ecommerce.users u
on o.user_id = u.id
