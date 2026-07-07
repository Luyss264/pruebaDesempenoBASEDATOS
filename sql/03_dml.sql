-- Ejemplos de INSERT, UPDATE y DELETE.

-- Insertar un cliente y su pedido
INSERT INTO eco_client (client_name) VALUES ('Food Star');

INSERT INTO eco_order (order_code, client_id, city_id, center_id, order_date)
VALUES (
    'O1021',
    (SELECT client_id FROM eco_client WHERE client_name = 'Food Star'),
    (SELECT city_id FROM eco_city WHERE city_name   = 'Bogota'),
    (SELECT center_id FROM eco_distribution_center WHERE center_name = 'Center North'),
    '2026-05-20'
);

INSERT INTO eco_order_detail (order_id, product_id, quantity)
VALUES (
    (SELECT order_id FROM eco_order WHERE order_code   = 'O1021'),
    (SELECT product_id FROM eco_product WHERE product_name = 'Apple Gala'),
    7
);

-- Actualizar un centro de distribucion
UPDATE eco_distribution_center
SET center_name = 'South Hub - Cali'
WHERE center_name = 'South Hub';

-- Insertar y borrar un producto sin pedidos
INSERT INTO eco_product (product_name, unit_price, category_id)
VALUES (
    'Papaya',
    1.00,
    (SELECT category_id FROM eco_category WHERE category_name = 'Fruits')
);

DELETE FROM eco_product WHERE product_name = 'Papaya';

