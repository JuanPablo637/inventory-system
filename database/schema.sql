CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion TEXT
);

CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    codigo VARCHAR(50),
    nombre VARCHAR(150),
    descripcion TEXT,
    categoria_id INT,
    unidad_medida VARCHAR(20),
    stock_actual INT DEFAULT 0,
    stock_minimo INT DEFAULT 0,
    estado BOOLEAN DEFAULT TRUE
);

CREATE TABLE movimientos_inventario (
    id SERIAL PRIMARY KEY,
    producto_id INT,
    tipo_movimiento VARCHAR(20),
    cantidad INT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observacion TEXT
);