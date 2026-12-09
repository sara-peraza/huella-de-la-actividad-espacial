DROP DATABASE IF EXISTS almacen_espacial;
CREATE DATABASE almacen_espacial CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE almacen_espacial;

-- dimensiones
CREATE TABLE dim_fecha (
    fecha_key INT PRIMARY KEY, fecha DATE NOT NULL UNIQUE, anio SMALLINT NOT NULL, mes TINYINT NOT NULL CHECK (mes BETWEEN 1 AND 12));

CREATE TABLE dim_cohete (cohete_key INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(60) NOT NULL UNIQUE, familia VARCHAR(60));

CREATE TABLE dim_base (
    base_key INT AUTO_INCREMENT PRIMARY KEY, codigo VARCHAR(20) NOT NULL UNIQUE, nombre VARCHAR(120), pais VARCHAR(80), pais_nombre VARCHAR(120),
    latitud DECIMAL(8,4), longitud DECIMAL(8,4));

CREATE TABLE dim_tipo_objeto (
    tipo_key TINYINT PRIMARY KEY, codigo CHAR(1) NOT NULL UNIQUE, nombre VARCHAR(40) NOT NULL, es_basura BOOLEAN NOT NULL);
-- hechos

CREATE TABLE fact_lanzamiento (
    launch_tag VARCHAR(10) PRIMARY KEY, fecha_key INT NOT NULL, cohete_key INT NOT NULL, base_key INT NOT NULL, bc_t DECIMAL(12,6),
    co_t DECIMAL(12,6), co2_t DECIMAL(12,6), h2o_t DECIMAL(12,6), al2o3_t DECIMAL(12,6), cly_t DECIMAL(12,6), nox_t DECIMAL(12,6),
    emision_atipica BOOLEAN NOT NULL DEFAULT FALSE, sustancias_atipicas VARCHAR(100),
    FOREIGN KEY (fecha_key) REFERENCES dim_fecha (fecha_key), FOREIGN KEY (cohete_key) REFERENCES dim_cohete (cohete_key),
    FOREIGN KEY (base_key) REFERENCES dim_base (base_key));
CREATE TABLE fact_reentrada (
    reentrada_id INT AUTO_INCREMENT PRIMARY KEY, cospar_id VARCHAR(12) NOT NULL, cospar_lanzamiento VARCHAR(8), pieza VARCHAR(4),
    nombre_objeto VARCHAR(120), fecha_key INT NOT NULL, tipo_key TINYINT NOT NULL,
    jcat VARCHAR(10), al2o3_t DECIMAL(12,6), nox_t DECIMAL(12,6), bc_t DECIMAL(12,6), hcl_t DECIMAL(12,6), cl_t DECIMAL(12,6),
    FOREIGN KEY (fecha_key) REFERENCES dim_fecha (fecha_key), FOREIGN KEY (tipo_key) REFERENCES dim_tipo_objeto (tipo_key));
CREATE TABLE fact_objeto_orbita (
    jcat VARCHAR(10) PRIMARY KEY, fecha_corte_key INT NOT NULL, tipo_key TINYINT NOT NULL, region_orbital VARCHAR(20) NOT NULL,
    masa_kg DECIMAL(12,3), calidad_masa VARCHAR(30), categoria_masa VARCHAR(30), masa_atipica BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (fecha_corte_key) REFERENCES dim_fecha (fecha_key), FOREIGN KEY (tipo_key) REFERENCES dim_tipo_objeto (tipo_key));
-- valores fijos
INSERT INTO dim_tipo_objeto (tipo_key, codigo, nombre, es_basura) VALUES
    (1, 'A', 'Satélite activo',   FALSE),
    (2, 'P', 'Satélite inactivo', TRUE),
    (3, 'R', 'Etapa de cohete',   TRUE),
    (4, 'D', 'Fragmento',         TRUE),
    (5, 'C', 'Componente',        TRUE);