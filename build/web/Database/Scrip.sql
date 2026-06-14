Create database Tienda;

Use Tienda;

SELECT * FROM Productos;

CREATE TABLE Productos (
  Id int auto_increment PRIMARY KEY,
  Nombre varchar(50) NOT NULL,
  Precio decimal(10,2),
  Stock int
);
DELETE FROM Productos WHERE Id = 7;
INSERT INTO Productos (Nombre, Precio, Stock)
VALUES
('Laptop Lenovo', 850.99, 10),
('Mouse Logitech', 25.50, 50),
('Teclado Mecánico', 75.99, 30),
('Monitor Samsung 24"', 180.00, 15),
('Memoria USB 64GB', 12.75, 100);