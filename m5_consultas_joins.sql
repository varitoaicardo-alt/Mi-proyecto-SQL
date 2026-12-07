USE Ventas_tech_db

-- CONSULTA 1 --
-- Junta cada venta con su contexto (quien compro, que, donde y cuando)

SELECT
    v.Fecha_venta,
    c.id_cliente,
    p.Nombre_producto         AS producto,
    ca.Nombre_categoria AS categoria_producto,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta,
    t.Region
FROM ventas v
INNER JOIN clientes  c ON v.id_cliente  = c.id_cliente
INNER JOIN productos p ON v.id_producto = p.id_producto
INNER JOIN Territorios t ON c.Id_territorios = t.Id_territorios
INNER JOIN Categorias ca ON ca.Id_categoria = p.Id_categoria
ORDER BY v.Fecha_venta;

-- Hallazgo: Podemos ver que la categoria de producto '1' fue la que genero mayores ingresos.


-- CONSULTA 2 --
-- Sirve para identificar los clientes registrados que aun no realizaron ninguna compra.

SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v
    ON v.id_cliente = c.id_cliente
WHERE v.id_cliente IS NULL
ORDER BY c.fecha_registro;

-- Hallazgo: 0 filas, implica que todos los clientes realizaron compras. Para CRM significa que toda la base de datos de clientes ya tiene historial de compra con datos reales sobre que compro, cuando, donde y cuanto pago.


-- CONSULTA 3 --
-- Identificar productos sin ventas.

SELECT 
p.Nombre_producto,
c.Nombre_categoria AS Categoria,
p.Precio
FROM Productos p
LEFT JOIN Ventas v ON p.Id_producto = v.Id_producto
LEFT JOIN Categorias c ON c.Id_categoria = p.Id_categoria
WHERE v.Id_producto IS NULL

-- Hallazgo: 0 filas, implica que todos los productos tuvieron al menos una venta. Para el area de producto significa que el precio y el proceso de venta funcionan.


-- CONSULTA 4
-- Crear una columna que no exista para comparar resultados de dos grupos de ventas.

SELECT canal, SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Primera_semana' AS canal
    FROM ventas
    WHERE Fecha_venta >= '2024-03-01' AND Fecha_venta <= '2024-03-07'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Segunda_semana' AS canal
    FROM ventas
    WHERE Fecha_venta >= '2024-03-08' AND Fecha_venta <= '2024-03-15'
) AS consolidado
GROUP BY canal;

-- Hallazgo: La segunda semana se vendio un 15,5% mas que la primera semana.

-- NOTA: En este ultimo utilice el mismo codigo y respete el nombre "canal" pero compare ventas semanales porque no tenemos en la base de datos en ninguna tabla una columna que respalde ventas por canal.

