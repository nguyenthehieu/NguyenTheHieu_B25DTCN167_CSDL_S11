-- Phân tích
-- Tái hiện lỗi nhập âm với item_id = 10:
-- CALL AddInventory(10, -500);
-- Giải thích ngắn:
-- Procedure hiện tại không kiểm tra p_quantity.
-- Khi truyền -500, câu lệnh: SET stock_quantity = stock_quantity + p_quantity thực chất trở thành stock_quantity - 500, nên tồn kho bị giảm.

DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //
DELIMITER ;