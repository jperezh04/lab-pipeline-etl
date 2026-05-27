# Pipeline ETL - Data Warehouse

Proyecto desarrollado para el laboratorio de Pipeline ETL del curso de Tópicos Avanzados en Base de Datos.

## Objetivo

Construir un pipeline ETL utilizando Python, Pandas y PostgreSQL/Supabase para integrar datos de ventas por catálogo y ventas web.

## Archivos utilizados

- Catalog_Orders.txt
- Web_Orders.txt
- Products.txt

## Proceso ETL

### Extracción
Se leen los archivos originales mediante Pandas, considerando que los datasets presentan distintos separadores y formatos.

### Transformación
Se limpian fechas, códigos de producto, categorías, cantidades y valores faltantes. Luego se integran las ventas de catálogo y web en una sola tabla de hechos.

### Carga
Los datos finales se cargan en PostgreSQL mediante Supabase, usando un modelo de Data Warehouse basado en esquema estrella.

## Tablas finales

Dimensiones:

- dim_fecha
- dim_producto
- dim_cliente
- dim_canal
- dim_catalogo

Tabla de hechos:

- fact_ventas

## Tecnologías utilizadas

- Python
- Pandas
- PostgreSQL
- Supabase
- SQLAlchemy
- Google Colab

## Ejecución

Instalar dependencias:

```bash
pip install -r requirements.txt
