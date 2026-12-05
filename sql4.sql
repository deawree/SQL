SELECT * FROM products;

SELECT name, price,
CASE
    WHEN price > 1000 THEN 'Expensive'
    WHEN price BETWEEN 500 AND 1000 THEN 'Moderate'
    ELSE 'Cheap'
END AS price_tag
FROM products;

ALTER TABLE products
ADD COLUMN price_tag TEXT;

UPDATE products
SET price_tag =
CASE
    WHEN price > 1000 THEN 'Expensive'
    WHEN price BETWEEN 500 AND 1000 THEN 'Moderate'
    ELSE 'Cheap'
END;







