CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);
INSERT INTO products (name, price, discount_percent) VALUES
('Laptop Dell XPS 13', 28990000, 15),
('Tai nghe Sony WH-1000XM5', 8990000, 60),      
('Chuột Logitech MX Master 3S', 2490000, 25),
('Điện thoại iPhone 16 Pro', 32990000, 8),
('Màn hình Samsung 27 inch', 6490000, 40),
('Bàn phím cơ Keychron K2', 1890000, 55),      
('Ổ cứng SSD Samsung 1TB', 2290000, 30),
('Loa Bluetooth JBL Flip 6', 3290000, 20),
('Máy in Canon LBP2900', 4590000, 12),
('Webcam Logitech C920', 1390000, 70);         

--Yeu cau 1
CREATE OR REPLACE PROCEDURE calculate_discount(p_id INT, OUT p_final_price NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE v_price NUMERIC;
		v_discount_percent INT;
BEGIN
SELECT price, discount_percent
INTO v_price , v_discount_percent
FROM products
WHERE p_id = id;
 IF NOT FOUND THEN
 RAISE EXCEPTION 'Không tìm thấy sản phẩm: %',p_id;
END IF;
p_final_price := v_price - (v_price * discount_percent / 100);
 IF v_discount_percent > 50 THEN
    p_final_price = v_price * 0.5;
END IF;
END;
$$;
--Yeu cau 2
CREATE OR REPLACE PROCEDURE calculate_discount(p_id INT, OUT p_final_price NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE v_price NUMERIC;
		v_discount_percent INT;
BEGIN
SELECT price, discount_percent
INTO v_price , v_discount_percent
FROM products
WHERE p_id = id;
 IF NOT FOUND THEN
 RAISE EXCEPTION 'Không tìm thấy sản phẩm: %',p_id;
END IF;
p_final_price := v_price - (v_price * v_discount_percent / 100);
 IF v_discount_percent > 50 THEN
    p_final_price = v_price * 0.5;
END IF;
UPDATE products
SET price = p_final_price
WHERE id = p_id;
END;
$$;
--Yeu cau 3
DO $$
DECLARE
    p_final_price NUMERIC;
BEGIN
    CALL calculate_discount(2, p_final_price);
    RAISE NOTICE 'Giá sau giảm của id = 2 là: % VND', p_final_price;
	SELECT p_final_price AS "Giá sau giảm";
END $$;


SELECT p_final_price AS "Giá sau giảm";