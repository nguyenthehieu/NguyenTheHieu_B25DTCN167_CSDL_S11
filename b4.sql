DELIMITER //
CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id VARCHAR(20),
    IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(12,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Phải nhập ID hoặc Số điện thoại';

    ELSEIF p_patient_id IS NOT NULL THEN
        SELECT COUNT(*)
        INTO v_count
        FROM patients
        WHERE patient_id = p_patient_id;

        IF v_count = 0 THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SELECT total_debt
            INTO p_total_debt
            FROM patients
            WHERE patient_id = p_patient_id
            LIMIT 1;

            SET p_message = 'Tra cứu thành công';
        END IF;

    ELSE
        SELECT COUNT(*)
        INTO v_count
        FROM patients
        WHERE phone = p_phone;

        IF v_count = 0 THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SELECT total_debt
            INTO p_total_debt
            FROM patients
            WHERE phone = p_phone
            LIMIT 1;

            SET p_message = 'Tra cứu thành công';
        END IF;
    END IF;
END//
DELIMITER ;

CALL GetPatientDebt('BN001', NULL, @debt, @msg);
SELECT @debt AS total_debt, @msg AS message;

CALL GetPatientDebt(NULL, '0987654321', @debt, @msg);
SELECT @debt AS total_debt, @msg AS message;

CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt AS total_debt, @msg AS message;

CALL GetPatientDebt('BN999', NULL, @debt, @msg);
SELECT @debt AS total_debt, @msg AS message;