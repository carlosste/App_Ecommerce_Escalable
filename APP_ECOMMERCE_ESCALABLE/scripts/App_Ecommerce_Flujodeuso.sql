--Usuario 

DECLARE
    v_id_usuario    Ec_Usuario.id_usuario%TYPE;
BEGIN
    -- Crear usuario demo (si no existe)
    BEGIN
        SELECT id_usuario
        INTO v_id_usuario
        FROM Ec_Usuario
        WHERE correo = 'demo.script@example.com';

        DBMS_OUTPUT.PUT_LINE('Usuario ya existe. ID = ' || v_id_usuario);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            -- Si no existe, crear el usuario
            SELECT NVL(MAX(id_usuario),0) + 1
            INTO v_id_usuario
            FROM Ec_Usuario;

            INSERT INTO Ec_Usuario (
                id_usuario, nombre_completo, correo, contraseña_hash,
                telefono, documento, fecha_nacimiento,
                fecha_creacion, fecha_actualizacion, estado
            ) VALUES (
                v_id_usuario,
                'Usuario Demo Script',
                'demo.script@example.com',
                'HASH_DEMO',
                '3000000000',
                '123456789',
                DATE '1995-01-01',
                SYSTIMESTAMP,
                SYSTIMESTAMP,
                'ACTIVO'
            );

            DBMS_OUTPUT.PUT_LINE('Usuario creado. ID = ' || v_id_usuario);
    END;
END;
/

--Direccion

DECLARE
    v_id_usuario    Ec_Usuario.id_usuario%TYPE;
    v_id_direccion  Ec_DireccionUsuario.id_direccion%TYPE;
BEGIN
    -- Asignar el ID del usuario a la variable
    -- Asegúrate de que este correo sea válido y que el usuario exista en la base de datos
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';  -- Asegúrate de que el correo esté correcto

    -- Crear dirección si no tiene
    BEGIN
        SELECT MIN(id_direccion)
        INTO v_id_direccion
        FROM Ec_DireccionUsuario
        WHERE id_usuario = v_id_usuario;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_direccion := NULL;
    END;

    IF v_id_direccion IS NULL THEN
        -- Asignar un nuevo ID para la dirección
        SELECT NVL(MAX(id_direccion),0) + 1
        INTO v_id_direccion
        FROM Ec_DireccionUsuario;

        -- Insertar la nueva dirección con el id_usuario ya asignado
        INSERT INTO Ec_DireccionUsuario (
            id_direccion, id_usuario, nombre_receptor, telefono_receptor,
            pais, departamento, ciudad, direccion, codigo_postal, referencia
        ) VALUES (
            v_id_direccion,
            v_id_usuario,  -- Se asegura que el ID del usuario esté asignado
            'Usuario Demo Script',
            '3000000000',
            'Colombia',
            'Valle del Cauca',
            'Cali',
            'Calle 1 #2-3',
            '760001',
            'Casa esquinera'
        );

        DBMS_OUTPUT.PUT_LINE('Dirección creada. ID = ' || v_id_direccion);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Dirección ya existía. ID = ' || v_id_direccion);
    END IF;
END;
/



--Guardar en historial
DECLARE
    v_id_usuario    Ec_Usuario.id_usuario%TYPE;
BEGIN
    
    v_id_usuario := 1;  --  id usuario a guardar

    -- Guardado inicial en historial
    INSERT INTO Ec_HistorialUsuario (
        id_usuario, nombre_completo, correo, telefono, documento,
        estado, fecha_nacimiento, fecha_creacion, fecha_actualizacion,
        tipo_cambio, fecha_cambio
    )
    SELECT
        u.id_usuario, u.nombre_completo, u.correo, u.telefono, u.documento,
        u.estado, u.fecha_nacimiento, u.fecha_creacion, u.fecha_actualizacion,
        'INSERT', SYSTIMESTAMP
    FROM Ec_Usuario u
    WHERE u.id_usuario = v_id_usuario;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Guardado inicial en historial.');
END;
/


-- Vendedor + Cuenta bancaria

DECLARE
    v_id_usuario      Ec_Usuario.id_usuario%TYPE;
    v_id_vendedor     Ec_Vendedor.id_vendedor%TYPE;
    v_id_cuenta       Ec_CuentaBancariaVendedor.id_cuenta_bancaria%TYPE;
    v_banco           Ec_CuentaBancariaVendedor.banco%TYPE; 
BEGIN
    -- Buscar usuario demo
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';

    -- Crear vendedor si no existe
    BEGIN
        SELECT id_vendedor
        INTO v_id_vendedor
        FROM Ec_Vendedor
        WHERE id_usuario = v_id_usuario;

        DBMS_OUTPUT.PUT_LINE('Vendedor ya existe. ID = ' || v_id_vendedor);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            SELECT NVL(MAX(id_vendedor),0) + 1
            INTO v_id_vendedor
            FROM Ec_Vendedor;

            INSERT INTO Ec_Vendedor (
                id_vendedor, id_usuario, nombre_tienda, nit_rut,
                calificacion, fecha_creacion
            ) VALUES (
                v_id_vendedor,
                v_id_usuario,
                'Tienda Demo',
                '900000000-1',
                4.50,
                SYSTIMESTAMP
            );

            DBMS_OUTPUT.PUT_LINE('Vendedor creado. ID = ' || v_id_vendedor);
    END;

    -- Crear cuenta bancaria
    SELECT NVL(MAX(id_cuenta_bancaria),0) + 1
    INTO v_id_cuenta
    FROM Ec_CuentaBancariaVendedor;

    INSERT INTO Ec_CuentaBancariaVendedor (
        id_cuenta_bancaria, id_vendedor, banco, numero_cuenta
    ) VALUES (
        v_id_cuenta,
        v_id_vendedor,
        'Bancolombia',
        '000-123456-7'
    );

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Cuenta bancaria creada para el vendedor.' );

    SELECT id_cuenta_bancaria, banco 
    INTO v_id_cuenta, v_banco
    FROM Ec_CuentaBancariaVendedor
    WHERE banco = 'Bancolombia' AND id_vendedor = v_id_vendedor;

    DBMS_OUTPUT.PUT_LINE('Cuenta Bancaria creada:');
    DBMS_OUTPUT.PUT_LINE('ID Cuenta: ' || v_id_cuenta || ', Banco: ' || v_banco);
END;
/



-- Categoría + AtributoCategoría + Producto + Imagen + AtributoProducto

DECLARE
    v_id_categoria    Ec_Categoria.id_categoria%TYPE;
    v_id_atr_cat      Ec_AtributoCategoria.id_atributo_categoria%TYPE;
    v_id_producto     Ec_Producto.id_producto%TYPE;
    v_id_img          Ec_ImagenProducto.id_imagen_producto%TYPE;
    v_id_atr_prod     Ec_AtributoProducto.id_atributo_producto%TYPE;
BEGIN
    -- Categoría
    SELECT NVL(MAX(id_categoria),0) + 1
    INTO v_id_categoria
    FROM Ec_Categoria;

    INSERT INTO Ec_Categoria (
        id_categoria, id_categoria_padre, nombre, descripcion
    ) VALUES (
        v_id_categoria,
        NULL,
        'Tecnología DEMO',
        'Categoría demo para productos tecnológicos'
    );

    -- Atributo de categoría
    SELECT NVL(MAX(id_atributo_categoria),0) + 1
    INTO v_id_atr_cat
    FROM Ec_AtributoCategoria;

    INSERT INTO Ec_AtributoCategoria (
        id_atributo_categoria, id_categoria, nombre_atributo
    ) VALUES (
        v_id_atr_cat,
        v_id_categoria,
        'Color'
    );

    -- Producto
    SELECT NVL(MAX(id_producto),0) + 1
    INTO v_id_producto
    FROM Ec_Producto;

    INSERT INTO Ec_Producto (
        id_producto, titulo, marca, descripcion,
        imagen_principal, fecha_creacion, estado
    ) VALUES (
        v_id_producto,
        'Audífonos Inalámbricos Demo',
        'DemoBrand',
        'Audífonos Bluetooth con cancelación de ruido.',
        'https://demo.com/img/audifonos.jpg',
        SYSTIMESTAMP,
        'ACTIVO'
    );

    -- Imagen extra
    SELECT NVL(MAX(id_imagen_producto),0) + 1
    INTO v_id_img
    FROM Ec_ImagenProducto;

    INSERT INTO Ec_ImagenProducto (
        id_imagen_producto, id_producto, url
    ) VALUES (
        v_id_img,
        v_id_producto,
        'https://demo.com/img/audifonos_lateral.jpg'
    );

    -- Atributo de producto
    SELECT NVL(MAX(id_atributo_producto),0) + 1
    INTO v_id_atr_prod
    FROM Ec_AtributoProducto;

    INSERT INTO Ec_AtributoProducto (
        id_atributo_producto, id_producto, id_atributo_categoria,
        nombre_atributo, valor_atributo
    ) VALUES (
        v_id_atr_prod,
        v_id_producto,
        v_id_atr_cat,
        'Color',
        'Negro'
    );

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Producto y atributos creados con éxito.' );
END;
/



--ProductoVendedor + inventario

DECLARE
    v_id_vendedor     Ec_Vendedor.id_vendedor%TYPE;
    v_id_producto     Ec_Producto.id_producto%TYPE;
    v_id_prod_vend    Ec_ProductoVendedor.id_producto_vendedor%TYPE;
    v_id_inventario   Ec_Inventario.id_inventario%TYPE;
BEGIN
    -- Buscar vendedor demo
    SELECT id_vendedor
    INTO v_id_vendedor
    FROM Ec_Vendedor
    WHERE nombre_tienda = 'Tienda Demo';

    DBMS_OUTPUT.PUT_LINE('Vendedor encontrado. Vendedor ID = ' || v_id_vendedor);

    -- Buscar producto demo
    SELECT id_producto
    INTO v_id_producto
    FROM Ec_Producto
    WHERE titulo = 'Audífonos Inalámbricos Demo';

    DBMS_OUTPUT.PUT_LINE('Producto encontrado. Producto ID = ' || v_id_producto);

    -- Crear oferta ProductoVendedor
    SELECT NVL(MAX(id_producto_vendedor),0) + 1
    INTO v_id_prod_vend
    FROM Ec_ProductoVendedor;

    INSERT INTO Ec_ProductoVendedor (
        id_producto_vendedor, id_vendedor, id_producto,
        precio, stock_comercial, estado
    ) VALUES (
        v_id_prod_vend,
        v_id_vendedor,
        v_id_producto,
        150000,
        20,
        'ACTIVO'
    );

    DBMS_OUTPUT.PUT_LINE('Oferta de producto creada. Producto Vendedor ID = ' || v_id_prod_vend);

    -- Inventario
    SELECT NVL(MAX(id_inventario),0) + 1
    INTO v_id_inventario
    FROM Ec_Inventario;

    INSERT INTO Ec_Inventario (
        id_inventario, id_producto_vendedor, stock, stock_reservado, ubicacion_bodega
    ) VALUES (
        v_id_inventario,
        v_id_prod_vend,
        20,
        0,
        'Bodega central A1'
    );

    DBMS_OUTPUT.PUT_LINE('Inventario creado. Inventario ID = ' || v_id_inventario);

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Transacción completada exitosamente.');
END;
/



--Carrito + CarritoItem

DECLARE
    v_id_usuario      Ec_Usuario.id_usuario%TYPE;
    v_id_carrito      Ec_Carrito.id_carrito%TYPE;
    v_id_prod_vend    Ec_ProductoVendedor.id_producto_vendedor%TYPE;
    v_id_ci           Ec_CarritoItem.id_carrito_item%TYPE;
BEGIN
    -- Obtener el id_usuario del usuario con correo 'demo.script@example.com'
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';

    DBMS_OUTPUT.PUT_LINE('Usuario encontrado. ID Usuario = ' || v_id_usuario);

    -- Verificar si el usuario ya tiene un carrito
    BEGIN
        SELECT id_carrito
        INTO v_id_carrito
        FROM Ec_Carrito
        WHERE id_usuario = v_id_usuario;
        
        DBMS_OUTPUT.PUT_LINE('Carrito existente encontrado. ID Carrito = ' || v_id_carrito);
    EXCEPTION
        -- Si no tiene carrito, creamos uno nuevo
        WHEN NO_DATA_FOUND THEN
            SELECT NVL(MAX(id_carrito),0) + 1
            INTO v_id_carrito
            FROM Ec_Carrito;

            INSERT INTO Ec_Carrito (
                id_carrito, id_usuario, fecha_creacion
            ) VALUES (
                v_id_carrito,
                v_id_usuario,
                SYSTIMESTAMP
            );

            DBMS_OUTPUT.PUT_LINE('Carrito creado. ID Carrito = ' || v_id_carrito);
    END;

    -- Seleccionar el primer producto del vendedor demo para agregar al carrito
    SELECT id_producto_vendedor
    INTO v_id_prod_vend
    FROM (
        SELECT id_producto_vendedor
        FROM Ec_ProductoVendedor
        ORDER BY id_producto_vendedor
    )
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Producto Vendedor seleccionado. ID Producto Vendedor = ' || v_id_prod_vend);

    -- Limpiar los items anteriores en el carrito seleccionado
    -- DELETE FROM Ec_CarritoItem
    -- WHERE id_carrito = v_id_carrito;

    --DBMS_OUTPUT.PUT_LINE('Items anteriores del carrito eliminados.');

    -- Insertar el nuevo item en el carrito
    SELECT NVL(MAX(id_carrito_item),0) + 1
    INTO v_id_ci
    FROM Ec_CarritoItem;

    INSERT INTO Ec_CarritoItem (
        id_carrito_item, id_carrito, id_producto_vendedor,
        cantidad, precio_momento
    ) VALUES (
        v_id_ci,
        v_id_carrito,
        v_id_prod_vend,
        2,
        150000
    );

    DBMS_OUTPUT.PUT_LINE('Item agregado al carrito. ID Carrito Item = ' || v_id_ci);

    -- Confirmar los cambios en la base de datos
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transacción completada exitosamente.');
END;
/




-- Política de envío + Cupón + Orden + OrdenItem + CuponOrden + Pago + Envío + EventoEnvio

DECLARE
    v_id_usuario      Ec_Usuario.id_usuario%TYPE;
    v_id_direccion    Ec_DireccionUsuario.id_direccion%TYPE;
    v_id_carrito      Ec_Carrito.id_carrito%TYPE;
    v_subtotal        NUMBER := 0;
    v_costo_envio     NUMBER := 10000;
    v_id_politica     Ec_PoliticaEnvio.id_politica%TYPE;
    v_id_cupon        Ec_Cupon.id_cupon%TYPE;
    v_id_orden        Ec_Orden.id_orden%TYPE;
    v_id_orden_item   Ec_OrdenItem.id_orden_item%TYPE;
    v_id_cupon_orden  Ec_CuponOrden.id_cupon_orden%TYPE;
    v_id_pago         Ec_Pago.id_pago%TYPE;
    v_id_envio        Ec_Envio.id_envio%TYPE;
BEGIN
    -- Usuario + dirección + carrito
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';

    DBMS_OUTPUT.PUT_LINE('Usuario encontrado. ID Usuario = ' || v_id_usuario);

    SELECT MIN(id_direccion)
    INTO v_id_direccion
    FROM Ec_DireccionUsuario
    WHERE id_usuario = v_id_usuario;

    DBMS_OUTPUT.PUT_LINE('Dirección encontrada. ID Dirección = ' || v_id_direccion);

    SELECT id_carrito
    INTO v_id_carrito
    FROM Ec_Carrito
    WHERE id_usuario = v_id_usuario;

    DBMS_OUTPUT.PUT_LINE('Carrito encontrado. ID Carrito = ' || v_id_carrito);

    -- Subtotal del carrito
    SELECT NVL(SUM(cantidad * precio_momento),0)
    INTO v_subtotal
    FROM Ec_CarritoItem
    WHERE id_carrito = v_id_carrito;

    DBMS_OUTPUT.PUT_LINE('Subtotal del carrito calculado. Subtotal = ' || v_subtotal);

    -- Política de envío
    BEGIN
        SELECT id_politica
        INTO v_id_politica
        FROM Ec_PoliticaEnvio
        WHERE codigo = 'ENVIO_FIJO_DEMO';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            SELECT NVL(MAX(id_politica), 0) + 1
            INTO v_id_politica
            FROM Ec_PoliticaEnvio;

            INSERT INTO Ec_PoliticaEnvio (
                id_politica, codigo, descripcion, tipo_calculo,
                valor, pedido_minimo, estado
            ) VALUES (
                v_id_politica,
                'ENVIO_FIJO_DEMO',
                'Envío fijo de demostración',
                'FIJO',
                v_costo_envio,
                NULL,
                'ACTIVO'
            );

            DBMS_OUTPUT.PUT_LINE('Política de envío creada. ID Política = ' || v_id_politica);
    END;

    -- Cupón 10%
    BEGIN
        SELECT id_cupon
        INTO v_id_cupon
        FROM Ec_Cupon
        WHERE codigo = 'DEMO10';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            SELECT NVL(MAX(id_cupon), 0) + 1
            INTO v_id_cupon
            FROM Ec_Cupon;

            INSERT INTO Ec_Cupon (
                id_cupon, codigo, tipo_descuento, valor, fecha_expiracion
            ) VALUES (
                v_id_cupon,
                'DEMO10',
                'PORCENTAJE',
                10,
                ADD_MONTHS(TRUNC(SYSDATE), 12)
            );

            DBMS_OUTPUT.PUT_LINE('Cupón creado. ID Cupón = ' || v_id_cupon);
    END;

    -- Crear orden
    SELECT NVL(MAX(id_orden), 0) + 1
    INTO v_id_orden
    FROM Ec_Orden;

    INSERT INTO Ec_Orden (
        id_orden, id_usuario, id_direccion,
        total, costo_envio, estado, fecha_creacion
    ) VALUES (
        v_id_orden,
        v_id_usuario,
        v_id_direccion,
        0,                  -- luego actualizamos
        v_costo_envio,
        'PENDIENTE_PAGO',
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Orden creada. ID Orden = ' || v_id_orden);

    -- Crear orden item (del carrito)
    FOR rec IN (
        SELECT id_producto_vendedor, cantidad, precio_momento
        FROM Ec_CarritoItem
        WHERE id_carrito = v_id_carrito
    ) LOOP
        SELECT NVL(MAX(id_orden_item), 0) + 1
        INTO v_id_orden_item
        FROM Ec_OrdenItem;

        INSERT INTO Ec_OrdenItem (
            id_orden_item, id_orden, id_producto_vendedor,
            cantidad, precio_unitario, subtotal
        ) VALUES (
            v_id_orden_item,
            v_id_orden,
            rec.id_producto_vendedor,
            rec.cantidad,
            rec.precio_momento,
            rec.cantidad * rec.precio_momento
        );

        DBMS_OUTPUT.PUT_LINE('Orden Item agregado. ID Orden Item = ' || v_id_orden_item);
    END LOOP;

    -- Cupón aplicado a la orden
    SELECT NVL(MAX(id_cupon_orden), 0) + 1
    INTO v_id_cupon_orden
    FROM Ec_CuponOrden;

    INSERT INTO Ec_CuponOrden (
        id_cupon_orden, id_orden, id_cupon, descuento_aplicado
    ) VALUES (
        v_id_cupon_orden,
        v_id_orden,
        v_id_cupon,
        v_subtotal * 0.10
    );

    DBMS_OUTPUT.PUT_LINE('Cupón aplicado a la orden. ID Cupon Orden = ' || v_id_cupon_orden);

    -- Total final
    UPDATE Ec_Orden
    SET total = v_subtotal - (v_subtotal * 0.10) + v_costo_envio
    WHERE id_orden = v_id_orden;

    DBMS_OUTPUT.PUT_LINE('Total de la orden actualizado.');

    -- Pago
    SELECT NVL(MAX(id_pago), 0) + 1
    INTO v_id_pago
    FROM Ec_Pago;

    INSERT INTO Ec_Pago (
        id_pago, id_orden, monto, metodo, estado,
        referencia_transaccion, fecha_pago
    ) VALUES (
        v_id_pago,
        v_id_orden,
        v_subtotal - (v_subtotal * 0.10) + v_costo_envio,
        'TARJETA',
        'APROBADO',
        'PAGO-DEMO-' || v_id_orden,
        SYSTIMESTAMP
    );

    UPDATE Ec_Orden
    SET estado = 'PAGADA'
    WHERE id_orden = v_id_orden;

    DBMS_OUTPUT.PUT_LINE('Pago realizado. ID Pago = ' || v_id_pago);

    -- Envío
    SELECT NVL(MAX(id_envio), 0) + 1
    INTO v_id_envio
    FROM Ec_Envio;

    INSERT INTO Ec_Envio (
        id_envio, id_orden, transportadora, numero_seguimiento,
        fecha_estimada_entrega, estado_envio, fecha_envio, fecha_entrega
    ) VALUES (
        v_id_envio,
        v_id_orden,
        'SERVIENTREGA',
        'GUIA-DEMO-' || v_id_orden,
        SYSTIMESTAMP + 3,
        'EN_TRANSITO',
        SYSTIMESTAMP,
        NULL
    );

    DBMS_OUTPUT.PUT_LINE('Envío creado. ID Envío = ' || v_id_envio);

    -- Evento de envío
    INSERT INTO Ec_EventoEnvio (
        id_evento_envio, id_envio, estado, ubicacion, fecha_evento
    ) VALUES (
        (SELECT NVL(MAX(id_evento_envio),0) + 1 FROM Ec_EventoEnvio),
        v_id_envio,
        'GENERADO',
        'Bodega central',
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Evento de envío generado.');

    COMMIT;
END;
/

--Notificacion

DECLARE
    v_id_usuario      Ec_Usuario.id_usuario%TYPE;
    v_id_plantilla    Ec_PlantillaNotificacion.id_plantilla%TYPE;
    v_id_notificacion Ec_Notificacion.id_notificacion%TYPE;
BEGIN
    -- 1. Buscar el ID de la plantilla 'order_delivered'
    SELECT id_plantilla
    INTO v_id_plantilla
    FROM Ec_PlantillaNotificacion
    WHERE codigo = 'order_delivered';  -- Usar el código de la plantilla que ya existe

    DBMS_OUTPUT.PUT_LINE('Plantilla "order_delivered" encontrada. Plantilla ID = ' || v_id_plantilla);

    -- 2. Buscar el usuario al que deseas enviar la notificación
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';  -- Correo del usuario

    DBMS_OUTPUT.PUT_LINE('Usuario encontrado. Usuario ID = ' || v_id_usuario);

    -- 3. Crear una nueva notificación usando la plantilla "order_delivered"
    SELECT NVL(MAX(id_notificacion),0) + 1
    INTO v_id_notificacion
    FROM Ec_Notificacion;

    INSERT INTO Ec_Notificacion (
        id_notificacion, id_usuario, id_plantilla,
        fecha_envio, estado
    ) VALUES (
        v_id_notificacion,
        v_id_usuario,
        v_id_plantilla,  -- Asignar la plantilla encontrada
        SYSTIMESTAMP,
        'ENVIADO'
    );

    DBMS_OUTPUT.PUT_LINE('Notificación creada. Notificación ID = ' || v_id_notificacion);

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Notificación enviada correctamente.');
END;
/

select *
from Ec_PlantillaNotificacion


-- Devolución + Reseña + Plantilla + Notificación + Auditoría

DECLARE
    v_id_usuario      Ec_Usuario.id_usuario%TYPE;
    v_id_orden        Ec_Orden.id_orden%TYPE;
    v_id_orden_item   Ec_OrdenItem.id_orden_item%TYPE;
    v_id_devolucion   Ec_Devolucion.id_devolucion%TYPE;
    v_id_resena       Ec_Resena.id_resena%TYPE;
    v_id_plantilla    Ec_PlantillaNotificacion.id_plantilla%TYPE;
    v_id_notif        Ec_Notificacion.id_notificacion%TYPE;
    v_id_auditoria    Ec_Auditoria.id_auditoria%TYPE;
BEGIN
    -- 1. Usuario y última orden pagada
    SELECT id_usuario
    INTO v_id_usuario
    FROM Ec_Usuario
    WHERE correo = 'demo.script@example.com';


    -- Obtener la última orden pagada del usuario
    SELECT id_orden
    INTO v_id_orden
    FROM (
        SELECT id_orden
        FROM Ec_Orden
        WHERE id_usuario = v_id_usuario
          AND estado = 'PAGADA'
        ORDER BY fecha_creacion DESC
    )
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Última orden pagada obtenida. Orden ID = ' || v_id_orden);

    -- 2. Tomar un item de esa orden
    SELECT id_orden_item
    INTO v_id_orden_item
    FROM (
        SELECT id_orden_item
        FROM Ec_OrdenItem
        WHERE id_orden = v_id_orden
        ORDER BY id_orden_item
    )
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('OrdenItem seleccionado. Orden Item ID = ' || v_id_orden_item);

    -- 3. Devolución
    SELECT NVL(MAX(id_devolucion),0) + 1
    INTO v_id_devolucion
    FROM Ec_Devolucion;

    INSERT INTO Ec_Devolucion (
        id_devolucion, id_orden_item, motivo, estado, fecha_creacion
    ) VALUES (
        v_id_devolucion,
        v_id_orden_item,
        'El producto llegó con un detalle estético, se solicita revisión.',
        'PENDIENTE',
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Devolución registrada. Devolución ID = ' || v_id_devolucion);

    -- 4. Reseña
    SELECT NVL(MAX(id_resena),0) + 1
    INTO v_id_resena
    FROM Ec_Resena;

    INSERT INTO Ec_Resena (
        id_resena, id_usuario, id_orden_item,
        calificacion, comentario, fecha_creacion
    ) VALUES (
        v_id_resena,
        v_id_usuario,
        v_id_orden_item,
        3,
        'Funciona bien, pero el acabado no fue perfecto.',
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Reseña registrada. Reseña ID = ' || v_id_resena);
   
    -- 5. Auditoría
    SELECT NVL(MAX(id_auditoria),0) + 1
    INTO v_id_auditoria
    FROM Ec_Auditoria;

    INSERT INTO Ec_Auditoria (
        id_auditoria, id_usuario, accion, entidad, id_entidad, fecha_evento
    ) VALUES (
        v_id_auditoria,
        v_id_usuario,
        'COMPRA_COMPLETA',
        'Ec_Orden',
        v_id_orden,
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Auditoría registrada. Auditoría ID = ' || v_id_auditoria);

    COMMIT;
END;
/






-- Versionar y Actualizar Usuario

DECLARE
    v_correo_busqueda  Ec_Usuario.correo%TYPE := 'demo.script@example.com';
    v_usuario          Ec_Usuario%ROWTYPE;
BEGIN
    -- 1. Cargar estado actual del usuario
    BEGIN
        SELECT *
        INTO v_usuario
        FROM Ec_Usuario
        WHERE correo = v_correo_busqueda;
        
        DBMS_OUTPUT.PUT_LINE('Usuario cargado: ' || v_usuario.id_usuario || ' | ' || v_usuario.nombre_completo);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('No se encontró el usuario para actualizar.');
            RETURN;
    END;

    -- 2. Guardar versión anterior en el historial
    INSERT INTO Ec_HistorialUsuario (
        id_usuario, nombre_completo, correo, telefono, documento,
        estado, fecha_nacimiento, fecha_creacion, fecha_actualizacion,
        tipo_cambio, fecha_cambio
    ) VALUES (
        v_usuario.id_usuario,
        v_usuario.nombre_completo,
        v_usuario.correo,
        v_usuario.telefono,
        v_usuario.documento,
        v_usuario.estado,
        v_usuario.fecha_nacimiento,
        v_usuario.fecha_creacion,
        v_usuario.fecha_actualizacion,
        'UPDATE',  -- Cambios del usuario
        SYSTIMESTAMP
    );

    DBMS_OUTPUT.PUT_LINE('Versión anterior guardada en HistorialUsuario.');

    -- 3. Actualizar el estado del usuario
    UPDATE Ec_Usuario
    SET estado = 'SUSPENDIDO',  -- O cualquier otro estado (por ejemplo, 'SUSPENDIDO')
        fecha_actualizacion = SYSTIMESTAMP
    WHERE correo = v_correo_busqueda;

    DBMS_OUTPUT.PUT_LINE('Usuario actualizado a estado "SUSPENDIDO".');

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Usuario actualizado y versión guardada en historial.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al actualizar el usuario: ' || SQLERRM);
        ROLLBACK;
END;
/


select nombre_completo, estado
from ec_usuario
-- Recuperar al Usuario

DECLARE
    v_correo_busqueda  Ec_Usuario.correo%TYPE := 'demo.script@example.com';
    v_historial         Ec_HistorialUsuario%ROWTYPE;
BEGIN
    -- 1. Obtener la última versión del historial
    BEGIN
        SELECT *
        INTO v_historial
        FROM Ec_HistorialUsuario
        WHERE correo = v_correo_busqueda
        AND tipo_cambio = 'UPDATE'
        ORDER BY fecha_cambio DESC
        FETCH FIRST 1 ROWS ONLY;  -- Solo la versión más reciente

        DBMS_OUTPUT.PUT_LINE('Última versión de historial encontrada. ID Usuario = ' || v_historial.id_usuario);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('No se encontró historial para recuperar.');
            RETURN;
    END;

    -- 2. Restaurar los datos del usuario
    UPDATE Ec_Usuario
    SET nombre_completo = v_historial.nombre_completo,
        correo = v_historial.correo,
        telefono = v_historial.telefono,
        documento = v_historial.documento,
        estado = v_historial.estado,
        fecha_nacimiento = v_historial.fecha_nacimiento,
        fecha_creacion = v_historial.fecha_creacion,
        fecha_actualizacion = SYSTIMESTAMP
    WHERE correo = v_correo_busqueda;

    DBMS_OUTPUT.PUT_LINE('Usuario restaurado con éxito.');

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error al restaurar el usuario: ' || SQLERRM);
        ROLLBACK;
END;
/


