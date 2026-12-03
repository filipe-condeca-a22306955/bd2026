/*
USE BikeStores;

CREATE TABLE production.ProductInsertLog (
    LogID INT IDENTITY PRIMARY KEY,
    ProductID INT NOT NULL,
    ProductName NVARCHAR(255) NOT NULL,
    InsertedAt DATETIME DEFAULT GETDATE()
);


*/
CREATE TRIGGER trgAfterInsertOnProductionProducts
ON production.products
AFTER INSERT
AS
BEGIN
    -- Insert details into the logging table
    INSERT INTO production.ProductInsertLog (ProductID, ProductName, InsertedAt)
    SELECT product_id, product_name, GETDATE()
    FROM Inserted;
END;
