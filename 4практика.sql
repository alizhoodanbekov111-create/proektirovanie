use contact_lens_production;


CREATE OR REPLACE VIEW large_mixtures AS
SELECT title, quantity
FROM mixture
WHERE quantity > 300;


CREATE OR REPLACE VIEW mixture_view AS
SELECT r.title, r.quantity, d.number1
FROM raw_materials AS r
JOIN documentation AS d
ON r.id = d.raw_materials_id;


DROP FUNCTION IF EXISTS check_material_stock;
DELIMITER //

CREATE FUNCTION check_material_stock(q INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF q < 100 THEN
        RETURN 'Мало сырья';
    ELSE
        RETURN 'Запаса достаточно';
    END IF;
END//

DELIMITER ;



DROP PROCEDURE IF EXISTS show_mixtures;
DELIMITER //
CREATE PROCEDURE show_mixtures(IN min_quantity INT)
BEGIN
    SELECT title, quantity
    FROM mixture
    WHERE quantity > min_quantity;
END//
DELIMITER ;



DROP TRIGGER IF EXISTS check_quantity;
DELIMITER //
CREATE TRIGGER check_quantity
BEFORE INSERT ON raw_materials
FOR EACH ROW
BEGIN
    IF NEW.quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Количество должно быть больше нуля';
    END IF;
END//
DELIMITER ;