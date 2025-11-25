SET SERVEROUTPUT ON;

DECLARE
BEGIN
    ---------------------------------------------------------
    -- INSERTAR USUARIOS (Ec_Usuario)
    ---------------------------------------------------------
    INSERT INTO Ec_Usuario (
        id_usuario,
        nombre_completo,
        correo,
        contraseña_hash,
        telefono,
        documento,
        fecha_nacimiento,
        fecha_creacion,
        fecha_actualizacion,
        estado
    ) VALUES (
        1, 'Carlos Pérez', 'carlos.perez@example.com',
        'HASH_CARLOS_123', '3001112233', '10000001',
        TO_DATE('1990-05-10','YYYY-MM-DD'),
        SYSTIMESTAMP, SYSTIMESTAMP, 'ACTIVO'
    );

    INSERT INTO Ec_Usuario (
        id_usuario,
        nombre_completo,
        correo,
        contraseña_hash,
        telefono,
        documento,
        fecha_nacimiento,
        fecha_creacion,
        fecha_actualizacion,
        estado
    ) VALUES (
        2, 'Ana Gómez', 'ana.gomez@example.com',
        'HASH_ANA_123', '3002223344', '10000002',
        TO_DATE('1995-08-20','YYYY-MM-DD'),
        SYSTIMESTAMP, SYSTIMESTAMP, 'ACTIVO'
    );

    INSERT INTO Ec_Usuario (
        id_usuario,
        nombre_completo,
        correo,
        contraseña_hash,
        telefono,
        documento,
        fecha_nacimiento,
        fecha_creacion,
        fecha_actualizacion,
        estado
    ) VALUES (
        3, 'Juan Rodríguez', 'juan.rodriguez@example.com',
        'HASH_JUAN_123', '3003334455', '10000003',
        TO_DATE('1988-03-15','YYYY-MM-DD'),
        SYSTIMESTAMP, SYSTIMESTAMP, 'ACTIVO'
    );

    INSERT INTO Ec_Usuario (
        id_usuario,
        nombre_completo,
        correo,
        contraseña_hash,
        telefono,
        documento,
        fecha_nacimiento,
        fecha_creacion,
        fecha_actualizacion,
        estado
    ) VALUES (
        4, 'Sofía Delgado', 'sofia.delgado@example.com',
        'HASH_SOFIA_123', '3004445566', '10000004',
        TO_DATE('1998-11-02','YYYY-MM-DD'),
        SYSTIMESTAMP, SYSTIMESTAMP, 'ACTIVO'
    );

    INSERT INTO Ec_Usuario (
        id_usuario,
        nombre_completo,
        correo,
        contraseña_hash,
        telefono,
        documento,
        fecha_nacimiento,
        fecha_creacion,
        fecha_actualizacion,
        estado
    ) VALUES (
        5, 'Michael Torres', 'michael.torres@example.com',
        'HASH_MICHAEL_123', '3005556677', '10000005',
        TO_DATE('1992-07-25','YYYY-MM-DD'),
        SYSTIMESTAMP, SYSTIMESTAMP, 'ACTIVO'
    );

    ---------------------------------------------------------
    -- INSERTAR DIRECCIONES (Ec_DireccionUsuario)
    ---------------------------------------------------------
    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        1, 1, 'Carlos Pérez', '3001112233',
        'Colombia', 'Valle del Cauca', 'Cali',
        'Calle 10 #20-30', '760001', 'Frente al supermercado'
    );

    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        2, 1, 'Carlos Pérez (Oficina)', '3001112233',
        'Colombia', 'Valle del Cauca', 'Cali',
        'Av. Siempre Viva 123', '760002', 'Edificio Torre Empresarial, piso 5'
    );

    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        3, 2, 'Ana Gómez', '3002223344',
        'Colombia', 'Antioquia', 'Medellín',
        'Cra 50 #45-60', '050001', 'Cerca al parque principal'
    );

    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        4, 3, 'Juan Rodríguez', '3003334455',
        'Colombia', 'Cundinamarca', 'Bogotá',
        'Calle 72 #15-40', '110111', 'Edificio Torre Norte'
    );

    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        5, 4, 'Sofía Delgado', '3004445566',
        'Colombia', 'Valle del Cauca', 'Cali',
        'Cra 80 #12-45', '760003', 'Cerca al centro comercial'
    );

    INSERT INTO Ec_DireccionUsuario (
        id_direccion, id_usuario, nombre_receptor,
        telefono_receptor, pais, departamento, ciudad,
        direccion, codigo_postal, referencia
    ) VALUES (
        6, 5, 'Michael Torres', '3005556677',
        'Colombia', 'Santander', 'Bucaramanga',
        'Calle 30 #25-10', '680001', 'Casa esquinera de ladrillo'
    );

    ---------------------------------------------------------
    -- SI TODO SALE BIEN
    ---------------------------------------------------------
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Usuarios (1-5) y Direcciones (1-6) insertados correctamente desde PL/SQL.');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error en el bloque de usuarios/direcciones: ' || SQLERRM);
        ROLLBACK;
END;
/

------------------------------------------------------
-- POBLAR MODELO E-COMMERCE COMPLETO (ORACLE APEX)
------------------------------------------------------

------------------------------------------------------
-- 1. USUARIOS Y DIRECCIONES
------------------------------------------------------

--Creados en PL

------------------------------------------------------
-- 2. VENDEDORES Y CUENTAS BANCARIAS
------------------------------------------------------

INSERT INTO Ec_Vendedor
VALUES (
  1,
  1,  -- Carlos es vendedor
  'Tienda Don Carlos',
  '900123456-1',
  4.50,
  SYSTIMESTAMP
);

INSERT INTO Ec_Vendedor
VALUES (
  2,
  3,  -- Juan también es vendedor
  'Tecnología JR',
  '901987654-2',
  4.80,
  SYSTIMESTAMP
);

INSERT INTO Ec_CuentaBancariaVendedor
VALUES (
  1,
  1,
  'Bancolombia',
  '123-456-789'
);

INSERT INTO Ec_CuentaBancariaVendedor
VALUES (
  2,
  2,
  'Banco de Bogotá',
  '987-654-321'
);

------------------------------------------------------
-- 3. CATEGORÍAS Y PRODUCTOS
------------------------------------------------------

-- Categorías
INSERT INTO Ec_Categoria
VALUES (
  1,
  NULL,
  'Electrónica',
  'Dispositivos electrónicos en general'
);

INSERT INTO Ec_Categoria
VALUES (
  2,
  1,
  'Celulares',
  'Teléfonos móviles y smartphones'
);

INSERT INTO Ec_Categoria
VALUES (
  3,
  NULL,
  'Moda',
  'Ropa, calzado y accesorios'
);

INSERT INTO Ec_Categoria
VALUES (
  4,
  3,
  'Calzado deportivo',
  'Tenis y calzado para deporte'
);

-- Productos

INSERT INTO Ec_Producto
VALUES (
  1,
  'iPhone 14 Pro',
  'Apple',
  'Smartphone de gama alta con cámara avanzada.',
  'https://ejemplo.com/img/iphone14pro.jpg',
  SYSTIMESTAMP,
  'ACTIVO'
);

INSERT INTO Ec_Producto
VALUES (
  2,
  'Samsung Galaxy S23',
  'Samsung',
  'Smartphone de gama alta con excelente pantalla.',
  'https://ejemplo.com/img/galaxy_s23.jpg',
  SYSTIMESTAMP,
  'ACTIVO'
);

INSERT INTO Ec_Producto
VALUES (
  3,
  'Camiseta Deportiva',
  'EverFit',
  'Camiseta deportiva transpirable para entrenamiento.',
  'https://ejemplo.com/img/camiseta_deportiva.jpg',
  SYSTIMESTAMP,
  'ACTIVO'
);

INSERT INTO Ec_Producto
VALUES (
  4,
  'Tenis para Correr',
  'RunFast',
  'Tenis ligeros y cómodos para correr largas distancias.',
  'https://ejemplo.com/img/tenis_correr.jpg',
  SYSTIMESTAMP,
  'ACTIVO'
);

-- Imágenes adicionales

INSERT INTO Ec_ImagenProducto
VALUES (1, 1, 'https://ejemplo.com/img/iphone14pro_lateral.jpg');

INSERT INTO Ec_ImagenProducto
VALUES (2, 2, 'https://ejemplo.com/img/galaxy_s23_detalle.jpg');

INSERT INTO Ec_ImagenProducto
VALUES (3, 3, 'https://ejemplo.com/img/camiseta_deportiva_espalda.jpg');

INSERT INTO Ec_ImagenProducto
VALUES (4, 4, 'https://ejemplo.com/img/tenis_correr_lateral.jpg');

------------------------------------------------------
-- 4. ATRIBUTOS DE CATEGORÍA Y PRODUCTO
------------------------------------------------------

-- Atributos para Celulares (categoria 2)
INSERT INTO Ec_AtributoCategoria
VALUES (1, 2, 'RAM');

INSERT INTO Ec_AtributoCategoria
VALUES (2, 2, 'Almacenamiento');

INSERT INTO Ec_AtributoCategoria
VALUES (3, 2, 'Color');

-- Atributos para Moda (categoria 3)
INSERT INTO Ec_AtributoCategoria
VALUES (4, 3, 'Talla');

INSERT INTO Ec_AtributoCategoria
VALUES (5, 3, 'Material');

-- Atributos para Calzado (categoria 4)
INSERT INTO Ec_AtributoCategoria
VALUES (6, 4, 'Talla');

INSERT INTO Ec_AtributoCategoria
VALUES (7, 4, 'Color');

-- Atributos de productos

-- iPhone 14 Pro
INSERT INTO Ec_AtributoProducto
VALUES (1, 1, 1, 'RAM', '6 GB');

INSERT INTO Ec_AtributoProducto
VALUES (2, 1, 2, 'Almacenamiento', '256 GB');

INSERT INTO Ec_AtributoProducto
VALUES (3, 1, 3, 'Color', 'Morado');

-- Samsung Galaxy S23
INSERT INTO Ec_AtributoProducto
VALUES (4, 2, 1, 'RAM', '8 GB');

INSERT INTO Ec_AtributoProducto
VALUES (5, 2, 2, 'Almacenamiento', '256 GB');

INSERT INTO Ec_AtributoProducto
VALUES (6, 2, 3, 'Color', 'Negro');

-- Camiseta Deportiva
INSERT INTO Ec_AtributoProducto
VALUES (7, 3, 4, 'Talla', 'M');

INSERT INTO Ec_AtributoProducto
VALUES (8, 3, 5, 'Material', 'Poliéster');

-- Tenis para Correr
INSERT INTO Ec_AtributoProducto
VALUES (9, 4, 6, 'Talla', '42');

INSERT INTO Ec_AtributoProducto
VALUES (10, 4, 7, 'Color', 'Azul');

------------------------------------------------------
-- 5. PRODUCTO VENDEDOR + INVENTARIO
------------------------------------------------------

-- Combinaciones producto-vendedor
INSERT INTO Ec_ProductoVendedor
VALUES (
  1,
  1,      -- Vendedor Carlos
  1,      -- iPhone 14 Pro
  4500000,
  10,
  'ACTIVO'
);

INSERT INTO Ec_ProductoVendedor
VALUES (
  2,
  1,      -- Vendedor Carlos
  3,      -- Camiseta Deportiva
  60000,
  30,
  'ACTIVO'
);

INSERT INTO Ec_ProductoVendedor
VALUES (
  3,
  2,      -- Vendedor Juan
  2,      -- Galaxy S23
  3800000,
  8,
  'ACTIVO'
);

INSERT INTO Ec_ProductoVendedor
VALUES (
  4,
  2,      -- Vendedor Juan
  1,      -- iPhone 14 Pro
  4400000,
  5,
  'ACTIVO'
);

INSERT INTO Ec_ProductoVendedor
VALUES (
  5,
  2,      -- Vendedor Juan
  4,      -- Tenis para Correr
  180000,
  20,
  'ACTIVO'
);

-- Inventario por producto_vendedor

INSERT INTO Ec_Inventario
VALUES (
  1,
  1,
  20,
  2,
  'Bodega principal - Estantería A1'
);

INSERT INTO Ec_Inventario
VALUES (
  2,
  2,
  50,
  5,
  'Bodega textil - Estantería C3'
);

INSERT INTO Ec_Inventario
VALUES (
  3,
  3,
  15,
  1,
  'Bodega electrónica - Estantería B1'
);

INSERT INTO Ec_Inventario
VALUES (
  4,
  4,
  10,
  0,
  'Bodega electrónica - Estantería B2'
);

INSERT INTO Ec_Inventario
VALUES (
  5,
  5,
  40,
  3,
  'Bodega calzado - Estantería D1'
);



------------------------------------------------------
-- 6. CARRITOS Y ITEMS
------------------------------------------------------

-- Carritos de usuarios

-- Carlos
INSERT INTO Ec_Carrito (id_carrito, id_usuario, fecha_creacion)
VALUES (1, 1, SYSTIMESTAMP);  

-- Ana
INSERT INTO Ec_Carrito (id_carrito, id_usuario, fecha_creacion)
VALUES (2, 2, SYSTIMESTAMP);  

-- Sofía
INSERT INTO Ec_Carrito (id_carrito, id_usuario, fecha_creacion)
VALUES (3, 4, SYSTIMESTAMP);  

-- Michael
INSERT INTO Ec_Carrito (id_carrito, id_usuario, fecha_creacion)
VALUES (4, 5, SYSTIMESTAMP);  

-- Carrito de Carlos: iPhone + 2 camisetas
INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (1, 1, 1, 1, 4500000);

INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (2, 1, 2, 2, 60000);

-- Carrito de Ana: Galaxy S23
INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (3, 2, 3, 1, 3800000);

-- Carrito de Sofía: Tenis
INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (4, 3, 5, 1, 180000);

-- Carrito de Michael: Camiseta + Tenis
INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (5, 4, 2, 1, 60000);

INSERT INTO Ec_CarritoItem (id_carrito_item, id_carrito, id_producto_vendedor, cantidad, precio_momento)
VALUES (6, 4, 5, 1, 180000);

------------------------------------------------------
-- 7. CUPONES
------------------------------------------------------

INSERT INTO Ec_Cupon
VALUES (
  1,
  'WELCOME10',
  'PORCENTAJE',
  10.00,
  TO_DATE('2026-12-31','YYYY-MM-DD')
);

INSERT INTO Ec_Cupon
VALUES (
  2,
  'DESCUENTO100K',
  'FIJO',
  100000,
  TO_DATE('2026-12-31','YYYY-MM-DD')
);

------------------------------------------------------
-- 8. ÓRDENES Y ORDEN ITEMS
------------------------------------------------------
-- Orden 1: Carlos (usa carrito 1 + cupón fijo)
-- Subtotal: 4.500.000 + (2 * 60.000) = 4.620.000
-- Envío: 15.000
-- Cupón DESCUENTO100K: -100.000
-- Total: 4.535.000

INSERT INTO Ec_Orden
VALUES (
  1,
  1,          -- Carlos
  1,          -- Dirección 1 (Cali casa)
  4535000,
  15000,
  'PAGADA',
  SYSTIMESTAMP
);

INSERT INTO Ec_OrdenItem
VALUES (
  1,
  1,
  1,          -- PV iPhone (Carlos)
  1,
  4500000,
  4500000
);

INSERT INTO Ec_OrdenItem
VALUES (
  2,
  1,
  2,          -- PV Camiseta (Carlos)
  2,
  60000,
  120000
);

-- Asociar Cupón a Orden 1
INSERT INTO Ec_CuponOrden
VALUES (
  1,
  1,
  2,
  100000
);

-- Orden 2: Ana (usa carrito 2 + cupón porcentaje)
-- Subtotal: 3.800.000
-- Envío: 20.000
-- Cupón WELCOME10: 10% sobre 3.800.000 = 380.000
-- Total: 3.800.000 - 380.000 + 20.000 = 3.440.000

INSERT INTO Ec_Orden
VALUES (
  2,
  2,          -- Ana
  3,          -- Dirección 3 (Medellín)
  3440000,
  20000,
  'PAGADA',
  SYSTIMESTAMP
);

INSERT INTO Ec_OrdenItem
VALUES (
  3,
  2,
  3,          -- PV Galaxy (Juan)
  1,
  3800000,
  3800000
);

INSERT INTO Ec_CuponOrden
VALUES (
  2,
  2,
  1,
  380000
);

-- Orden 3: Michael (usa carrito 4, sin cupón)
-- Productos: Camiseta (60.000) + Tenis (180.000)
-- Subtotal: 240.000
-- Envío: 12.000
-- Total: 252.000

INSERT INTO Ec_Orden
VALUES (
  3,
  5,          -- Michael
  6,          -- Dirección Bucaramanga
  252000,
  12000,
  'PAGADA',
  SYSTIMESTAMP
);

INSERT INTO Ec_OrdenItem
VALUES (
  4,
  3,
  2,          -- PV Camiseta (Carlos)
  1,
  60000,
  60000
);

INSERT INTO Ec_OrdenItem
VALUES (
  5,
  3,
  5,          -- PV Tenis (Juan)
  1,
  180000,
  180000
);

-- Orden 4: Sofía (carrito 3, pendiente de pago)
-- Tenis (180.000), envío 10.000, total 190.000

INSERT INTO Ec_Orden
VALUES (
  4,
  4,          -- Sofía
  5,          -- Dirección Cali
  190000,
  10000,
  'PENDIENTE_PAGO',
  SYSTIMESTAMP
);

INSERT INTO Ec_OrdenItem
VALUES (
  6,
  4,
  5,          -- PV Tenis (Juan)
  1,
  180000,
  180000
);

------------------------------------------------------
-- 9. PAGOS
------------------------------------------------------

INSERT INTO Ec_Pago
VALUES (
  1,
  1,                 -- Orden 1 (Carlos)
  4535000,
  'TARJETA_CREDITO',
  'APROBADO',
  'PAY-001-ORD-1',
  SYSTIMESTAMP
);

INSERT INTO Ec_Pago
VALUES (
  2,
  2,                 -- Orden 2 (Ana)
  3440000,
  'PSE',
  'APROBADO',
  'PAY-002-ORD-2',
  SYSTIMESTAMP
);

INSERT INTO Ec_Pago
VALUES (
  3,
  3,                 -- Orden 3 (Michael)
  252000,
  'TARJETA_DEBITO',
  'APROBADO',
  'PAY-003-ORD-3',
  SYSTIMESTAMP
);

INSERT INTO Ec_Pago
VALUES (
  4,
  4,                 -- Orden 4 (Sofía)
  190000,
  'PSE',
  'PENDIENTE',
  'PAY-004-ORD-4',
  SYSTIMESTAMP
);

------------------------------------------------------
-- 10. ENVÍOS Y EVENTOS DE ENVÍO
------------------------------------------------------

-- Envío para Orden 1 (Carlos)
INSERT INTO Ec_Envio
VALUES (
  1,
  1,
  'Servientrega',
  'GUIA-ORD1-0001',
  SYSTIMESTAMP + 3,
  'EN_TRANSITO',
  SYSTIMESTAMP - INTERVAL '1' DAY,
  NULL
);

-- Envío para Orden 2 (Ana) ya entregado
INSERT INTO Ec_Envio
VALUES (
  2,
  2,
  'Coordinadora',
  'GUIA-ORD2-0001',
  SYSTIMESTAMP - INTERVAL '1' DAY,
  'ENTREGADO',
  SYSTIMESTAMP - INTERVAL '3' DAY,
  SYSTIMESTAMP - INTERVAL '1' DAY
);

-- Envío para Orden 3 (Michael) en bodega
INSERT INTO Ec_Envio
VALUES (
  3,
  3,
  'Servientrega',
  'GUIA-ORD3-0001',
  SYSTIMESTAMP + 2,
  'EN_BODEGA',
  SYSTIMESTAMP,
  NULL
);

-- No envío para Orden 4 aún (pendiente de pago)

-- Eventos del Envío 1
INSERT INTO Ec_EventoEnvio
VALUES (
  1,
  1,
  'GENERADO',
  'Bodega central - Cali',
  SYSTIMESTAMP - INTERVAL '2' DAY
);

INSERT INTO Ec_EventoEnvio
VALUES (
  2,
  1,
  'EN_TRANSITO',
  'Centro de distribución Cali',
  SYSTIMESTAMP - INTERVAL '1' DAY
);

-- Eventos del Envío 2 (Ana)
INSERT INTO Ec_EventoEnvio
VALUES (
  3,
  2,
  'GENERADO',
  'Bodega Medellín',
  SYSTIMESTAMP - INTERVAL '4' DAY
);

INSERT INTO Ec_EventoEnvio
VALUES (
  4,
  2,
  'EN_REPARTO',
  'Medellín - Zona norte',
  SYSTIMESTAMP - INTERVAL '2' DAY
);

INSERT INTO Ec_EventoEnvio
VALUES (
  5,
  2,
  'ENTREGADO',
  'Medellín - Dirección del cliente',
  SYSTIMESTAMP - INTERVAL '1' DAY
);

-- Eventos del Envío 3 (Michael)
INSERT INTO Ec_EventoEnvio
VALUES (
  6,
  3,
  'GENERADO',
  'Bodega Bucaramanga',
  SYSTIMESTAMP - INTERVAL '1' DAY
);

INSERT INTO Ec_EventoEnvio
VALUES (
  7,
  3,
  'EN_BODEGA',
  'Centro de distribución Bucaramanga',
  SYSTIMESTAMP
);

------------------------------------------------------
-- 11. DEVOLUCIONES
------------------------------------------------------
-- Michael devuelve la Camiseta (OrdenItem 4)

INSERT INTO Ec_Devolucion
VALUES (
  1,
  4,         -- id_orden_item (camiseta de Michael)
  'El producto llegó en mal estado, la tela venía manchada.',
  'APROBADA',
  SYSTIMESTAMP
);

------------------------------------------------------
-- 12. RESEÑAS (COMPRA VERIFICADA, coherentes)
------------------------------------------------------
-- Carlos sobre iPhone (OrdenItem 1)
INSERT INTO Ec_Resena
VALUES (
  1,
  1,      -- Carlos
  1,      -- OrdenItem 1 (iPhone)
  5,
  'Excelente iPhone, el rendimiento y la cámara son brutales.',
  SYSTIMESTAMP
);

-- Carlos sobre Camisetas (OrdenItem 2)
INSERT INTO Ec_Resena
VALUES (
  2,
  1,      -- Carlos
  2,      -- OrdenItem 2 (Camisetas)
  4,
  'Las camisetas son cómodas y frescas, ideales para hacer deporte.',
  SYSTIMESTAMP
);

-- Ana sobre Galaxy S23 (OrdenItem 3)
INSERT INTO Ec_Resena
VALUES (
  3,
  2,      -- Ana
  3,      -- OrdenItem 3 (Galaxy S23)
  5,
  'Me encantó el Galaxy S23, la cámara es muy buena y la pantalla se ve increíble.',
  SYSTIMESTAMP
);

-- Michael sobre Camiseta (OrdenItem 4) – coherente con devolución
INSERT INTO Ec_Resena
VALUES (
  4,
  5,      -- Michael
  4,      -- OrdenItem 4 (Camiseta)
  2,
  'No me gustó la camiseta, llegó manchada y la calidad no era la que esperaba.',
  SYSTIMESTAMP
);

-- Michael sobre Tenis (OrdenItem 5)
INSERT INTO Ec_Resena
VALUES (
  5,
  5,      -- Michael
  5,      -- OrdenItem 5 (Tenis)
  4,
  'Los tenis son muy cómodos para correr, pero el color no era exactamente el que imaginaba.',
  SYSTIMESTAMP
);

------------------------------------------------------
-- 13. PLANTILLAS DE NOTIFICACIÓN Y NOTIFICACIONES
------------------------------------------------------

INSERT INTO Ec_PlantillaNotificacion
VALUES (
  1,
  'order_confirmation',
  'Tu pedido ha sido confirmado',
  'Hola {{nombre_usuario}}, tu orden {{id_orden}} ha sido confirmada.',
  'EMAIL',
  SYSTIMESTAMP,
  'ACTIVO'
);

INSERT INTO Ec_PlantillaNotificacion
VALUES (
  2,
  'order_shipped',
  'Tu pedido ha sido enviado',
  'Hola {{nombre_usuario}}, tu orden {{id_orden}} ha sido enviada con la guía {{numero_guia}}.',
  'EMAIL',
  SYSTIMESTAMP,
  'ACTIVO'
);

INSERT INTO Ec_PlantillaNotificacion
VALUES (
  3,
  'order_delivered',
  'Tu pedido ha sido entregado',
  'Hola {{nombre_usuario}}, tu orden {{id_orden}} ha sido entregada. ¡Califica tu experiencia!',
  'EMAIL',
  SYSTIMESTAMP,
  'ACTIVO'
);

-- Notificaciones enviadas

-- Carlos: confirmación + envío orden 1
INSERT INTO Ec_Notificacion
VALUES (
  1,
  1,          -- Carlos
  1,          -- order_confirmation
  SYSTIMESTAMP - INTERVAL '1' DAY,
  'ENVIADO'
);

INSERT INTO Ec_Notificacion
VALUES (
  2,
  1,          -- Carlos
  2,          -- order_shipped
  SYSTIMESTAMP,
  'ENVIADO'
);

-- Ana: confirmación + entregado orden 2
INSERT INTO Ec_Notificacion
VALUES (
  3,
  2,          -- Ana
  1,          -- order_confirmation
  SYSTIMESTAMP - INTERVAL '3' DAY,
  'ENVIADO'
);

INSERT INTO Ec_Notificacion
VALUES (
  4,
  2,          -- Ana
  3,          -- order_delivered
  SYSTIMESTAMP - INTERVAL '1' DAY,
  'ENVIADO'
);

-- Michael: confirmación orden 3
INSERT INTO Ec_Notificacion
VALUES (
  5,
  5,          -- Michael
  1,
  SYSTIMESTAMP,
  'ENVIADO'
);

------------------------------------------------------
-- 14. AUDITORÍA
------------------------------------------------------

INSERT INTO Ec_Auditoria
VALUES (
  1,
  1,                    -- Carlos
  'CREAR_ORDEN',
  'Orden',
  1,
  SYSTIMESTAMP - INTERVAL '2' MINUTE
);

INSERT INTO Ec_Auditoria
VALUES (
  2,
  1,                    -- Carlos
  'PAGAR_ORDEN',
  'Pago',
  1,
  SYSTIMESTAMP - INTERVAL '1' MINUTE
);

INSERT INTO Ec_Auditoria
VALUES (
  3,
  2,                    -- Ana
  'CREAR_ORDEN',
  'Orden',
  2,
  SYSTIMESTAMP - INTERVAL '3' MINUTE
);

INSERT INTO Ec_Auditoria
VALUES (
  4,
  2,                    -- Ana
  'PAGAR_ORDEN',
  'Pago',
  2,
  SYSTIMESTAMP - INTERVAL '2' MINUTE
);

INSERT INTO Ec_Auditoria
VALUES (
  5,
  5,                    -- Michael
  'CREAR_ORDEN',
  'Orden',
  3,
  SYSTIMESTAMP - INTERVAL '4' MINUTE
);

INSERT INTO Ec_Auditoria
VALUES (
  6,
  5,                    -- Michael
  'SOLICITAR_DEVOLUCION',
  'Devolucion',
  1,
  SYSTIMESTAMP - INTERVAL '1' MINUTE
);

------------------------------------------------------
-- 15. POLÍTICAS DE ENVÍO (TABLE-DRIVEN)
------------------------------------------------------

INSERT INTO Ec_PoliticaEnvio (codigo, descripcion, tipo_calculo, valor, pedido_minimo, estado)
VALUES ('ENVIO_GRATIS', 'Envío gratis para pedidos altos', 'GRATIS', 0, 300000, 'ACTIVO');

INSERT INTO Ec_PoliticaEnvio (codigo, descripcion, tipo_calculo, valor, pedido_minimo, estado)
VALUES ('ENVIO_FIJO', 'Envío fijo nacional', 'FIJO', 15000, 0, 'ACTIVO');

INSERT INTO Ec_PoliticaEnvio (codigo, descripcion, tipo_calculo, valor, pedido_minimo, estado)
VALUES ('ENVIO_PORC', 'Envío como porcentaje del total', 'PORCENTAJE', 5, 0, 'INACTIVO');

COMMIT;

