--  Bước 1: Kiểm tra tính hợp lệ của tổng chi phí
--  Bước 2: Sử dụng cấu trúc điều kiện để phân loại mức hỗ trợ theo diện bệnh nhân
--  Bước 3: Tính toán số tiền cuối cùng và gán vào biến đầu ra p_amount_due
--  Bước 4: Trả về thông báo trạng thái tương ứng qua biến p_status_message

DELIMITER //
CREATE PROCEDURE CalculatePatientFee(
    IN  p_patient_type VARCHAR(10),
    IN  p_total_cost DECIMAL(18,2),
    OUT p_amount_due DECIMAL(18,2),
    OUT p_status_message VARCHAR(100)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_amount_due = 0;
        SET p_status_message = 'Error: Invalid cost amount';

    ELSEIF p_patient_type = 'BHYT' THEN
        SET p_amount_due = p_total_cost * 0.20;
        SET p_status_message = 'Calculation completed';

    ELSEIF p_patient_type = 'VIP' THEN
        SET p_amount_due = p_total_cost * 0.90;
        SET p_status_message = 'Calculation completed';

    ELSEIF p_patient_type = 'THUONG' THEN
        SET p_amount_due = p_total_cost;
        SET p_status_message = 'Calculation completed';

    ELSE
        SET p_amount_due = p_total_cost;
        SET p_status_message = 'Warning: Unknown patient type, charged 100%';
    END IF;

END //

DELIMITER ;