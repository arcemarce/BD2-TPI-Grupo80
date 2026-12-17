use DBEmprendimientoTextil;
GO

insert into Categoria(Descripcion)
values ('Cuidado del cabello'),
       ('Accesorios');

insert into Categoria(Descripcion)
values('Cuidado de la piel');

-- Producto Scrunchie --
insert into Producto(Sku, NombreProducto, Descripcion, Activo, IdCategoria)
values('SCRULIRANE', 'Scrunchie', 'Scrunchie de raso lisa negra', 1, 1),
      ('SCRULIRABL', 'Scrunchie', 'Scrunchie de raso lisa blanca', 1, 1),
      ('SCRULIRANA', 'Scrunchie', 'Scrunchie de raso lisa natural', 1, 1),
      ('SCRULIRARS', 'Scrunchie', 'Scrunchie de raso lisa rosa', 1, 1),
      ('SCRULIRALI', 'Scrunchie', 'Scrunchie de raso lisa lila', 1, 1),
      ('SCRULIRABO', 'Scrunchie', 'Scrunchie de raso lisa bordo', 1, 1),
      ('SCRULIRAFU', 'Scrunchie', 'Scrunchie de raso lisa fucsia', 1, 1),
      ('SCRULIRARO', 'Scrunchie', 'Scrunchie de raso lisa roja', 1, 1),
      ('SCRULIRAAF', 'Scrunchie', 'Scrunchie de raso lisa azul francia', 1, 1),
      ('SCRULIRAAM', 'Scrunchie', 'Scrunchie de raso lisa azul marino', 0, 1),
      ('SCRULIRAVI', 'Scrunchie', 'Scrunchie de raso lisa violeta', 1, 1),
      ('SCRULIRACO', 'Scrunchie', 'Scrunchie de raso lisa coral', 1, 1),
      ('SCRULIRACH', 'Scrunchie', 'Scrunchie de raso lisa chocolate', 1, 1),
      ('SCRULIRADO', 'Scrunchie', 'Scrunchie de raso lisa dorado claro', 1, 1),
      ('SCRULIRAGP', 'Scrunchie', 'Scrunchie de raso lisa gris perla', 1, 1),
      ('SCRULIRAGA', 'Scrunchie', 'Scrunchie de raso lisa gris acero', 1, 1),
      ('SCRULIRATE', 'Scrunchie', 'Scrunchie de raso lisa terracota', 1, 1),
      ('SCRULIRAVA', 'Scrunchie', 'Scrunchie de raso lisa verde agua', 1, 1),
      ('SCRULIRACE', 'Scrunchie', 'Scrunchie de raso lisa celeste', 0, 1);

-- Producto Neceser Grande/Chico --
insert into Producto(Sku, NombreProducto, Descripcion, Activo, IdCategoria)
values('NEGRMENE', 'Neceser Grande', 'Neceser grande metalizado negro', 1, 2),
      ('NEGRMEBL', 'Neceser Grande', 'Neceser grande metalizado blanco', 1, 2),
      ('NEGRMERS', 'Neceser Grande', 'Neceser grande metalizado rosa', 1, 2),
      ('NEGRMELI', 'Neceser Grande', 'Neceser grande metalizado lila', 0, 2),
      ('NEGRMEVA', 'Neceser Grande', 'Neceser grande metalizado verde agua', 1, 2),

      ('NECHMENE', 'Neceser Chico', 'Neceser chico metalizado negro', 1, 2),
      ('NECHMEBL', 'Neceser Chico', 'Neceser chico metalizado blanco', 0, 2),
      ('NECHMERS', 'Neceser Chico', 'Neceser chico metalizado rosa', 1, 2),
      ('NECHMELI', 'Neceser Chico', 'Neceser chico metalizado lila', 1, 2),
      ('NECHMEVA', 'Neceser Chico', 'Neceser chico metalizado verde agua', 1, 2);

-- Producto Turbante --
insert into Producto(Sku, NombreProducto, Descripcion, Activo, IdCategoria)
values('TURTOAMIRS','Turbante', 'Turbante de toalla microfibra rosa', 1, 1),
      ('TURTOAMIBL','Turbante', 'Turbante de toalla microfibra blanco', 1, 1),
      ('TURTOAMILI','Turbante', 'Turbante de toalla microfibra lila', 0, 1);

-- Producto Vincha --
insert into Producto(Sku, NombreProducto, Descripcion, Activo, IdCategoria)
values('VINTOAMIRS','Vincha', 'Vincha de toalla microfibra para cosmetologia rosa', 1, 3),
      ('VINTOAMIBL','Vincha', 'Vincha de toalla microfibra para cosmetologia blanca', 1, 3),
      ('VINTOAMILI','Vincha', 'Vincha de toalla microfibra para cosmetologia lila', 1, 3);

-- Producto Pad --
insert into Producto(Sku, NombreProducto, Descripcion, Activo, IdCategoria)
values('PADTOAMIRS','Pad', 'Pad desmaquillante de toalla microfibra para cosmetologia rosa', 0, 3),
      ('PADTOAMIBL','Pad', 'Pad desmaquillante de toalla microfibra para cosmetologia blanca', 1, 3),
      ('PADTOAMILI','Pad', 'Pad desmaquillante de toalla microfibra para cosmetologia lila', 1, 3);
      
-- Precios Scrunchies --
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
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 10),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 11),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 12),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 13),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 14),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 15),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 16),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 17),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 18),
      (619.84, 750.01, 867.77, 1050.00, '2026-11-08', NULL, 19);

-- Precio Neceser Grande --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values(7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 20),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 21),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 22),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 23),
      (7910.27, 9571.43, 11074.38, 13400.00, '2026-11-08', NULL, 24);
 
 -- Precio Neceser Chico --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values(6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 25),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 26),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 27),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 28),
      (6818.18, 8250.00, 9545.45, 11550.00, '2026-11-08', NULL, 29);

-- Precio Turbante --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (4338.84, 5250.00, 6074.38, 7350.00, '2026-11-15', NULL, 30),
       (4338.84, 5250.00, 6074.38, 7350.00, '2026-11-15', NULL, 31),
       (4338.84, 5250.00, 6074.38, 7350.00, '2026-11-15', NULL, 32);

-- Precio Vincha Toalla --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 33),
       (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 34),
       (1889.02, 2285.71, 2644.63, 3200.00, '2026-11-15', NULL, 35);

-- insert PrecioProducto Pad --
insert into PrecioProducto(PrecioCostoSinIva, PrecioCostoConIva, PrecioVentaSinIva, PrecioVentaConIva, FechaDesde, FechaHasta, IdProducto)
values (1770.96, 2142.86, 2479.34, 3000.00, '2026-11-15', NULL, 36),
       (1770.96, 2142.86, 2479.34, 3000.00, '2026-11-15', NULL, 37),
       (1770.96, 2142.86, 2479.34, 3000.00, '2026-11-15', NULL, 38);

-- Medios de Pago --
insert into MediosDePago(NombreMedioPago, Activo)
values('Efectivo', 1),
      ('Tarjeta de Debito', 1),
      ('Tarjeta de Credito', 1),
      ('Transferencia Bancaria', 1);

-- Clientes --
insert into Cliente(Nombre, Apellido, Telefono, Mail, Activo)
values('Juan', 'Pérez', '1122334455', 'juan.perez@email.com', 1),
      ('María', 'Gómez', '1199887766', 'maria.gomez@email.com', 1),
      ('Carlos', 'Rodríguez', '1144556677', 'carlos.rodriguez@email.com', 1),
      ('Esteban', 'Paz', '1122446688', 'esteban.paz@email.com', 0),
      ('Carla', 'Vega', '1133557799', 'carla.vega@email.com', 0),
      ('Ana', 'Fernández', '1155443322', 'ana.fernandez@email.com', 1),
      ('Lucas', 'Martínez', '1166778899', 'lucas.martinez@email.com', 1),
      ('Sofía', 'López', '1133221144', 'sofia.lopez@email.com', 1),
      ('Diego', 'Sánchez', '1177889900', 'diego.sanchez@email.com', 1),
      ('Valeria', 'Romero', '1144332211', 'valeria.romero@email.com', 1),
      ('Martín', 'Díaz', '1188990011', 'martin.diaz@email.com', 1),
      ('Lucía', 'Álvarez', '1122113344', 'lucia.alvarez@email.com', 1),
      ('Gabriel', 'Torres', '1155667788', 'gabriel.torres@email.com', 1),
      ('Camila', 'Ruiz', '1199001122', 'camila.ruiz@email.com', 1),
      ('Federico', 'Acuña', '1144668800', 'federico.acuna@email.com', 0),
      ('Daniela', 'Sosa', '1155779911', 'daniela.sosa@email.com', 0),
      ('Florencia', 'Morales', '1177665544', 'florencia.morales@email.com', 1),
      ('Agustín', 'Ortiz', '1122338899', 'agustin.ortiz@email.com', 1),
      ('Julieta', 'Silva', '1166554433', 'julieta.silva@email.com', 1),
      ('Matías', 'Benítez', '1188776655', 'matias.benitez@email.com', 1),
      ('Paula', 'Medina', '1111223344', 'paula.medina@email.com', 1),
      ('Hernán', 'Herrera', '1199885544', 'hernan.herrera@email.com', 1),
      ('Romina', 'Giménez', '1144558877', 'romina.gimenez@email.com', 1),
      ('Alejandro', 'Molina', '1166880022', 'alejandro.molina@email.com', 0);

-- Promociones --
insert into Promocion (TipoPromocion, MontoMinimo, MontoMaximo, ValorDescuento, Fechainicio, FechaFin, Activo)
values ('Descuento por Volumen', 10000.00, 30000.00, 15.00, '2026-11-01', '2026-11-30', 1),
       ('Especial Día de la Madre', 8000.00, 40000.00, 20.00, '2026-10-10', '2026-10-20', 0),
       ('Cyber Week', 10000.00, 50000.00, 20.00, '2026-11-05', '2026-11-12', 1),
       ('Promo Fin de año', 10000.00, 30000.00, 15.00, '2026-11-20', '2026-12-31', 1);

-- Detalles de las Promociones --
insert into DetallePromociones(IdPromocion, IdProducto)
values(1, 20), (1, 21), (1, 22), (1, 24), 

      (2, 1), (2, 2), (2, 3), (2, 4), (2, 5),
      (2, 6), (2, 7), (2, 8), (2, 9), (2, 11),
      (2, 12), (2, 13), (2, 14), (2, 15), (2, 16),
      (2, 17), (2, 18),

      (3, 20), (3, 21), (3, 25), (3, 28), (3, 29),

      (4, 20), (4, 21), (4, 22),
      (4, 28), (4, 29), (4, 30),
      (4, 31), (4, 37), (4, 38);

-- Movimientos (Ingresos de stock)
-- Scrunchies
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

-- Neceseres --
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 20, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 21, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 22, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 24, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 25, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 27, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 28, NULL),
       ('Ingreso', 100, '2026-10-01 08:00:00', 'Stock inicial de produccion de taller', 29, NULL),

-- Turbante de Toalla --
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 30, NULL),
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 31, NULL),

-- Vincha de Toalla --
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 33, NULL),
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 34, NULL),
       ('Ingreso', 200, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 35, NULL),

-- Pad Desmaquillante --
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 37, NULL),
       ('Ingreso', 150, '2026-11-01 10:00:00', 'Stock inicial de produccion de taller', 38, NULL);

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
       (21.00, 3.00, 3.50, 0.00, 10),
       (21.00, 3.00, 3.50, 0.00, 11),
       (21.00, 3.00, 3.50, 0.00, 12), 
       (21.00, 3.00, 3.50, 0.00, 13),
       (21.00, 3.00, 3.50, 0.00, 14), 
       (21.00, 3.00, 3.50, 0.00, 15),
       (21.00, 3.00, 3.50, 0.00, 16), 
       (21.00, 3.00, 3.50, 0.00, 17),
       (21.00, 3.00, 3.50, 0.00, 18),
       (21.00, 3.00, 3.50, 0.00, 19),

       (21.00, 3.00, 3.50, 0.00, 20), --costos para los neceseres grandes
       (21.00, 3.00, 3.50, 0.00, 21),
       (21.00, 3.00, 3.50, 0.00, 22), 
       (21.00, 3.00, 3.50, 0.00, 23),
       (21.00, 3.00, 3.50, 0.00, 24),
       
       (21.00, 3.00, 3.50, 0.00, 25), -- costos para los neceseres chicos
       (21.00, 3.00, 3.50, 0.00, 26),
       (21.00, 3.00, 3.50, 0.00, 27),
       (21.00, 3.00, 3.50, 0.00, 28), 
       (21.00, 3.00, 3.50, 0.00, 29),

       (21.00, 3.00, 3.50, 0.00, 30), -- costos para los turbantes
       (21.00, 3.00, 3.50, 0.00, 31),
       (21.00, 3.00, 3.50, 0.00, 32),

       (21.00, 3.00, 3.50, 0.00, 33), -- costos para la vincha
       (21.00, 3.00, 3.50, 0.00, 34),
       (21.00, 3.00, 3.50, 0.00, 35),

       (21.00, 3.00, 3.50, 0.00, 36), -- costos para los pads
       (21.00, 3.00, 3.50, 0.00, 37), 
       (21.00, 3.00, 3.50, 0.00, 38);