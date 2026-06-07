-- Trước khi tạo index
drop index if exists idx_category_id;
drop index if exists idx_price;

explain analyze 
select * from products 
where category_id = 25
order by price;
/*
 * Parallel Seq Scan
 * Rows Removed by Filter: 326570
 * Execution Time: 51.659 ms
 * */

-- Tạo Clustered Index trên cột category_id
create index idx_category_id on products (category_id);
cluster products using idx_category_id;

-- Tạo Non-clustered Index trên cột price
create index idx_price on products using btree (price);

-- Sau khi tạo index
explain analyze 
select * from products 
where category_id = 25
order by price;
/*
 * Bitmap Heap Scan
 * Rows Removed by Filter: 326570
 * Execution Time: 7.365 ms
 * */

-- composite index 
drop index if exists idx_category_id;
drop index if exists idx_price;

create index idx_category_price on products using btree (category_id, price);

explain analyze 
select * from products 
where category_id = 25
order by price;

