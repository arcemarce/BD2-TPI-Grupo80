-- triggers
use DBEmprendimientoTextil;
GO

-- trigger que se encarga de modificar el stock luego de una venta
CREATE TRIGGER tr_RegistrarSalidaStock_Venta ON Detalle_Venta
AFTER INSERT
AS
BEGIN
    -- Insertamos un movimiento de stock de tipo 'Venta' por cada ítem vendido
    INSERT INTO MovimientoStock (TipoMovimiento, Cantidad, FechaMovimiento, DescripcionMotivo, IdProducto, IdVenta)
    SELECT 
        'Venta', -- Guardamos la cantidad en negativo para representar una salida
        -i.Cantidad, GETDATE(), 'Venta registrada automáticamente por sistema', i.IdProducto, i.IdVenta
    FROM inserted i;
END;
GO

-- trigger para actualizar el precio de los productos
CREATE TRIGGER tr_ActualizarPrecio_Producto on PrecioProducto
AFTER INSERT
AS
BEGIN
    UPDATE pp
    SET 
        pp.FechaHasta = CASE
            WHEN pp.FechaDesde <= GETDATE() THEN GETDATE()
            ELSE pp.FechaDesde
        END,
        pp.activo = 0
    FROM dbo.PrecioProducto pp
    INNER JOIN inserted i ON pp.IdProducto = i.IdProducto
    WHERE pp.IdPrecio not in (select IdPrecio from inserted) AND pp.FechaHasta is null;
END;
GO  

-- trigger para dar de baja productos
-- Con este trigger evitamos la eliminacion fisica del producto, y cuando se quiera "borrar" un producto lo que
-- hará será pasar de activo = 1 a activo = 0
CREATE TRIGGER tr_BajaLogica_Producto on producto
INSTEAD of DELETE
AS 
BEGIN
    UPDATE p
    SET p.activo = 0
    FROM dbo.Producto p
    INNER JOIN deleted d
        ON p.IdProducto = d.IdProducto;
END;
GO
