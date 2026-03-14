# API Predios Node.js

API REST desarrollada con Node.js, Express y MySQL para gestionar predios utilizando arquitectura MVC.

## Tecnologías utilizadas
- Node.js
- Express
- MySQL
- mysql2
- CORS

## Estructura del proyecto

src
- config
  - db.js
- controllers
  - predioController.js
- models
  - predioModel.js
- routes
  - predioRoutes.js
- app.js

## Instalación

1. Clonar el repositorio

git clone https://github.com/Crisss09-eng/cracionApi.git

2. Entrar al proyecto

cd api_predios_node

3. Instalar dependencias

npm install

4. Ejecutar el servidor

node src/app.js

El servidor se ejecutará en:

http://localhost:3000

## Base de datos

Crear la base de datos en MySQL:

```sql
CREATE DATABASE predios_db;

USE predios_db;

CREATE TABLE predios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  identificacion VARCHAR(50),
  descripcion VARCHAR(100),
  area INT,
  direccion VARCHAR(100),
  status_activo VARCHAR(50),
  fotografia VARCHAR(255),
  observaciones TEXT,
  avaluo_catastral DECIMAL(12,2)
);