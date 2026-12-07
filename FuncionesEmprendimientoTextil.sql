-- Funciones

use DBEmprendimientoTextil;
GO

-- funcion para el calculo del iva en una venta
CREATE FUNCTION dbo.fn_CalcularTotalConIva(
    @Cantidad               INT,
    @PrecioUnitarioSinIva   DECIMAL(16, 2),
    @AlicuotaIva            DECIMAL(16, 2)
)
RETURNS DECIMAL(16, 2)
AS
BEGIN
    DECLARE @TotalSinIva DECIMAL(16, 2);
    DECLARE @TotalConIva DECIMAL(16, 2);

    SET @TotalSinIva = ROUND(@Cantidad * @PrecioUnitarioSinIva, 2);
    SET @TotalConIva = ROUND(@TotalSinIva * (1.00 + (@AlicuotaIva / 100.0)), 2);

    RETURN @TotalConIva;
END;
GO

-- funcion para cuando entra en vigor una promo activa
CREATE FUNCTION dbo.fn_CalcularSubtotalConPromo (
    @SubtotalBase        DECIMAL(16, 2),
    @FechaVenta          DATETIME,
    @IdProducto          INT,
    @IdDetallePromocion  INT
)
RETURNS DECIMAL(16, 2)
AS
BEGIN
    DECLARE @Resultado DECIMAL(16, 2) = @SubtotalBase;

    IF @IdDetallePromocion IS NULL
        RETURN @Resultado;

    DECLARE @ValorDescuento DECIMAL(16, 2);
    DECLARE @MontoMinimo    DECIMAL(16, 2);
    DECLARE @MontoMaximo    DECIMAL(16, 2);
    DECLARE @FechaInicio    DATETIME;
    DECLARE @FechaFin       DATETIME;
    DECLARE @PromoActiva    BIT;
    DECLARE @IdProductoPromo INT;

    SELECT
        @IdProductoPromo = dpr.IdProducto,
        @ValorDescuento  = pr.ValorDescuento,
        @MontoMinimo     = pr.MontoMinimo,
        @MontoMaximo     = pr.MontoMaximo,
        @FechaInicio     = pr.Fechainicio,
        @FechaFin        = pr.FechaFin,
        @PromoActiva     = pr.Activo
    FROM dbo.DetallePromociones dpr
    INNER JOIN dbo.Promocion pr ON dpr.IdPromocion = pr.IdPromocion
    WHERE dpr.IdDetallePromocion = @IdDetallePromocion;

    IF @IdProductoPromo = @IdProducto AND @PromoActiva = 1 AND @FechaVenta >= @FechaInicio AND @FechaVenta <= @FechaFin
       AND (@MontoMinimo IS NULL OR @SubtotalBase >= @MontoMinimo)
       AND (@MontoMaximo IS NULL OR @SubtotalBase <= @MontoMaximo)
    BEGIN
        SET @Resultado = CAST(ROUND(@SubtotalBase * (1.00 - (@ValorDescuento / 100.0)), 2) AS DECIMAL(16, 2));
    END;

    RETURN @Resultado;
END;
GO