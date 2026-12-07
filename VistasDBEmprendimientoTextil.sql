-- Vistas DBEmprendimientoTextil

use DBEmprendimientoTextil;
GO

-- Vista para consultar los producots activos de la BD
CREATE VIEW vw_Productos_Activos AS
SELECT p.IdProducto, p.Sku, p.NombreProducto,
       c.Descripcion AS Categoria,
       pr.PrecioCostoSinIva, pr.PrecioCostoConIva, pr.PrecioVentaSinIva, pr.PrecioVentaConIva,
       pr.FechaDesde AS PrecioDesde
FROM Producto p
INNER JOIN Categoria c ON p.IdCategoria = c.IdCategoria
INNER JOIN PrecioProducto pr ON p.IdProducto = pr.IdProducto
WHERE p.Activo = 1 
  AND pr.Activo = 1 
  AND (pr.FechaHasta IS NULL OR pr.FechaHasta >= GETDATE());
GO

-- esta vista se encarga de sumar todos los ingresos y egresos agrupados por producto, devolviendo el stock exacto actual

CREATE VIEW vw_Stock_actual as 
SELECT p.idproducto, p.Sku, p.NombreProducto,
       isnull(sum(m.cantidad), 0) as StockActual
from Producto p
LEFT JOIN MovimientoStock m ON p.IdProducto = m.IdProducto
where p.Activo = 1
group by p.IdProducto, p.Sku, p.NombreProducto;
go

-- Vista que se encarga de mostrar las promociones vigentes
CREATE VIEW vw_Promocion_Activa AS
SELECT p.idproducto, p.sku, p.NombreProducto, 
       pr.IdPromocion, pr.TipoPromocion, pr.ValorDescuento, pr.FechaFin
FROM Producto p
INNER JOIN DetallePromociones dpr on p.IdProducto = dpr.IdProducto
INNER JOIN Promocion pr on pr.IdPromocion = dpr.IdPromocion
WHERE pr.Activo = 1 AND pr.FechaFin >= GETDATE()
go

-- Vista que nos da la informacion de las ventas realizadas por los clientes y el medio de pago utilizado
CREATE VIEW vw_VentasPorCliente_Y_MedioDePago AS 
SELECT v.idventa, v.Fecha, v.TotalSinIva, v.TotalConIva,
       c.Nombre, c.Apellido, 
       mp.NombreMedioPago
from venta v
inner join cliente c on v.IdCliente = c.IdCliente
INNER JOIN MediosDePago mp on v.IdMedioDePago = mp.IdMedioDePago;
go