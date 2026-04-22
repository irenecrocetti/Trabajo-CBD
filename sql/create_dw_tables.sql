
CREATE TABLE dim_fecha (
    id_fecha_dim SERIAL PRIMARY KEY,
    fecha_completa DATE UNIQUE NOT NULL,
    anio INT,
    mes INT,
    dia INT
);

CREATE TABLE dim_cliente (
    id_cliente_dim SERIAL PRIMARY KEY,
    id_cliente_orig INT,
    nombre VARCHAR(50),
    apellido1 VARCHAR(50),
    apellido2 VARCHAR(50),
    ciudad VARCHAR(50),
    provincia VARCHAR(50)
);

CREATE TABLE dim_libro (
    id_libro_dim SERIAL PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE,
    titulo_libro VARCHAR(200),
    nombre_autor VARCHAR(200),
    genero VARCHAR(50)
);

CREATE TABLE fact_ventas (
    id_venta_dim SERIAL PRIMARY KEY,
    id_cliente_dim INT,
    id_libro_dim INT,
    id_fecha_dim INT,
    cantidad INT,
    importe DECIMAL(10,2)
);
