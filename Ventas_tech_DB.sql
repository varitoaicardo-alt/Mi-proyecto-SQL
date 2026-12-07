CREATE DATABASE Ventas_tech_db;

GO

USE Ventas_tech_db;

GO

-- === SECCIÓN 1: DROP ===

DROP TABLE IF EXISTS Ventas;
DROP TABLE IF EXISTS Productos;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Categorias;
DROP TABLE IF EXISTS Territorios;


-- === SECCIÓN 2: CREATE TABLES ===

CREATE TABLE Categorias (
Id_categoria INT PRIMARY KEY,
Nombre_categoria VARCHAR (50) NOT NULL,
Descripcion VARCHAR (200) 
)

CREATE TABLE Territorios (
Id_territorios INT PRIMARY KEY,
Region VARCHAR (60) NOT NULL,
Pais VARCHAR (60) NOT NULL,
Zona VARCHAR (60) 
)

CREATE TABLE Clientes (
Id_cliente INT PRIMARY KEY,
Id_territorios INT,
Nombre VARCHAR (100) NOT NULL,
Email VARCHAR (100) UNIQUE,
Ciudad VARCHAR (50), 
Fecha_registro DATE NOT NULL

CONSTRAINT FK_Clientes_Territorios FOREIGN KEY (Id_territorios) REFERENCES Territorios(Id_territorios)
)

CREATE TABLE Productos (
Id_producto INT PRIMARY KEY,
Nombre_producto VARCHAR (100) NOT NULL,
Id_categoria INT, 
Precio  DECIMAL (10,2) NOT NULL,
Stock INT DEFAULT 0,
Activo BIT DEFAULT 1,

CONSTRAINT FK_Productos_Categorias FOREIGN KEY (Id_categoria) REFERENCES Categorias(Id_categoria)
) 

CREATE TABLE Ventas (
Id_venta INT PRIMARY KEY,
Id_cliente INT,
Id_producto INT,
Cantidad INT NOT NULL,
Precio_unitario DECIMAL (10,2) NOT NULL,
Fecha_venta DATE NOT NULL,

CONSTRAINT FK_Ventas_Clientes FOREIGN KEY (Id_cliente) REFERENCES Clientes(Id_cliente),
CONSTRAINT FK_Ventas_Productos FOREIGN KEY (Id_producto) REFERENCES Productos(id_producto)

)

-- === SECCIÓN 3: INSERT DATA ===

-- 1. CATEGORIAS
INSERT INTO Categorias (Id_categoria, Nombre_categoria, Descripcion) VALUES 
(1, 'Computacion', 'Laptops, PCs y Monitores'),
(2, 'Accesorios', 'Perifericos y Complementos'),
(3, 'Audio', 'Auriculares y Parlantes'),
(4, 'Almacenamiento', 'Discos y Memorias');

-- 2. CLIENTES
INSERT INTO Clientes (Id_cliente,Id_territorios, Nombre, Email, Ciudad, Fecha_registro) VALUES
(1, 3, 'Maria Lopez', 'maria@mail.com', 'Buenos Aires', '2024-01-05'),
(2, 2, 'Carlos Ruiz', 'carlos@mail.com', 'Cordoba', '2024-01-10'),
(3, 3,'Ana Gomez', 'ana@mail.com', 'Rosario', '2024-02-01'),
(4, 4,'Pedro Sanz', 'pedro@mail.com', 'Mendoza', '2024-02-15'),
(5, 1,'Laura Torres', 'laura@mail.com', 'Tucuman', '2024-03-01');

-- 3. PRODUCTOS
INSERT INTO Productos (Id_producto, Nombre_producto, Id_categoria, Precio, Stock, Activo) VALUES
(1, 'Laptop Pro 15', 1, 1200.00, 15, 1),
(2, 'Mouse Inalambrico', 2, 28.00, 80, 1),
(3, 'Monitor 4K 27', 1, 450.00, 12,1),
(4, 'Auriculares BT Pro', 3, 120.00, 35, 1),
(5, 'SSD Externo 1TB', 4, 130.00, 18, 1),
(6, 'Teclado Mecanico', 2, 95.00, 40, 1);

-- 4. VENTAS
INSERT INTO Ventas (Id_venta, Id_cliente, Id_producto, Cantidad, Precio_unitario, Fecha_venta) VALUES
(1, 1, 1, 2, 1200.00, '2024-03-05'),
(2, 2, 2, 5, 28.00, '2024-03-06'),
(3, 3, 3, 1, 450.00, '2024-03-07'),
(4, 1, 4, 2, 120.00, '2024-03-08'),
(5, 4, 5, 3, 130.00, '2024-03-10'),
(6, 2, 6, 4, 95.00, '2024-03-11'),
(7, 5, 1, 1, 1200.00, '2024-03-12'),
(8, 3, 2, 8, 28.00, '2024-03-13'),
(9, 4, 4, 1, 120.00, '2024-03-14'),
(10, 5, 3, 2, 450.00, '2024-03-15');

-- 4. TERRITORIOS
INSERT INTO Territorios (Id_territorios, Region, Pais, Zona) VALUES
(1, 'Norte', 'Argentina', ''),
(2, 'Centro', 'Argentina', ''),
(3, 'Centro-Este', 'Argentina', ''),
(4, 'Centro-Oeste', 'Argentina', '');

-- === SECCIÓN 4: VALIDACION ===

SELECT * FROM Categorias;
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Ventas;
SELECT * FROM Territorios;

