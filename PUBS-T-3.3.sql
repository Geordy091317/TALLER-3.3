-- EJERCICIOS DE FUNCIONES DEFINIDAS POR EL USUARIO
-- FRANCO GEORDY VELASQUEZ HERRERA
-- 1/12/25
-- BASE DE DATOS PUBS:

-- FUNCIONES ESCALARES:
-- EJERCICIO 1: Función escalar que devuelve el precio con IGV (18%) de un libro

DROP FUNCTION IF EXISTS precio_con_igv;
GO

CREATE FUNCTION precio_con_igv (@idlibro VARCHAR(6))
RETURNS MONEY
AS
BEGIN
    DECLARE @precio MONEY;

    SELECT @precio = price * 1.18
    FROM titles
    WHERE title_id = @idlibro;

    RETURN @precio;
END;
GO

SELECT dbo.precio_con_igv('BU1032') AS precio_con_igv;
GO

-- FUNCIONES TABLAS:
-- EJERCICIO 2: Función de tabla que devuelve todos los libros por categoría

DROP FUNCTION IF EXISTS libros_por_categoria;
GO

CREATE FUNCTION libros_por_categoria (@categoria VARCHAR(12))
RETURNS TABLE
AS
RETURN (
    SELECT 
        title_id,
        title,
        type,
        price
    FROM titles
    WHERE type = @categoria
);
GO

SELECT * FROM libros_por_categoria('business');
GO
-- EJERCICIO 3: Función de tabla que devuelve los autores y sus libros asociados

DROP FUNCTION IF EXISTS autores_y_libros;
GO

CREATE FUNCTION autores_y_libros ()
RETURNS TABLE
AS
RETURN (
    SELECT 
        a.au_id,
        a.au_lname,
        a.au_fname,
        t.title
    FROM authors a
    INNER JOIN titleauthor ta ON a.au_id = ta.au_id
    INNER JOIN titles t ON ta.title_id = t.title_id
);
GO

SELECT * FROM autores_y_libros();
GO
