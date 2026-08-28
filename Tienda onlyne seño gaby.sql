CREATE DATABASE TiendaOnlineRopa_brillos;
use TiendaOnlineRopa_brillos;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(15)
);

CREATE TABLE productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    fecha_pedido DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);


CREATE TABLE detalles_pedido (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);



INSERT INTO clientes (nombre, email, telefono) VALUES
('Merary', 'merary23@email.com', '9253-4893'),
('Lissy', 'Lissssy@email.com', '9835-9845'),
('Saget', 'guerra@email.com', '7555-8888'),
('Alejandro', 'coreaa@email.com', '3526-5645'),
('Charlie', 'Sanchez@email.com', '8894-3345');

INSERT INTO productos (nombre_producto, categoria, precio) VALUES
('Camiseta Hello Kitty rosa', 'Ropa', 7.50),
('Camiseta Hello Kitty negra', 'Ropa', 7.50),
('Pantalón baggy celeste', 'Ropa', 20.00),
('Botas Timberland basicas', 'Calzado', 85.00),
('Chaqueta F1 Ferrary', 'Ropa', 75.00);


INSERT INTO pedidos (id_cliente, fecha_pedido) VALUES
(1, '2026-05-15'),
(2, '2026-05-15'),
(3, '2026-07-29'),
(1, '2026-08-02'),
(5, '2026-08-08');

INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 7.50),  
(2, 2, 1, 7.50),  
(3, 3, 1, 20.00),  
(4, 4, 1, 85.00),  
(5, 5, 1, 75.00);  

select*from  