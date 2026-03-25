CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);
INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES
(1, 'Chuột không dây Logan', 2, 250000),
(1, 'Bàn phím cơ K2', 1, 1200000),
(1, 'Lót chuột cỡ lớn', 1, 150000),
(2, 'Laptop Dell XPS', 1, 35000000),
(2, 'Túi chống sốc', 1, 450000),
(2, 'Chuột Bluetooth', 1, 800000),
(3, 'Màn hình 24 inch', 2, 3200000),
(3, 'Cáp HDMI 2.0', 3, 120000),
(3, 'Giá đỡ màn hình', 1, 950000),
(3, 'Tai nghe Gaming', 1, 1500000);
--Yeu cau 1 + 2
CREATE OR REPLACE PROCEDURE calculate_order_total(order_id_input INT, OUT total NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN 
	SELECT SUM(quantity * unit_price)
	INTO total
	FROM order_detail
	WHERE order_id = order_id_input;
END;
$$;
--Yeu cau 3
CALL calculate_order_total (1, Null);
CALL calculate_order_total (2, Null);
CALL calculate_order_total (3, Null);