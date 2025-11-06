-- RNO: RA2311047010112
CREATE DATABASE IF NOT EXISTS InventoryDB;
USE InventoryDB;
CREATE TABLE Supplier (
  Supplier_ID VARCHAR(10) PRIMARY KEY,
  Supplier_Name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Category (
  Category_ID VARCHAR(10) PRIMARY KEY,
  Category_Name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Location (
  Location_ID VARCHAR(10) PRIMARY KEY,
  Location_Name VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE Unit (
  Unit_ID VARCHAR(10) PRIMARY KEY,
  Unit_Name VARCHAR(20) UNIQUE NOT NULL
);
CREATE TABLE Item (
  Item_ID VARCHAR(20) PRIMARY KEY,
  Product_Name VARCHAR(100),
  Brand VARCHAR(100),
  Qty INT,
  Unit_Price DECIMAL(10,2),
  Reorder_Level INT,
  Last_Restock_Date DATE,
  Supplier_ID VARCHAR(10),
  Category_ID VARCHAR(10),
  Location_ID VARCHAR(10),
  Unit_ID VARCHAR(10),
  FOREIGN KEY (Supplier_ID) REFERENCES Supplier(Supplier_ID),
  FOREIGN KEY (Category_ID) REFERENCES Category(Category_ID),
  FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID),
  FOREIGN KEY (Unit_ID) REFERENCES Unit(Unit_ID)
);
CREATE TABLE Notifications (
  Notification_ID INT AUTO_INCREMENT PRIMARY KEY,
  Item_ID VARCHAR(20),
  Message VARCHAR(255),
  Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (Item_ID) REFERENCES Item(Item_ID)
);
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S001', 'Anandhi Traders');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S002', 'Arul Traders');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S003', 'Kaveri Foods');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S004', 'Lakshmi Agencies');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S005', 'Meenakshi Stores');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S006', 'Murugan Farms');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S007', 'Perumal Agencies');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S008', 'Selvi Enterprises');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S009', 'Shanthi Foods');
INSERT INTO Supplier (Supplier_ID, Supplier_Name) VALUES ('S010', 'Thirumalai Suppliers');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C001', 'Cooking Oils');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C002', 'Dairy');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C003', 'Fruits & Veggies');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C004', 'Home Care');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C005', 'Personal Care');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C006', 'Rice & Grains');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C007', 'Spices');
INSERT INTO Category (Category_ID, Category_Name) VALUES ('C008', 'Sweeteners');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L001', 'A1');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L002', 'A2');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L003', 'A4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L004', 'A5');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L005', 'B1');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L006', 'B3');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L007', 'B4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L008', 'B6');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L009', 'C1');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L010', 'C2');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L011', 'C3');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L012', 'C4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L013', 'C5');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L014', 'D1');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L015', 'D3');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L016', 'D4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L017', 'E2');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L018', 'E4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L019', 'E5');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L020', 'E6');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L021', 'F4');
INSERT INTO Location (Location_ID, Location_Name) VALUES ('L022', 'F5');
INSERT INTO Unit (Unit_ID, Unit_Name) VALUES ('U001', 'kg');
INSERT INTO Unit (Unit_ID, Unit_Name) VALUES ('U002', 'litre');
INSERT INTO Unit (Unit_ID, Unit_Name) VALUES ('U003', 'pack');
INSERT INTO Unit (Unit_ID, Unit_Name) VALUES ('U004', 'pcs');
INSERT INTO Item (Item_ID, Product_Name, Brand, Qty, Unit_Price, Reorder_Level, Last_Restock_Date, Supplier_ID, Category_ID, Location_ID, Unit_ID) VALUES ('G101', 'Idli Rice', 'Ponni', 135, 58.00, 22, '2025-08-10', 'S003', 'C006', 'L001', 'U001');
... (all 50 INSERTs follow) ...
DELIMITER $$
CREATE TRIGGER trg_low_stock AFTER UPDATE ON Item
FOR EACH ROW
BEGIN
  IF NEW.Qty < NEW.Reorder_Level THEN
    INSERT INTO Notifications (Item_ID, Message) VALUES (NEW.Item_ID, CONCAT('Stock for ', NEW.Product_Name, ' is low. Current Qty: ', NEW.Qty));
  END IF;
END$$
DELIMITER ;
