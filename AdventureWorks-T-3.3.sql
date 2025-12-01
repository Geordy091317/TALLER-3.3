-- EJERCICIOS DE FUNCIONES DEFINIDAS POR EL USUARIO
-- FRANCO GEORDY VELASQUEZ HERRERA
-- 1/12/25
-- BASE DE DATOS AdventureWorks:

-- FUNCIONES ESCALARES:
-- EJERCICIO 1: Función escalar que devuelve el promedio de calificación del producto
DROP FUNCTION IF EXISTS promedio_calificacion_producto;
GO

CREATE FUNCTION promedio_calificacion_producto(@id_producto INT)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @promedio DECIMAL(5,2);

    SELECT @promedio = AVG(CAST(Rating AS DECIMAL(5,2)))
    FROM Production.ProductReview
    WHERE ProductID = @id_producto;

    RETURN @promedio;
END;
GO

SELECT dbo.promedio_calificacion_producto(709) AS promedio_calificacion;
GO

-- EJERCICIO 2: Función escalar que devuelve el precio de lista del producto
DROP FUNCTION IF EXISTS precio_actual_producto;
GO

CREATE FUNCTION precio_actual_producto(@id_producto INT)
RETURNS MONEY
AS
BEGIN
    DECLARE @precio MONEY;

    SELECT @precio = ListPrice
    FROM Production.Product
    WHERE ProductID = @id_producto;

    RETURN @precio;
END;
GO

SELECT dbo.precio_actual_producto(680) AS precio_actual;
GO

-- FUNCIONES TABLAS:
-- EJERCICIO 3: Función tabla que devuelve el inventario por ubicación del producto
DROP FUNCTION IF EXISTS inventario_por_producto;
GO

CREATE FUNCTION inventario_por_producto(@id_producto INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        pi.ProductID,
        l.Name AS Ubicacion,
        pi.Quantity
    FROM Production.ProductInventory pi
    INNER JOIN Production.Location l
        ON pi.LocationID = l.LocationID
    WHERE pi.ProductID = @id_producto
);
GO

SELECT * FROM inventario_por_producto(707);
GO

-- EJERCICIO 4: Función tabla que devuelve productos con su categoría y subcategoría
DROP FUNCTION IF EXISTS productos_con_categoria;
GO

CREATE FUNCTION productos_con_categoria()
RETURNS TABLE
AS
RETURN (
    SELECT 
        p.ProductID,
        p.Name AS Producto,
        ps.Name AS Subcategoria,
        pc.Name AS Categoria
    FROM Production.Product p
    LEFT JOIN Production.ProductSubcategory ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
    LEFT JOIN Production.ProductCategory pc
        ON ps.ProductCategoryID = pc.ProductCategoryID
);
GO

SELECT TOP 20 * FROM productos_con_categoria();
GO
