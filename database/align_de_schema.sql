SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.AddresDE', N'U') IS NOT NULL
   AND OBJECT_ID(N'dbo.AddressDE', N'U') IS NULL
    EXEC sp_rename N'dbo.AddresDE', N'AddressDE';

IF COL_LENGTH(N'dbo.ProductDE', N'Articyl') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Articyl', N'Article', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'ProductName') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.ProductName', N'Name', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Edinica') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Edinica', N'Unit', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Postavshik') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Postavshik', N'Supplier', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Proizvoditil') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Proizvoditil', N'Manufacturer', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Skidka') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Skidka', N'Discount', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Kolichestvo') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Kolichestvo', N'Quantity', N'COLUMN';
IF COL_LENGTH(N'dbo.ProductDE', N'Opisanie') IS NOT NULL
    EXEC sp_rename N'dbo.ProductDE.Opisanie', N'Description', N'COLUMN';

IF COL_LENGTH(N'dbo.AddressDE', N'ID_AddresDE') IS NOT NULL
    EXEC sp_rename N'dbo.AddressDE.ID_AddresDE', N'ID_AddressDE', N'COLUMN';
IF COL_LENGTH(N'dbo.AddressDE', N'KodIndex') IS NOT NULL
    EXEC sp_rename N'dbo.AddressDE.KodIndex', N'PostalCode', N'COLUMN';
IF COL_LENGTH(N'dbo.AddressDE', N'Gorod') IS NOT NULL
    EXEC sp_rename N'dbo.AddressDE.Gorod', N'City', N'COLUMN';
IF COL_LENGTH(N'dbo.AddressDE', N'Ylica') IS NOT NULL
    EXEC sp_rename N'dbo.AddressDE.Ylica', N'Street', N'COLUMN';
IF COL_LENGTH(N'dbo.AddressDE', N'Dom') IS NOT NULL
    EXEC sp_rename N'dbo.AddressDE.Dom', N'House', N'COLUMN';

IF COL_LENGTH(N'dbo.OrderDE', N'Numder') IS NOT NULL
    EXEC sp_rename N'dbo.OrderDE.Numder', N'OrderNumber', N'COLUMN';
IF COL_LENGTH(N'dbo.OrderDE', N'Kolichectvo') IS NOT NULL
    EXEC sp_rename N'dbo.OrderDE.Kolichectvo', N'Quantity', N'COLUMN';
IF COL_LENGTH(N'dbo.OrderDE', N'DoctavkaDate') IS NOT NULL
    EXEC sp_rename N'dbo.OrderDE.DoctavkaDate', N'DeliveryDate', N'COLUMN';
IF COL_LENGTH(N'dbo.OrderDE', N'ID_AddresDE') IS NOT NULL
    EXEC sp_rename N'dbo.OrderDE.ID_AddresDE', N'ID_AddressDE', N'COLUMN';
IF COL_LENGTH(N'dbo.OrderDE', N'CodePolycheni') IS NOT NULL
    EXEC sp_rename N'dbo.OrderDE.CodePolycheni', N'RecipientCode', N'COLUMN';

IF OBJECT_ID(N'dbo.FK_OrderDE_AddresDE', N'F') IS NOT NULL
    EXEC sp_rename N'dbo.FK_OrderDE_AddresDE', N'FK_OrderDE_AddressDE', N'OBJECT';

COMMIT TRANSACTION;
