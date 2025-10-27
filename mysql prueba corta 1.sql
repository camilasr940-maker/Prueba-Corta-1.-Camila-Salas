CREATE DATABASE IF NOT EXISTS crud_jsp_db;
USE crud_jsp_db;


CREATE TABLE libros (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    autor VARCHAR(255) NOT NULL,
    sinopsis TEXT,
    imagen_url VARCHAR(500) -- Campo para la URL o ruta de la imagen
);


INSERT INTO libros (titulo, autor, sinopsis, imagen_url) VALUES 
('Cien años de soledad', 'Gabriel García Márquez', 'Una saga familiar en Macondo.', 'https://picsum.photos/id/237/200/300');