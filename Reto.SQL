DROP DATABASE IF EXISTS tienda_virtual;
CREATE DATABASE tienda_virtual;
USE tienda_virtual;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

INSERT INTO productos (nombre, precio) VALUES
('Teclado Mecánico', 85.50),
('Mouse Inalámbrico', 45.00),
('Monitor 24 pulgadas', 210.00),
('Auriculares', 65.75),
('Mousepad XL', 20.00);

DELIMITER $

CREATE PROCEDURE venderProducto(
    IN p_producto_id INT,
    INOUT p_beneficio_acumulado DECIMAL(10, 2)
)
BEGIN
    DECLARE v_precio DECIMAL(10, 2) DEFAULT 0.00;

    SELECT precio INTO v_precio
    FROM productos
    WHERE id = p_producto_id;

    SET p_beneficio_acumulado = p_beneficio_acumulado + v_precio;
END$

DELIMITER ;

SET @beneficioTotal = 0.00;

CALL venderProducto(1, @beneficioTotal);
CALL venderProducto(3, @beneficioTotal);

SELECT @beneficioTotal AS beneficioTotal;