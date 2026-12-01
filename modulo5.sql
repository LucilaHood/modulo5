CREATE TABLE regiones (
    id_region SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_region INT REFERENCES regiones(id_region),
    id_producto INT REFERENCES productos(id_producto),
    monto DECIMAL(10,2) NOT NULL
);

INSERT INTO regiones (nombre) VALUES
('Norte'),
('Sur'),
('Este'),
('Oeste'),
('Centro');

INSERT INTO productos (nombre, precio) VALUES
('Notebook', 1200),
('Mouse', 25),
('Monitor', 300),
('Teclado', 80),
('Impresora', 200);

INSERT INTO ventas (id_region, id_producto, monto) VALUES
(1, 1, 2400),
(1, 3, 900),
(1, 5, 600),
(2, 2, 50),
(2, 4, 80),
(3, 3, 600),
(3, 5, 400),
(4, 2, 25),
(4, 4, 80),
(5, 1, 3600),
(5, 3, 1200),
(5, 5, 800);


WITH ventas_por_region as (
	SELECT r.nombre AS region,
	SUM(v.monto) AS totales_ventas
	FROM ventas v
	INNER JOIN regiones r
	ON v.id_region = r.id_region
	GROUP BY r.nombre
)

SELECT region, totales_ventas
FROM ventas_por_region
WHERE totales_ventas > (SELECT AVG(monto)
                      FROM ventas)
ORDER BY totales_ventas DESC;