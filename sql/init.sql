-- Base requerida: restaurante_ordenes_db
-- Crea tablas: clientes, ordenes, y tabla intermedia cliente_ordenes

CREATE TABLE IF NOT EXISTS clientes (
  id       SERIAL PRIMARY KEY,
  nombre   VARCHAR(255) NOT NULL,
  email    VARCHAR(255) UNIQUE NOT NULL,
  telefono VARCHAR(50)  NOT NULL
);

CREATE TABLE IF NOT EXISTS ordenes (
  id              SERIAL PRIMARY KEY,
  cliente_id      INT NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
  platillo_nombre VARCHAR(255) NOT NULL,
  notes           TEXT,
  estado          VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (estado IN ('pending','preparing','delivered')),
  creado          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS cliente_ordenes (
  cliente_id INT NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
  orden_id   INT NOT NULL REFERENCES ordenes(id)   ON DELETE CASCADE,
  PRIMARY KEY (cliente_id, orden_id)
);

CREATE INDEX IF NOT EXISTS idx_ordenes_cliente_id ON ordenes(cliente_id);
CREATE INDEX IF NOT EXISTS idx_cliente_ordenes_orden_id ON cliente_ordenes(orden_id);
