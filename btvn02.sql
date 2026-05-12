USE rikkeiclinicdb;

DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN

    DECLARE v_error INT DEFAULT 0;
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
	SET v_error = 1;

    START TRANSACTION;

        UPDATE Beds
		SET patient_id = NULL
		WHERE patient_id = p_patient_id;

        UPDATE Beds
		SET patient_id = p_patient_id
		WHERE bed_id = p_new_bed_id;

		IF v_error = 1 THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Lỗi: Chuyển giường thất bại, hệ thống đã hoàn tác toàn bộ thay đổi';
		ELSE
        COMMIT;
        SELECT 'Thành công: Bệnh nhân đã được chuyển giường' AS thong_bao;
		END IF;

END //
DELIMITER ;