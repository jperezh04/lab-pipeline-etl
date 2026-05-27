DROP TABLE IF EXISTS fact_ventas;
DROP TABLE IF EXISTS dim_fecha;
DROP TABLE IF EXISTS dim_producto;
DROP TABLE IF EXISTS dim_cliente;
DROP TABLE IF EXISTS dim_canal;
DROP TABLE IF EXISTS dim_catalogo;

CREATE TABLE dim_fecha (
    date_key INTEGER PRIMARY KEY,
    fecha DATE NOT NULL,
    anio INTEGER,
    mes INTEGER,
    dia INTEGER,
    trimestre INTEGER
);

CREATE TABLE dim_producto (
    product_key INTEGER PRIMARY KEY,
    pcode VARCHAR(50),
    type VARCHAR(100),
    descrip VARCHAR(200),
    price NUMERIC(10,2),
    cost NUMERIC(10,2),
    supplier VARCHAR(200)
);

CREATE TABLE dim_cliente (
    customer_key INTEGER PRIMARY KEY,
    custnum VARCHAR(150)
);

CREATE TABLE dim_canal (
    channel_key INTEGER PRIMARY KEY,
    canal VARCHAR(50)
);

CREATE TABLE dim_catalogo (
    catalog_key INTEGER PRIMARY KEY,
    catalog VARCHAR(100)
);

CREATE TABLE fact_ventas (
    id_transaccion INTEGER,
    invoice NUMERIC(15,2),
    date_key INTEGER REFERENCES dim_fecha(date_key),
    product_key INTEGER REFERENCES dim_producto(product_key),
    customer_key INTEGER REFERENCES dim_cliente(customer_key),
    channel_key INTEGER REFERENCES dim_canal(channel_key),
    catalog_key INTEGER REFERENCES dim_catalogo(catalog_key),
    qty INTEGER
);
