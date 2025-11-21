USE northwind;

SELECT * FROM suppliers ORDER BY SupplierID DESC;

-- 1. Add a new supplier.
INSERT INTO suppliers ( `SupplierID`, `CompanyName`, `ContactName`, `ContactTitle`, `Address`, `City`, `PostalCode`, `Country`, `Phone`)
VALUES (30,"Bones Coffee Company","Mr. Coffee coffee","Marketing Manager","100 example road","Pittsburgh","15234","United States","412-999-9999");
-- 2. Add a new product provided by that supplier

INSERT INTO products
(`ProductID`,
`ProductName`,
`SupplierID`,
`CategoryID`,
`QuantityPerUnit`,
`UnitPrice`,
`UnitsInStock`,
`UnitsOnOrder`,
`ReorderLevel`,
`Discontinued`)
VALUES
(78,"Red Velvet Coffee",30,1,"6 - 1 lb pkgs.",1.5000,12,2,0,0);

-- 3. List all products and their suppliers.
SELECT 
ProductID,
ProductName,
p.SupplierID,
UnitPrice,
CompanyName
FROM products p
JOIN suppliers s ON p.SupplierID = s.SupplierID
ORDER BY ProductID DESC;
-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice*1.15
WHERE ProductID = 78;

SELECT 
ProductID,
ProductName,
p.SupplierID,
UnitPrice,
CompanyName
FROM products p
JOIN suppliers s ON p.SupplierID = s.SupplierID
ORDER BY ProductID DESC;

-- 5. List the products and prices of all products from that supplier.
SELECT 
ProductName,
p.SupplierID,
UnitPrice,
CompanyName
FROM products p
JOIN suppliers s ON p.SupplierID = s.SupplierID
WHERE s.SupplierID = 30
ORDER BY p.ProductID DESC;

-- 6. Delete the new product.
DELETE FROM products
WHERE ProductID = 78;

-- 7. Delete the new supplier.
DELETE FROM suppliers
WHERE SupplierID = 30;

-- 8. List all products.
SELECT * FROM products;

-- 9. List all suppliers.
SELECT * FROM suppliers;