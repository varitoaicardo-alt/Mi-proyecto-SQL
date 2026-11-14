---- CONSULTA 1 ----

 -- Total facturado --

 SELECT 
 MONTH (fecha_venta) AS Mes, 
 SUM (Cantidad * Precio_unitario) AS Venta_total
 FROM Ventas
 GROUP BY MONTH (Fecha_venta)
 
-- Cantidad de pedidos -- 

SELECT 
MONTH (fecha_venta) AS Mes,
SUM (Id_Ventas) AS total_pedidos
FROM Ventas
GROUP BY MONTH (fecha_venta)

-- Ticket promedio --

SELECT 
MONTH (Fecha_venta) AS Mes,
AVG (cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH (Fecha_venta)


--- CONSULTA 2 ---

-- Ranking de productos --

SELECT 
TOP 5
Id_producto, 
SUM (cantidad * precio_unitario) AS Total_facturado,
SUM (cantidad) AS Unidades_vendidas
FROM Ventas
GROUP BY Id_producto
ORDER BY Total_facturado DESC;


--- CONSULTA 3 ---

SELECT
Id_cliente,
SUM (Cantidad) AS Unidades_compradas,
SUM (cantidad * precio_unitario) AS Total_gastado 
FROM Ventas
GROUP BY Id_cliente
HAVING COUNT (*)  > 1; 


--- CONSULTA 4 ---

WITH Promedio_productos AS (
    SELECT
        Id_producto AS Producto,
        SUM(cantidad * precio_unitario) AS total_ventas_producto
    FROM Ventas
    GROUP BY Id_producto
)
SELECT
    Producto,
    total_ventas_producto,
    CASE
        WHEN total_ventas_producto > (
        SELECT AVG(total_ventas_producto) 
        FROM Promedio_productos)
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS Comparacion
FROM Promedio_productos
ORDER BY Producto;

-- De la consulta 4 podemos ver que el 66% de las ventas por productos, esta por debajo del promedio de facturacion del producto

-- El Id_cliente 1 representa el 40.9% del total facturado en el mes

-- Hubieron 55 pedidos en el mes con un ticket promedio de 644.40




