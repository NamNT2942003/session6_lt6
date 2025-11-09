DROP SCHEMA IF EXISTS lt6 CASCADE;
CREATE SCHEMA lt6;
SET search_path TO lt6;

CREATE TABLE Orders (
                        id SERIAL PRIMARY KEY,
                        customer_id INT,
                        order_date DATE,
                        total_amount NUMERIC(10,2)
);

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
    (1, '2025-11-01', 250.00),
    (2, '2025-11-03', 89.50),
    (1, '2025-11-05', 120.00),
    (3, '2025-11-06', 450.75),
    (2, '2025-11-08', 30.00);

SELECT sum(o.total_amount) as total_revenue,
       count(o.id) as total_orders,
       avg(o.total_amount) as average_order_value
FROM Orders o;

SELECT
    EXTRACT(YEAR FROM o.order_date) AS nam,
    SUM(o.total_amount) AS doanh_thu_nam
FROM
    Orders o
GROUP BY
    nam;

SELECT
    EXTRACT(YEAR FROM o.order_date) AS nam,
    SUM(o.total_amount) AS doanh_thu_nam
FROM
    Orders o
GROUP BY
    nam
HAVING SUM(o.total_amount) > 50000000;

SELECT * FROM Orders o
ORDER BY o.total_amount LIMIT 5

