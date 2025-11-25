-- ============================================================
-- RESET DE DATOS DEL MODELO E-COMMERCE
-- Limpia TODAS las tablas preservando la estructura (no DROP)
-- Resetea estado de pruebas en Oracle APEX
-- ============================================================

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('=== INICIANDO RESET DEL ESQUEMA E-COMMERCE ===');
END;
/

------------------------------------------------------------
-- 1. TABLAS CON MAYOR DEPENDENCIA (DETALLE → PADRE)
------------------------------------------------------------

TRUNCATE TABLE Ec_EventoEnvio               CASCADE;
TRUNCATE TABLE Ec_Envio                     CASCADE;
TRUNCATE TABLE Ec_Pago                      CASCADE;

TRUNCATE TABLE Ec_Resena                    CASCADE;
TRUNCATE TABLE Ec_Devolucion                CASCADE;

TRUNCATE TABLE Ec_OrdenItem                 CASCADE;
TRUNCATE TABLE Ec_CuponOrden                CASCADE;
TRUNCATE TABLE Ec_Orden                     CASCADE;

TRUNCATE TABLE Ec_CarritoItem               CASCADE;
TRUNCATE TABLE Ec_Carrito                   CASCADE;
 
TRUNCATE TABLE Ec_Notificacion              CASCADE;
TRUNCATE TABLE Ec_PlantillaNotificacion     CASCADE;
TRUNCATE TABLE Ec_Auditoria                 CASCADE;

------------------------------------------------------------
-- 2. INVENTARIO, PRODUCTOS Y ATRIBUTOS
------------------------------------------------------------

TRUNCATE TABLE Ec_Inventario          CASCADE;
TRUNCATE TABLE Ec_ProductoVendedor     CASCADE;

TRUNCATE TABLE Ec_ImagenProducto       CASCADE;
TRUNCATE TABLE Ec_AtributoProducto     CASCADE;
TRUNCATE TABLE Ec_AtributoCategoria    CASCADE;

TRUNCATE TABLE Ec_Producto             CASCADE;
TRUNCATE TABLE Ec_Categoria            CASCADE;

------------------------------------------------------------
-- 3. VENTAS, CUPONES Y POLÍTICAS
------------------------------------------------------------

TRUNCATE TABLE Ec_Cupon                CASCADE;
TRUNCATE TABLE Ec_PoliticaEnvio        CASCADE;

------------------------------------------------------------
-- 4. VENDEDOR Y FINANZAS
------------------------------------------------------------

TRUNCATE TABLE Ec_CuentaBancariaVendedor   CASCADE;
TRUNCATE TABLE Ec_Vendedor                 CASCADE;

------------------------------------------------------------
-- 5. USUARIOS Y DATOS RELACIONADOS
------------------------------------------------------------

TRUNCATE TABLE Ec_DireccionUsuario     CASCADE;

-- Muy importante: historial siempre al final
TRUNCATE TABLE Ec_HistorialUsuario     CASCADE;

TRUNCATE TABLE Ec_Usuario              CASCADE;

------------------------------------------------------------
-- 6. CONFIRMACIÓN
------------------------------------------------------------

BEGIN
    DBMS_OUTPUT.PUT_LINE('=== RESET COMPLETADO EXITOSAMENTE ===');
END;
/
