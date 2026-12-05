CREATE TABLE products(
  product_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  sku_code CHAR(8) UNIQUE NOT NULL,
  price NUMERIC(10,2) CHECK (price > 0),
  stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
  is_available BOOLEAN DEFAULT TRUE,
  category TEXT NOT NULL,
  adden_on DATE DEFAULT CURRENT_DATE,
  last_update TIMESTAMP DEFAULT NOW()
);



INSERT INTO products (name, sku_code, price , stock_quantity, is_available, category)
VALUES
('Wireless Mouse', 'WM123456', 699.99, 50, TRUE, 'Electronics'),
('Bluetooth Speaker', 'BS234567', 1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand', 'LS345678', 799.50, 20, TRUE, 'Accessories'),
('USB-C Hub', 'UC456789', 1299.99, 15, TRUE, 'Accessories'),
('Notebook', 'NB567890', 99.99, 100, TRUE, 'Stationery'),
('Pen Set', 'PS678901', 199.00, 200, false, 'Stationery'),
('Coffee Mug', 'CM789012', 299.00, 75, TRUE, 'Home & Kitchen'),
('LED Desk Lamp', 'DL890123', 899.00, 40, TRUE, 'Home & Kitchen'),
('Yoga Mat', 'YM901234', 499.00, 25, TRUE, 'Fitness'),
('Water Bottle', 'WB012345', 349.00, 60, TRUE, 'Fitness');

select * from products;

select name,price from products;

select * from products where category ='Electronics';

select category from products group by category;

SELECT category, COUNT(*) FROM products
GROUP BY category
HAVING COUNT(*) > 1;

SELECT * FROM products ORDER BY price ASC;
SELECT * FROM products ORDER BY price DESC;
SELECT * FROM products ORDER BY name;

select * from products limit 3;

SELECT name AS Item_Name, price AS Item_Price FROM products;

SELECT DISTINCT category FROM products;

select * from products where category='Electronics';

select * from products where category!='Electronics';

select * from products where price<1000 and category='Electronics';

select * from products where price between 500 and 1000;

select * from products where category='Electronics' or category='fitness';

select * from products where  category in ('Electronics','Home & Kitchen','Fitness');

select * from products where sku_code like '%123%';

select * from products where sku_code like '_B%';

select * from products where  not  category='Electronics';

select count(product_id) from products;

select sum(price) from products;

select sum(price) from products where category='Electronics' or category ='Fitness' ;

select avg(price) from products;

select round(avg(price),2) from products;

select min(price) from products;
select max(price) from products;

SELECT name, price FROM products
WHERE price = (SELECT MIN(price) FROM products);

SELECT ROUND(AVG(price), 2)
FROM products
WHERE category IN ('Fitness', 'Home & Kitchen');

SELECT name, stock_quantity
FROM products
WHERE is_available = TRUE
  AND stock_quantity > 50
  AND price != 299.00;


SELECT category, MAX(price) AS max_price
FROM products
GROUP BY category;

SELECT DISTINCT UPPER(category) AS category_upper
FROM products
ORDER BY category_upper DESC;

SELECT upper(name) from products;

SELECT  length(sku_code) from products;

SELECT SUBSTRING('Brother in arms', 1, 7);

select upper(substring(sku_code,1,2)) from products;

select upper(substring(sku_code,1,2)) as sku_code_lower from products;

select left('brother arms',7);
select right('brother arms',4);

select concat(name,category) from products;

select concat(name,category) as product_category from products;
select concat(name,' ',category) as product_category from products;

select concat_ws(' ',category,name,sku_code) as product_category from products;

select trim('           brother       ');

select replace(sku_code,left(sku_code,2),'GG') from products;
















