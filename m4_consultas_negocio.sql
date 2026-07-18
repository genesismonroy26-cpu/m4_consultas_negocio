-- ============================================
-- M4 - CONSULTAS DE NEGOCIO
-- Base de datos: Ventas_Tech_DB
-- ============================================

-- CONSULTA 1
-- Resumen ejecutivo mensual

SELECT
    EXTRACT(MONTH FROM fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY EXTRACT(MONTH FROM fecha_venta)
ORDER BY mes;


-- CONSULTA 2
-- Top 5 productos por facturación

SELECT
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;




-- CONSULTA 3
-- Clientes recurrentes

SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;


-- CONSULTA 4
-- Meses por encima o por debajo del promedio

WITH ventas_por_mes AS
(
    SELECT
        EXTRACT(MONTH FROM fecha_venta) AS mes,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY EXTRACT(MONTH FROM fecha_venta)
)

SELECT
    mes,
    total_facturado,
    CASE
        WHEN total_facturado >
             (SELECT AVG(total_facturado) FROM ventas_por_mes)
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion
FROM ventas_por_mes
ORDER BY mes;


-- ============================================
-- HALLAZGOS
-- ============================================

-- 1. Todas las ventas registradas pertenecen al mes de marzo de 2024.

-- 2. Se identifican clientes recurrentes, ya que algunos realizaron más de un pedido durante el período.

-- 3. El ranking de productos permite identificar cuáles generan la mayor facturación y cuáles concentran más unidades vendidas.