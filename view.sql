select * from products
where category='Fitness';

CREATE VIEW fitness_items AS
SELECT product_id, name, price, stock_quantity
FROM products
WHERE category = 'Fitness';

select * from fitness_items;

CREATE VIEW low_stock AS
SELECT name, category, stock_quantity
FROM products
WHERE stock_quantity < 30;

select * from low_stock;


