CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);
INSERT INTO inventory (product_name, quantity) VALUES
('iPhone 15 Pro Max', 5),        
('Samsung Galaxy S24', 12),
('MacBook Air M2', 8),
('Chuột Logitech G502', 50),     
('Bàn phím Akko 3068', 25),
('Tai nghe Sony WH-1000XM5', 3), 
('Lót chuột Razer', 100),
('Cáp sạc USB-C', 200),
('Màn hình Dell Ultrasharp', 7),
('Loa Marshall Emberton', 1);    
SELECT * FROM inventory;

--Yeu cau 1
CREATE OR REPLACE PROCEDURE check_stock (p_id INT, p_qty INT)
LANGUAGE plpgsql
AS $$
DECLARE 
v_inventory_qty INT;
BEGIN
SELECT quantity INTO v_inventory_qty
FROM inventory
WHERE p_id = product_id;
IF v_inventory_qty IS NULL THEN
RAISE NOTICE 'Không còn hàng';
ELSE 
RAISE NOTICE 'Còn hàng';
END IF;
END;
$$;
--b
CREATE OR REPLACE PROCEDURE check_stock(p_id INT, p_qty INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_inventory_qty INT;
BEGIN
    SELECT quantity INTO v_inventory_qty
    FROM inventory
    WHERE product_id = p_id;
IF v_inventory_qty IS NULL THEN
        RAISE EXCEPTION 'Sản phẩm ID % không tồn tại!', p_id;
END IF;
IF v_inventory_qty < p_qty THEN
RAISE EXCEPTION 'Không đủ hàng trong kho (Còn %, cần %)', v_inventory_qty, p_qty;
ELSE
RAISE NOTICE 'Còn hàng. Đủ điều kiện bán.';
END IF;
END;
$$;
--Yeu cau 3
CALL check_stock(1, 5);
CALL check_stock(1, 100);
