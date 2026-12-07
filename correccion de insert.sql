use DBEmprendimientoTextil;
GO

--Al revisar los insert, encontré incosistencias en los datos ingresados
--Para corregir esto, procedo a borrar lo ya ingresado de aquellas tablas que generarian conflicto y cargo nuevos datos

delete from Detalle_Venta;
delete from DetallePromociones;
delete from MovimientoStock;
delete from venta;
delete from PrecioProducto;
delete from Costo_Impuestos;

-- Reinicio los contadores de identidad (identity) para que los Id arranquen en 1

DBCC CHECKIDENT ('Detalle_Venta', RESEED, 0);
DBCC CHECKIDENT ('DetallePromociones', RESEED, 0);
DBCC CHECKIDENT ('MovimientoStock', RESEED, 0);
DBCC CHECKIDENT ('Venta', RESEED, 0);
DBCC CHECKIDENT ('PrecioProducto', RESEED, 0);
DBCC CHECKIDENT ('Costo_Impuestos', RESEED, 0);

-- Nuevos insert --

-- insert precioProducto Scrunchies --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values(619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 1),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 2),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 3),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 4),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 5),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 6),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 7),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 8),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 9),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 11),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 12),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 13),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 14),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 15),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 16),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 17),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 18);

--insert PrecioProducto Neceseres (grandes y chicos) --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values(7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 20),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 21),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 22),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 24);
 
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values(6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 25),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 27),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 28),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 29);

-- insert PrecioProducto Turbante --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (4338.84, 5250.00, 6074.38, 7350.00, '2026-11-15', NULL, 30),
       (4338.84, 5250.00, 6074.38, 7350.00, '2026-11-15', NULL, 31);

-- insert PrecioProducto Vincha Toalla --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 33),
       (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 34),
       (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 35);

-- insert PrecioProducto Pad --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (1770.96, 2142.86, 2479.34, 3000.00, '2026-11-15', NULL, 37),
       (1770.96, 2142.86, 2479.34, 3000.00, '2026-11-15', NULL, 38);

-- insert movimientoStock (ingresos y casos extraodinarios) --
-- Scrunchies --
insert into MovimientoStock (TipoMovimiento, Cantidad, FechaMovimiento, DescripcionMotivo, IdProducto, IdVenta)
values ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 1, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 2, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 3, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 4, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 5, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 6, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 7, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 8, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 9, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 11, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 12, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 13, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 14, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 15, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 16, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 17, NULL),
       ('Ingreso', 150, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 18, NULL),

--Neceser Grande --
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 20, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 21, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 22, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 24, NULL),

-- Neceser Chico --
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 25, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 27, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 28, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 29, NULL),

-- Turbante Toalla --
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 30, NULL),
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 31, NULL),

-- Vincha de Toalla --
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 33, NULL),
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 34, NULL),
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 35, NULL),

-- Pad Desmaquillante --
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 37, NULL),
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 38, NULL);

-- Casos extraordinarios de movimientos --
insert into MovimientoStock (TipoMovimiento, Cantidad, FechaMovimiento, DescripcionMotivo, IdProducto, IdVenta)
values ('Baja', -1, '2026-10-22 11:30:00', 'Falla de tela - manchado en control de calidad', 21, NULL),
       ('Baja', -3, '2026-10-28 15:45:00', 'Falla de tela - defecto de costura', 4, NULL);

-- Detalles de las Promociones --
insert into DetallePromociones (IdPromocion, IdProducto)
values(1, 20), (1, 21), (1, 22), (1, 24), -- Promo para los Neceseres Grandes
      (1, 25), (1, 27), (1, 28), (1, 29), -- Promo para los Neceseres Chicos

      (2, 1), (2, 2), (2, 3), (2, 4), (2, 5), -- Promo dia de la madre
      (2, 6), (2, 7), (2, 8), (2, 9), (2, 11), -- incluye todas las scrunchies
      (2, 12), (2, 13), (2, 14), (2, 15), (2, 16),
      (2, 17), (2, 18),

      (3, 30), (3, 31), (3, 33), (3, 34), (3, 35), -- Promo para los pad, vinchas, turbantes y neceseres seleccionados
      (3, 37), (3, 38), (3, 20), (3, 21);

-- Costos --
insert into Costo_Impuestos (AlicuotaIva, Alicuotaiibb, PorcentajeComCobro, CostoFinancieroTotal, IdProducto)
values (21.00, 3.00, 3.50, 0.00, 1), -- costos para las scrunchies 
       (21.00, 3.00, 3.50, 0.00, 2),
       (21.00, 3.00, 3.50, 0.00, 3), 
       (21.00, 3.00, 3.50, 0.00, 4),
       (21.00, 3.00, 3.50, 0.00, 5), 
       (21.00, 3.00, 3.50, 0.00, 6),
       (21.00, 3.00, 3.50, 0.00, 7), 
       (21.00, 3.00, 3.50, 0.00, 8),
       (21.00, 3.00, 3.50, 0.00, 9), 
       (21.00, 3.00, 3.50, 0.00, 11),
       (21.00, 3.00, 3.50, 0.00, 12), 
       (21.00, 3.00, 3.50, 0.00, 13),
       (21.00, 3.00, 3.50, 0.00, 14), 
       (21.00, 3.00, 3.50, 0.00, 15),
       (21.00, 3.00, 3.50, 0.00, 16), 
       (21.00, 3.00, 3.50, 0.00, 17),
       (21.00, 3.00, 3.50, 0.00, 18),

       (21.00, 3.00, 3.50, 0.00, 20), --costos para los neceseres grandes
       (21.00, 3.00, 3.50, 0.00, 21),
       (21.00, 3.00, 3.50, 0.00, 22), 
       (21.00, 3.00, 3.50, 0.00, 24),

       (21.00, 3.00, 3.50, 0.00, 25), -- costos para los neceseres chicos
       (21.00, 3.00, 3.50, 0.00, 27),
       (21.00, 3.00, 3.50, 0.00, 28), 
       (21.00, 3.00, 3.50, 0.00, 29),

        (21.00, 3.00, 3.50, 0.00, 30), -- costos para los turbantes
        (21.00, 3.00, 3.50, 0.00, 31),

        (21.00, 3.00, 3.50, 0.00, 33), -- costos para la vincha
        (21.00, 3.00, 3.50, 0.00, 34),
        (21.00, 3.00, 3.50, 0.00, 35),

        (21.00, 3.00, 3.50, 0.00, 37), -- costos para los pads
        (21.00, 3.00, 3.50, 0.00, 38);

use DBEmprendimientoTextil
GO

insert into Promocion (TipoPromocion, MontoMinimo, MontoMaximo, ValorDescuento, Fechainicio, FechaFin, Activo)
values ('Promo Fin de año', 10000.00, 30000.00, 15.00, '2026-11-20', '2026-12-31', 1);

insert into DetallePromociones(IdPromocion, IdProducto) -- Promo fin de año
values(5, 20), (5, 21), (5, 22),
      (5, 28), (5, 29), (5, 30),
      (5, 31), (5, 37), (5, 38);