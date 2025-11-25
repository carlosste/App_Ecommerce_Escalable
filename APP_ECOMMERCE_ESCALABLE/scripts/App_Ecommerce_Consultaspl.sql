SET SERVEROUTPUT ON;

---------------------------------------------------------
-- REPORTE: Ventas por vendedor y comisión de la app
---------------------------------------------------------
DECLARE
    v_comision_app CONSTANT NUMBER := 0.10;  -- 10% para la app

    CURSOR c_ventas_vendedor IS
        SELECT
            v.id_vendedor,
            v.nombre_tienda,
            SUM(oi.subtotal) AS total_bruto   -- total vendido por vendedor
        FROM Ec_Orden o
        JOIN Ec_OrdenItem        oi ON oi.id_orden = o.id_orden          -- ítems de cada orden
        JOIN Ec_ProductoVendedor pv ON pv.id_producto_vendedor = oi.id_producto_vendedor -- qué vendedor vendió
        JOIN Ec_Vendedor         v ON v.id_vendedor = pv.id_vendedor     -- datos del vendedor
        WHERE o.estado = 'PAGADA'                                        -- solo ventas pagadas
        GROUP BY v.id_vendedor, v.nombre_tienda
        ORDER BY total_bruto DESC;

    v_rec c_ventas_vendedor%ROWTYPE;

    v_total_bruto_global      NUMBER := 0;
    v_total_vendedores_global NUMBER := 0;
    v_total_app_global        NUMBER := 0;

    v_monto_vendedor NUMBER;
    v_monto_app      NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== REPORTE DE VENTAS POR VENDEDOR =====');
    DBMS_OUTPUT.PUT_LINE('Comisión APP: ' || (v_comision_app * 100) || '%');
    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');

    OPEN c_ventas_vendedor;
    LOOP
        FETCH c_ventas_vendedor INTO v_rec;
        EXIT WHEN c_ventas_vendedor%NOTFOUND;

        v_monto_app      := v_rec.total_bruto * v_comision_app;
        v_monto_vendedor := v_rec.total_bruto - v_monto_app;

        v_total_bruto_global      := v_total_bruto_global + v_rec.total_bruto;
        v_total_vendedores_global := v_total_vendedores_global + v_monto_vendedor;
        v_total_app_global        := v_total_app_global + v_monto_app;

        DBMS_OUTPUT.PUT_LINE(
              'Vendedor: ' || v_rec.nombre_tienda
           || ' | Total vendido: ' || v_rec.total_bruto
           || ' | Vendedor recibe: ' || v_monto_vendedor
           || ' | App gana: ' || v_monto_app
        );
    END LOOP;
    CLOSE c_ventas_vendedor;

    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('TOTAL GENERAL VENDIDO: '   || v_total_bruto_global);
    DBMS_OUTPUT.PUT_LINE('TOTAL PARA VENDEDORES: ' || v_total_vendedores_global);
    DBMS_OUTPUT.PUT_LINE('TOTAL PARA LA APP: '     || v_total_app_global);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de ventas por vendedor: ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Historial de órdenes de un usuario
---------------------------------------------------------
DECLARE
    v_id_usuario  NUMBER := 1;  -- cambiar para consultar otro usuario

    CURSOR c_ordenes_usuario IS
        SELECT
            o.id_orden,
            o.fecha_creacion,
            o.estado,
            o.total,
            o.costo_envio,
            (SELECT NVL(SUM(oi.cantidad),0)
             FROM Ec_OrdenItem oi
             WHERE oi.id_orden = o.id_orden) AS total_items
        FROM Ec_Orden o
        WHERE o.id_usuario = v_id_usuario
        ORDER BY o.fecha_creacion DESC;

    v_rec c_ordenes_usuario%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== HISTORIAL DE ÓRDENES DEL USUARIO ' || v_id_usuario || ' =====');

    OPEN c_ordenes_usuario;
    LOOP
        FETCH c_ordenes_usuario INTO v_rec;
        EXIT WHEN c_ordenes_usuario%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'Orden: ' || v_rec.id_orden
           || ' | Fecha: ' || TO_CHAR(v_rec.fecha_creacion, 'YYYY-MM-DD HH24:MI')
           || ' | Estado: ' || v_rec.estado
           || ' | Ítems: ' || v_rec.total_items
           || ' | Total: ' || v_rec.total
           || ' | Envío: ' || v_rec.costo_envio
        );
    END LOOP;
    CLOSE c_ordenes_usuario;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en historial de órdenes: ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Producto más vendido (por valor total)
---------------------------------------------------------
DECLARE
    v_top NUMBER := 10;  -- cuántos productos mostrar

    CURSOR c_top_productos IS
        SELECT *
        FROM (
            SELECT
                p.id_producto,
                p.titulo,
                SUM(oi.cantidad) AS unidades_vendidas,
                SUM(oi.subtotal) AS total_vendido
            FROM Ec_Orden o
            JOIN Ec_OrdenItem        oi ON oi.id_orden = o.id_orden
            JOIN Ec_ProductoVendedor pv ON pv.id_producto_vendedor = oi.id_producto_vendedor
            JOIN Ec_Producto         p  ON p.id_producto = pv.id_producto
            WHERE o.estado = 'PAGADA'
            GROUP BY p.id_producto, p.titulo
            ORDER BY total_vendido DESC                 -- ordena por dinero generado
        )
        WHERE ROWNUM <= v_top;

    v_rec c_top_productos%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== TOP ' || v_top || ' PRODUCTOS MÁS VENDIDOS (POR VALOR) =====');

    OPEN c_top_productos;
    LOOP
        FETCH c_top_productos INTO v_rec;
        EXIT WHEN c_top_productos%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'Producto ID: ' || v_rec.id_producto
           || ' | Título: ' || v_rec.titulo
           || ' | Unidades: ' || v_rec.unidades_vendidas
           || ' | Total vendido: ' || v_rec.total_vendido
        );
    END LOOP;
    CLOSE c_top_productos;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de productos más vendidos (por valor): ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Uso de cupones
---------------------------------------------------------
DECLARE
    CURSOR c_uso_cupones IS
        SELECT
            c.id_cupon,
            c.codigo,
            c.tipo_descuento,
            c.valor,
            COUNT(co.id_cupon_orden)          AS veces_usado,
            NVL(SUM(co.descuento_aplicado),0) AS total_descuento
        FROM Ec_Cupon c
        LEFT JOIN Ec_CuponOrden co ON co.id_cupon = c.id_cupon  -- cupones podrían no haberse usado
        GROUP BY c.id_cupon, c.codigo, c.tipo_descuento, c.valor
        ORDER BY veces_usado DESC;

    v_rec c_uso_cupones%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== USO DE CUPONES =====');

    OPEN c_uso_cupones;
    LOOP
        FETCH c_uso_cupones INTO v_rec;
        EXIT WHEN c_uso_cupones%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'Cupón: ' || v_rec.codigo
           || ' | Tipo: ' || v_rec.tipo_descuento
           || ' | Valor base: ' || v_rec.valor
           || ' | Veces usado: ' || v_rec.veces_usado
           || ' | Total descuento aplicado: ' || v_rec.total_descuento
        );
    END LOOP;
    CLOSE c_uso_cupones;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de uso de cupones: ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Calificación promedio por producto
---------------------------------------------------------
DECLARE
    CURSOR c_rating_productos IS
        SELECT
            p.id_producto,
            p.titulo,
            AVG(r.calificacion) AS calificacion_promedio,
            COUNT(r.id_resena)  AS cantidad_resenas
        FROM Ec_Resena r
        JOIN Ec_OrdenItem       oi ON oi.id_orden_item = r.id_orden_item     -- reseña ligada a compra real
        JOIN Ec_ProductoVendedor pv ON pv.id_producto_vendedor = oi.id_producto_vendedor
        JOIN Ec_Producto        p  ON p.id_producto = pv.id_producto
        GROUP BY p.id_producto, p.titulo
        ORDER BY calificacion_promedio DESC;

    v_rec c_rating_productos%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== CALIFICACIONES PROMEDIO POR PRODUCTO =====');

    OPEN c_rating_productos;
    LOOP
        FETCH c_rating_productos INTO v_rec;
        EXIT WHEN c_rating_productos%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'Producto ID: ' || v_rec.id_producto
           || ' | Título: ' || v_rec.titulo
           || ' | Calificación promedio: ' || TO_CHAR(v_rec.calificacion_promedio,'0.00')
           || ' | Nº reseñas: ' || v_rec.cantidad_resenas
        );
    END LOOP;
    CLOSE c_rating_productos;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de calificaciones: ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Estado de inventario por producto-vendedor
---------------------------------------------------------
DECLARE
    v_umbral_stock NUMBER := 5;  -- a partir de cuánto consideras stock bajo

    CURSOR c_stock IS
        SELECT
            i.id_inventario,
            pv.id_producto_vendedor,
            p.titulo,
            v.nombre_tienda,
            i.stock,
            i.stock_reservado,
            i.ubicacion_bodega,
            CASE 
                WHEN i.stock < v_umbral_stock THEN 'BAJO'
                ELSE 'OK'
            END AS estado_stock
        FROM Ec_Inventario i
        JOIN Ec_ProductoVendedor pv ON pv.id_producto_vendedor = i.id_producto_vendedor
        JOIN Ec_Producto         p  ON p.id_producto = pv.id_producto
        JOIN Ec_Vendedor         v  ON v.id_vendedor = pv.id_vendedor
        ORDER BY i.stock ASC;

    v_rec c_stock%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== ESTADO DE INVENTARIO (UMBRAL: ' || v_umbral_stock || ') =====');

    OPEN c_stock;
    LOOP
        FETCH c_stock INTO v_rec;
        EXIT WHEN c_stock%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'InvID: ' || v_rec.id_inventario
           || ' | ProdVendID: ' || v_rec.id_producto_vendedor
           || ' | Producto: ' || v_rec.titulo
           || ' | Vendedor: ' || v_rec.nombre_tienda
           || ' | Stock: ' || v_rec.stock
           || ' | Reservado: ' || v_rec.stock_reservado
           || ' | Bodega: ' || v_rec.ubicacion_bodega
           || ' | Estado: ' || v_rec.estado_stock
        );
    END LOOP;
    CLOSE c_stock;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de inventario: ' || SQLERRM);
END;
/
---------------------------------------------------------
-- REPORTE: Productos más vendidos (por unidades)
---------------------------------------------------------
DECLARE
    v_top NUMBER := 10;  -- cuántos productos mostrar

    CURSOR c_top_productos IS
        SELECT *
        FROM (
            SELECT
                p.id_producto,
                p.titulo,
                SUM(oi.cantidad) AS unidades_vendidas,   -- criterio principal: unidades
                SUM(oi.subtotal) AS total_vendido        -- criterio secundario: dinero
            FROM Ec_Orden o
            JOIN Ec_OrdenItem        oi ON oi.id_orden = o.id_orden
            JOIN Ec_ProductoVendedor pv ON pv.id_producto_vendedor = oi.id_producto_vendedor
            JOIN Ec_Producto         p  ON p.id_producto = pv.id_producto
            WHERE o.estado = 'PAGADA'
            GROUP BY p.id_producto, p.titulo
            ORDER BY unidades_vendidas DESC, total_vendido DESC
        )
        WHERE ROWNUM <= v_top;

    v_rec c_top_productos%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('===== TOP ' || v_top || ' PRODUCTOS MÁS VENDIDOS (POR UNIDADES) =====');

    OPEN c_top_productos;
    LOOP
        FETCH c_top_productos INTO v_rec;
        EXIT WHEN c_top_productos%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
              'Producto ID: ' || v_rec.id_producto
           || ' | Título: ' || v_rec.titulo
           || ' | Unidades vendidas: ' || v_rec.unidades_vendidas
           || ' | Total facturado: ' || v_rec.total_vendido
        );
    END LOOP;
    CLOSE c_top_productos;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en reporte de productos más vendidos (por unidades): ' || SQLERRM);
END;
/
