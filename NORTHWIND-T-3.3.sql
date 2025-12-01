-- EJERCICIOS DE FUNCIONES DEFINIDAS POR EL USUARIO
-- FRANCO GEORDY VELASQUEZ HERRERA
-- 1/12/25
-- BASE DE DATOS NORTHWIND:

-- FUNCIONES ESCALARES:
-- EJERCICIO 1: Funcion de tipo escalar que devuelve el nombre y apellido del empleado
drop function if exists dbo.fn_nombre_completo_empleado;
go
create function dbo.fn_nombre_completo_empleado (@id_empleado int)
returns nvarchar(100)
as
begin
    declare @Nombre_completo nvarchar(100);

    select @Nombre_completo = firstname + ' ' + lastname
    from employees
    where employeeid = @id_empleado;

    return @Nombre_completo;
end;
go
select dbo.fn_nombre_completo_empleado(5) as Nombre_completo;

-- EJERCICIO 2: Función de tipo escalar que devuelve el total gastado por el cliente

drop function if exists dbo.fn_total_gastado_cliente;
go
create function dbo.fn_total_gastado_cliente (@id_cliente nchar(5))
returns money
as
begin
    declare @Total money;

    select @Total = sum(od.unitprice * od.quantity * (1 - od.discount))
    from orders o
    inner join [order details] od
        on o.orderid = od.orderid
    where o.customerid = @id_cliente;

    return @Total;
end;
go
select dbo.fn_total_gastado_cliente('ALFKI') as Total_gastado;

-- FUNCIONES TABLAS
-- EJERCICIO 3: Función de tipo tabla que devuelve los productos con stock menor al valor indicado

DROP FUNCTION IF EXISTS productos_bajo_stock;
GO

CREATE FUNCTION productos_bajo_stock(@minimo INT)
RETURNS TABLE
AS
RETURN (
    SELECT 
        ProductID,
        ProductName,
        UnitsInStock
    FROM Products
    WHERE UnitsInStock < @minimo
);
GO

SELECT * FROM productos_bajo_stock(20);
GO

