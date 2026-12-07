-- Procedimientos Almacenados DBEmprendimientoTextil

use DBEmprendimientoTextil;
GO

-- Procedimiento almacenado para detectar productos por debajo de un stock "deseable"
CREATE PROCEDURE sp_Reporte_Stock_Critico
    @StockMinimo int = 15
AS
BEGIN
    select Idproducto, Sku, NombreProducto, StockActual
    from vw_Stock_actual
    where StockActual <= @StockMinimo
    ORDER BY StockActual ASC;
end;
GO

-- Procedimiento almacenado para gestionar a los clientes
CREATE PROCEDURE sp_CambiarEstadoCliente (
    @IdCliente INT,
    @Activo BIT
)
AS
BEGIN
    BEGIN TRY
        DECLARE @EstadoActual BIT;

        IF @IdCliente IS NULL OR @Activo IS NULL
        BEGIN
            RAISERROR('Debe indicar un IdCliente y un estado Activo válidos.', 16, 1);
        END

        SELECT @EstadoActual = Activo
        FROM Cliente
        WHERE IdCliente = @IdCliente;

        IF @EstadoActual IS NULL
        BEGIN
            RAISERROR('No existe un cliente con el Id indicado.', 16, 1);
        END

        IF @EstadoActual = @Activo
        BEGIN
            IF @Activo = 0
                RAISERROR('El cliente ya se encuentra inactivo.', 16, 1);
            ELSE
                RAISERROR('El cliente ya se encuentra activo.', 16, 1);
        END

        UPDATE Cliente
        SET Activo = @Activo
        WHERE IdCliente = @IdCliente;

        SELECT
            IdCliente,Nombre, Apellido, Mail, Activo
        FROM Cliente
        WHERE IdCliente = @IdCliente;
    END TRY
    BEGIN CATCH
        RAISERROR('Ocurrió un error al intentar actualizar el estado del cliente', 16, 1);
    END CATCH
END;
GO

-- Procedimiento almacenado para registrar ventas 
CREATE PROCEDURE sp_RegistrarVenta
   @IdCliente             INT,
    @IdMedioDePago        INT,
    @IdProducto           INT,
    @Cantidad             INT,
    @PrecioUnitarioSinIva DECIMAL(16, 2),
    @AlicuotaIva          DECIMAL(16, 2) = 21.00,
    @IdDetallePromocion   INT = NULL,
    @Fecha                DATETIME = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @FechaVenta   DATETIME = ISNULL(@Fecha, GETDATE());
    DECLARE @SubtotalBase DECIMAL(16, 2) = CAST(ROUND(@Cantidad * @PrecioUnitarioSinIva, 2) AS DECIMAL(16, 2));
    DECLARE @TotalSinIva  DECIMAL(16, 2);
    DECLARE @TotalConIva  DECIMAL(16, 2);
    DECLARE @NuevoIdVenta INT;

    SET @TotalSinIva = dbo.fn_CalcularSubtotalConPromo(@SubtotalBase, @FechaVenta, @IdProducto, @IdDetallePromocion);
    SET @TotalConIva = dbo.fn_CalcularTotalConIva(1, @TotalSinIva, @AlicuotaIva);

    BEGIN TRY
        BEGIN TRANSACTION;

        INSERT INTO Venta (Fecha, TotalSinIva, TotalConIva, IdCliente, IdMedioDePago)
        VALUES (@FechaVenta, @TotalSinIva, @TotalConIva, @IdCliente, @IdMedioDePago);

        SET @NuevoIdVenta = SCOPE_IDENTITY();

        INSERT INTO Detalle_Venta (Cantidad, PrecioUnitarioSinIva, IdVenta, IdProducto, IdDetallePromocion)
        VALUES (@Cantidad, @PrecioUnitarioSinIva, @NuevoIdVenta, @IdProducto, @IdDetallePromocion);

        COMMIT TRANSACTION;

        SELECT
            @NuevoIdVenta AS IdVenta,
            @TotalSinIva  AS TotalSinIva,
            @TotalConIva  AS TotalConIva;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @MensajeError NVARCHAR(4000) = ERROR_MESSAGE();
        RAISERROR(@MensajeError, 16, 1);
    END CATCH;
END;
GO
