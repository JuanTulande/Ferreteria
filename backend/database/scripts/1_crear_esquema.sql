CREATE DATABASE facturacion_local
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    CONNECTION LIMIT = -1;

COMMENT ON DATABASE facturacion_local
    IS 'base de datos de facturacion 2.0 local';
	
CREATE USER facturacion PASSWORD 'CAMBIAR_PASSWORD';
GRANT ALL PRIVILEGES ON DATABASE facturacion_local to facturacion;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO facturacion;	
GRANT ALL PRIVILEGES ON ALL sequences IN SCHEMA public TO facturacion;
commit;

COPY (select gp.nombre, pro.producto_id, pro.nombre, pro.codigo_barras, pro.costo_publico  from producto pro inner join grupo gp on pro.grupo_id = gp.grupo_id) to 'productos.csv' delimiter ',' csv header;