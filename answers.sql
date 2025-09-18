USE salesDB;

/* Create the new 'Orders' table
 to store order-specific information.
 */
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(255)
);


/* Populate the 'Orders' table using distinct values
 from the original table.
 */

-- USE DISTINCT keyword here to avoid inserting duplicate rows.
INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT
    OrderID,
    CustomerName
FROM
    OrderDetails;


/* Create the new 'OrderItems' table
 to store the product details for each order.
 */
 
-- The primary key is a composite of OrderID and Product.
-- OrderID is also a foreign key that references the 'Orders' table.
CREATE TABLE OrderItems (
    OrderID INT,
    Product VARCHAR(255),
    Quantity INT,
    PRIMARY KEY (OrderID, Product),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


-- Populate the 'OrderItems' table with the remaining data.
INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT
    OrderID,
    Product,
    Quantity
FROM
    OrderDetails;


/* Drop the old, unnormalized table.
 after verifying that the new tables are correct.
 */
DROP TABLE OrderDetails;