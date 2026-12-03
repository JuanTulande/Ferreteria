--
-- PostgreSQL database dump
--

-- Dumped from database version 13.1
-- Dumped by pg_dump version 13.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: abono; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.abono (
    abono_id integer NOT NULL,
    documento_id integer,
    tipo_pago_id integer,
    usuario_id integer,
    cantidad numeric,
    fecha_ingreso timestamp without time zone,
    cierre_diario smallint
);


--
-- Name: activacion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.activacion (
    activacion_id smallint NOT NULL,
    nombre character varying(100),
    descripcion character varying(200)
);


--
-- Name: s_activacion_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_activacion_usuario
    START WITH 200
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: activacion_usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.activacion_usuario (
    activacion_usuario_id integer DEFAULT nextval('public.s_activacion_usuario'::regclass) NOT NULL,
    activacion_id smallint,
    usuario_id integer,
    estado character varying(1),
    fecha_registro timestamp without time zone,
    fecha_actualiza timestamp without time zone
);


--
-- Name: bono; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bono (
    bono_id integer NOT NULL,
    vehiculo_id integer,
    tipo_bono_id smallint,
    usuario_id integer,
    documento_id bigint,
    empresa_id integer,
    observacion character varying(300),
    total numeric,
    estado character varying(20),
    fecha_registro timestamp without time zone,
    fecha_uso timestamp without time zone
);


--
-- Name: campo_inventario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.campo_inventario (
    campo_inventario_id smallint NOT NULL,
    nombre character varying(100),
    descripcion character varying(200)
);


--
-- Name: s_campo_inventario_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_campo_inventario_usuario
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: campo_inventario_usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.campo_inventario_usuario (
    campo_inventario_usuario_id integer DEFAULT nextval('public.s_campo_inventario_usuario'::regclass) NOT NULL,
    campo_inventario_id smallint,
    usuario_id integer
);


--
-- Name: ciudad; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ciudad (
    ciudad_id integer NOT NULL,
    nombre character varying(50),
    departamento_id smallint
);


--
-- Name: s_cliente; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_cliente
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cliente; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cliente (
    cliente_id integer DEFAULT nextval('public.s_cliente'::regclass) NOT NULL,
    empresa_id integer,
    tipo_identificacion_id smallint,
    fact_tipo_empresa_id smallint,
    nombre character varying(50),
    razon_social character varying(100),
    digito_verificacion character varying(1),
    segundo_nombre character varying(50),
    apellidos character varying(50),
    segundo_apellido character varying(50),
    documento character varying(30),
    ciudad_id integer,
    barrio character varying(50),
    direccion character varying(50),
    celular character varying(20),
    fijo character varying(20),
    fecha_registro timestamp without time zone,
    cumpleanos timestamp without time zone,
    credito_activo smallint,
    cupo_credito numeric,
    retencion numeric,
    mail character varying(100)
);


--
-- Name: configuracion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.configuracion (
    configuracion_id smallint NOT NULL,
    empresa_id integer,
    server smallint,
    fecha_combinada smallint,
    impresion_continua smallint,
    nombre_producto_largo smallint,
    guardar_facturas smallint,
    gramera smallint,
    num_impresion smallint
);


--
-- Name: COLUMN configuracion.fecha_combinada; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.configuracion.fecha_combinada IS 'campo que controla el nicio del dia, si es = 1 el dia comienza a las 5.59 y termina a las 6.00 del otro dia';


--
-- Name: COLUMN configuracion.impresion_continua; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.configuracion.impresion_continua IS 'campo para controla la impresion de los reportes despues de que se imprima el cuadre de caja(pedido por martin regifo)';


--
-- Name: COLUMN configuracion.nombre_producto_largo; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.configuracion.nombre_producto_largo IS 'este campo controla si se requiere mas espacio en la descripcion de la factura pero en dos lineas o mas corto pero en una sola linea';


--
-- Name: COLUMN configuracion.guardar_facturas; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.configuracion.guardar_facturas IS 'este campo controla si se guardan las facturas e informes en disco';


--
-- Name: COLUMN configuracion.gramera; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.configuracion.gramera IS 'este campo controla que tipo y marca de gramera se utiliza';


--
-- Name: control_inventario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.control_inventario (
    control_inventario_id integer NOT NULL,
    producto_id integer,
    nombre character varying(200),
    empresa_id integer,
    inicial integer,
    entrada integer,
    venta numeric,
    fecha_cierre timestamp without time zone
);


--
-- Name: departamento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.departamento (
    departamento_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: s_documento; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_documento
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documento (
    documento_id bigint DEFAULT nextval('public.s_documento'::regclass) NOT NULL,
    tipo_documento_id smallint,
    nota_id bigint,
    empresa_id integer,
    proveedor_id integer,
    usuario_id integer,
    cliente_id integer,
    resolucion_empresa_id smallint,
    empleado_id smallint,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    fecha_entrega timestamp without time zone,
    consecutivo_dian character varying(20),
    impreso smallint,
    total numeric,
    excento numeric,
    gravado numeric,
    iva numeric,
    cierre_diario smallint,
    detalle_entrada character varying(50),
    mac character varying(100),
    saldo numeric,
    peso_total numeric,
    descuento numeric,
    cambio numeric,
    iva_5 numeric,
    iva_19 numeric,
    base_5 numeric,
    base_19 numeric,
    retefuente numeric,
    interes numeric,
    total_costo numeric,
    letra_consecutivo character varying(10),
    anulado smallint,
    descripcion_cliente character varying(1000),
    descripcion_trabajador character varying(1000),
    modelo_marca_id integer,
    linea_vehiculo character varying(20),
    impresora character varying(20),
    invoice_id smallint,
    cufe character varying(500),
    qrcode character varying(500),
    peso_cotero numeric,
    fecha_vencimiento timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: COLUMN documento.descripcion_cliente; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documento.descripcion_cliente IS 'este campo controla la informacion sobre el trabajo dada por el cliente';


--
-- Name: COLUMN documento.descripcion_trabajador; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documento.descripcion_trabajador IS 'este campo controla la informacion sobre el trabajo dada por el trabajador';


--
-- Name: s_documento_detalle; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_documento_detalle
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documento_detalle; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documento_detalle (
    documento_detalle_id bigint DEFAULT nextval('public.s_documento_detalle'::regclass) NOT NULL,
    documento_id bigint,
    producto_id integer,
    fecha_registro timestamp without time zone,
    cantidad numeric,
    estado smallint,
    parcial numeric,
    unitario numeric,
    impreso_comanda numeric,
    descripcion character varying(200),
    url_foto character varying(250),
    impuesto_producto numeric,
    saldo numeric
);


--
-- Name: COLUMN documento_detalle.impreso_comanda; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.documento_detalle.impreso_comanda IS 'este campo controla cuando el producto esta en algula lista, si es ya se imprimio en como comanda';


--
-- Name: s_documento_invoice; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_documento_invoice
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documento_invoice; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documento_invoice (
    documento_invoice_id integer DEFAULT nextval('public.s_documento_invoice'::regclass) NOT NULL,
    documento_id bigint,
    invoice_id smallint,
    fecha_registro timestamp without time zone,
    mensaje character varying(500),
    status character varying(20)
);


--
-- Name: s_documento_nota; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_documento_nota
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documento_nota; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documento_nota (
    documento_nota_id integer DEFAULT nextval('public.s_documento_nota'::regclass) NOT NULL,
    documento_id bigint,
    nota_id bigint,
    fecha_registro timestamp without time zone,
    estado character varying(1)
);


--
-- Name: s_documento_orden; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_documento_orden
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documento_orden; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documento_orden (
    documento_orden_id bigint DEFAULT nextval('public.s_documento_orden'::regclass) NOT NULL,
    documento_id bigint,
    orden_id bigint
);


--
-- Name: s_empleado; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_empleado
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: empleado; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.empleado (
    empleado_id smallint DEFAULT nextval('public.s_empleado'::regclass) NOT NULL,
    empresa_id smallint,
    nombre character varying(100),
    apellido character varying(100),
    telefono character varying(20),
    identificacion character varying(20),
    estado smallint,
    pago_empleado_id smallint,
    porcentaje_pago smallint,
    porcentaje_descuento smallint,
    sueldo numeric,
    pago_admin numeric
);


--
-- Name: empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.empresa (
    empresa_id smallint NOT NULL,
    tipo_empresa_id smallint,
    estado_empresa_id smallint,
    nombre character varying(50),
    represente character varying(100),
    nit character varying(20),
    digito_verificacion character varying(1),
    regimen character varying(20),
    direccion character varying(50),
    barrio character varying(50),
    ciudad character varying(50),
    departamento character varying(50),
    telefono_fijo character varying(50),
    cel character varying(11),
    slogan character varying(100),
    impuesto character varying(12),
    actividad_economica character varying(100),
    url_logo character varying(500),
    correo character varying(50)
);


--
-- Name: estado_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.estado_empresa (
    estado_empresa_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: fact_tipo_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.fact_tipo_empresa (
    fact_tipo_empresa_id smallint NOT NULL,
    nombre character varying(50),
    codigo character varying(10)
);


--
-- Name: s_grupo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_grupo
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: grupo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.grupo (
    grupo_id smallint DEFAULT nextval('public.s_grupo'::regclass) NOT NULL,
    empresa_id integer,
    nombre character varying(50)
);


--
-- Name: s_impresora_empresa; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_impresora_empresa
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: impresora_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.impresora_empresa (
    impresora_empresa_id integer DEFAULT nextval('public.s_impresora_empresa'::regclass) NOT NULL,
    empresa_id integer,
    tipo_impresion_id smallint,
    numero_impresora smallint,
    nombre_impresora character varying(100)
);


--
-- Name: informe_mensual; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.informe_mensual (
    informe_mensual_id integer NOT NULL,
    empresa_id smallint,
    costo_enventario_inicial numeric,
    iva_enventario_inicial numeric,
    compras numeric,
    iva_compras numeric,
    ventas numeric,
    iva_ventas numeric,
    costo_ventas numeric,
    costo_remisiones numeric,
    costo_entradas numeric,
    costo_salidas numeric,
    costo_devoluciones_venta numeric,
    costo_devoluciones_compra numeric,
    utilidad_bruta_mes numeric,
    inventario_final numeric,
    fecha_informe timestamp without time zone,
    fecha_ingreso timestamp without time zone,
    cierre_mensual smallint
);


--
-- Name: invoice; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.invoice (
    invoice_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: s_marca; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_marca
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: marca; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marca (
    marca_id integer DEFAULT nextval('public.s_marca'::regclass) NOT NULL,
    empresa_id integer,
    nombre character varying(50)
);


--
-- Name: marca_vehiculo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.marca_vehiculo (
    marca_vehiculo_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: menu; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.menu (
    menu_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: modelo_marca; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.modelo_marca (
    modelo_marca_id integer NOT NULL,
    nombre character varying(100),
    marca_vehiculo_id smallint
);


--
-- Name: s_opcion_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_opcion_usuario
    START WITH 200
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: opcion_usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.opcion_usuario (
    opcion_usuario_id integer DEFAULT nextval('public.s_opcion_usuario'::regclass) NOT NULL,
    sub_menu_id smallint,
    usuario_id integer,
    estado character varying(1),
    fecha_registro timestamp without time zone
);


--
-- Name: pago_empleado; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pago_empleado (
    pago_empleado_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: pagos_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pagos_empresa (
    pagos_empresa_id integer NOT NULL,
    empresa_id smallint,
    fecha_vencimiento timestamp without time zone,
    nombre character varying(50),
    fecha_registro timestamp without time zone
);


--
-- Name: s_producto; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_producto
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: producto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.producto (
    producto_id integer DEFAULT nextval('public.s_producto'::regclass) NOT NULL,
    grupo_id smallint,
    sub_grupo_id smallint,
    empresa_id smallint,
    marca_id smallint,
    proveedor_id smallint,
    fecha_registro timestamp without time zone,
    fecha_vencimiento timestamp without time zone,
    costo numeric,
    costo_publico numeric,
    impuesto numeric,
    stock_min numeric,
    stock_max numeric,
    codigo_barras character varying(200),
    peso numeric,
    balanza smallint,
    nombre character varying(200),
    cantidad numeric,
    unidad character varying(20),
    promo smallint,
    pub_promo numeric,
    estado smallint,
    kg_promo numeric,
    utilidad_sugerida numeric,
    porcentaje_venta numeric,
    sub_producto smallint,
    impreso_comanda smallint,
    varios smallint,
    granel smallint,
    registro_sanitario character varying(200),
    lote character varying(200),
    cum character varying(200),
    laboratorio character varying(200)
);


--
-- Name: s_producto_empleado; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_producto_empleado
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: producto_empleado; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.producto_empleado (
    producto_empleado_id smallint DEFAULT nextval('public.s_producto_empleado'::regclass) NOT NULL,
    empleado_id smallint,
    valor numeric,
    cierre_diario smallint,
    concepto_producto character varying(50),
    fecha_registro timestamp without time zone
);


--
-- Name: s_producto_precios; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_producto_precios
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: producto_precios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.producto_precios (
    producto_precios_id integer DEFAULT nextval('public.s_producto_precios'::regclass) NOT NULL,
    producto_id integer,
    precio_2 numeric,
    precio_3 numeric,
    precio_4 numeric,
    precio_5 numeric,
    precio_6 numeric,
    precio_7 numeric,
    precio_8 numeric,
    precio_9 numeric,
    precio_10 numeric
);


--
-- Name: proporcion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.proporcion (
    proporcion_id smallint NOT NULL,
    base integer,
    variable integer,
    contador_factura integer,
    contador_remision integer,
    rango_par_a numeric,
    rango_par_b numeric,
    rango_impar_a numeric,
    rango_impar_b numeric,
    empresa_id smallint
);


--
-- Name: s_proveedor; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_proveedor
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: proveedor; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.proveedor (
    proveedor_id integer DEFAULT nextval('public.s_proveedor'::regclass) NOT NULL,
    ciudad_id integer,
    empresa_id integer,
    tipo_identificacion_id smallint,
    nombre character varying(100),
    segundo_nombre character varying(50),
    apellidos character varying(100),
    segundo_apellido character varying(50),
    documento character varying(30),
    barrio character varying(50),
    direccion character varying(50),
    celular numeric,
    fijo numeric,
    fecha_registro timestamp without time zone,
    credito_activo smallint,
    cupo_credito numeric,
    retencion numeric,
    base_retencion numeric,
    mail character varying(100)
);


--
-- Name: resolucion_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.resolucion_empresa (
    resolucion_empresa_id smallint NOT NULL,
    empresa_id smallint,
    tipo_resolucion_id smallint,
    nombre character varying(50),
    resolucion_dian character varying(60),
    letra_consecutivo character varying(10),
    autorizacion_desde integer,
    autorizacion_hasta integer,
    fecha_resolucion timestamp without time zone,
    consecutivo integer,
    t_factura character varying(30)
);


--
-- Name: responsabilidad_fiscal; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.responsabilidad_fiscal (
    responsabilidad_fiscal_id smallint NOT NULL,
    codigo smallint,
    nombre character varying(150),
    estado smallint
);


--
-- Name: responsabilidad_fiscal_cliente; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.responsabilidad_fiscal_cliente (
    responsabilidad_fiscal_cliente_id smallint NOT NULL,
    cliente_id integer,
    responsabilidad_fiscal_id smallint
);


--
-- Name: retiro_caja; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.retiro_caja (
    retiro_caja_id integer NOT NULL,
    usuario_hace_id integer,
    usuario_aplica_id integer,
    empresa_id smallint,
    valor numeric,
    cierre_diario smallint,
    fecha_registro timestamp without time zone,
    descripcion character varying(500)
);


--
-- Name: rol; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rol (
    rol_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: s_rol_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_rol_usuario
    START WITH 50
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rol_usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rol_usuario (
    rol_usuario_id integer DEFAULT nextval('public.s_rol_usuario'::regclass) NOT NULL,
    rol_id smallint,
    usuario_id integer
);


--
-- Name: s_abono; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_abono
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_control_inventario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_control_inventario
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_informe_diario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_informe_diario
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_responsabilidad_fiscal_cliente_id; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_responsabilidad_fiscal_cliente_id
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_retiro_caja; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_retiro_caja
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_sub_producto; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_sub_producto
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_tipo_pago_documento; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_tipo_pago_documento
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_usuario; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_usuario
    START WITH 50
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_usuario_empleado; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_usuario_empleado
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: s_vehiculo; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.s_vehiculo
    START WITH 10
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sub_grupo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sub_grupo (
    sub_grupo_id smallint DEFAULT nextval('public.s_grupo'::regclass) NOT NULL,
    empresa_id integer,
    nombre character varying(50)
);


--
-- Name: sub_menu; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sub_menu (
    sub_menu_id smallint NOT NULL,
    menu_id smallint,
    nombre character varying(50),
    url character varying(50),
    op smallint,
    descripcion character varying(200)
);


--
-- Name: sub_producto; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sub_producto (
    sub_producto_id integer NOT NULL,
    producto_padre integer,
    producto_hijo integer,
    cantidad numeric,
    estado smallint
);


--
-- Name: tipo_bono; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_bono (
    tipo_bono_id smallint NOT NULL,
    nombre character varying(100)
);


--
-- Name: tipo_documento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_documento (
    tipo_documento_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: tipo_empresa; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_empresa (
    tipo_empresa_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: tipo_identificacion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_identificacion (
    tipo_identificacion_id smallint NOT NULL,
    nombre character varying(50),
    nombre_corto character varying(4)
);


--
-- Name: tipo_impresion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_impresion (
    tipo_impresion_id smallint NOT NULL,
    nombre character varying(50),
    formato character varying(10)
);


--
-- Name: tipo_pago; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_pago (
    tipo_pago_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: tipo_pago_documento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_pago_documento (
    tipo_pago_documento_id integer DEFAULT nextval('public.s_tipo_pago_documento'::regclass) NOT NULL,
    tipo_pago_id smallint,
    documento_id integer,
    fecha_registro timestamp without time zone,
    valor numeric
);


--
-- Name: tipo_resolucion; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tipo_resolucion (
    tipo_resolucion_id smallint NOT NULL,
    nombre character varying(50)
);


--
-- Name: usuario; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuario (
    usuario_id integer DEFAULT nextval('public.s_usuario'::regclass) NOT NULL,
    empresa_id smallint,
    nombre character varying(100),
    apellido character varying(100),
    correo character varying(50),
    clave character varying(50),
    fecha_registro timestamp without time zone,
    identificacion character varying(20),
    estado character varying(1)
);


--
-- Name: usuario_empleado; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.usuario_empleado (
    usuario_empleado_id integer DEFAULT nextval('public.s_usuario_empleado'::regclass) NOT NULL,
    usuario_id integer,
    empleado_id integer
);


--
-- Name: vehiculo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vehiculo (
    vehiculo_id integer NOT NULL,
    cliente_id integer,
    marca_vehiculo_id smallint,
    modelo_marca_id integer NOT NULL,
    placa character varying(10),
    linea_vehiculo character varying(20)
);


--
-- Name: abono pk_abono; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.abono
    ADD CONSTRAINT pk_abono PRIMARY KEY (abono_id);


--
-- Name: activacion pk_activacion; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activacion
    ADD CONSTRAINT pk_activacion PRIMARY KEY (activacion_id);


--
-- Name: activacion_usuario pk_activacion_usuario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activacion_usuario
    ADD CONSTRAINT pk_activacion_usuario PRIMARY KEY (activacion_usuario_id);


--
-- Name: bono pk_bono; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT pk_bono PRIMARY KEY (bono_id);


--
-- Name: campo_inventario pk_campo_inventario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.campo_inventario
    ADD CONSTRAINT pk_campo_inventario PRIMARY KEY (campo_inventario_id);


--
-- Name: campo_inventario_usuario pk_campo_inventario_usuario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.campo_inventario_usuario
    ADD CONSTRAINT pk_campo_inventario_usuario PRIMARY KEY (campo_inventario_usuario_id);


--
-- Name: ciudad pk_ciudad; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT pk_ciudad PRIMARY KEY (ciudad_id);


--
-- Name: cliente pk_cliente; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT pk_cliente PRIMARY KEY (cliente_id);


--
-- Name: configuracion pk_configuracion; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion
    ADD CONSTRAINT pk_configuracion PRIMARY KEY (configuracion_id);


--
-- Name: control_inventario pk_control_inventario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.control_inventario
    ADD CONSTRAINT pk_control_inventario PRIMARY KEY (control_inventario_id);


--
-- Name: departamento pk_departamento; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departamento
    ADD CONSTRAINT pk_departamento PRIMARY KEY (departamento_id);


--
-- Name: documento pk_documento; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT pk_documento PRIMARY KEY (documento_id);


--
-- Name: documento_detalle pk_documento_detalle; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_detalle
    ADD CONSTRAINT pk_documento_detalle PRIMARY KEY (documento_detalle_id);


--
-- Name: documento_invoice pk_documento_invoice; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_invoice
    ADD CONSTRAINT pk_documento_invoice PRIMARY KEY (documento_invoice_id);


--
-- Name: documento_nota pk_documento_nota; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_nota
    ADD CONSTRAINT pk_documento_nota PRIMARY KEY (documento_nota_id);


--
-- Name: documento_orden pk_documento_orden; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_orden
    ADD CONSTRAINT pk_documento_orden PRIMARY KEY (documento_orden_id);


--
-- Name: empleado pk_empleado; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT pk_empleado PRIMARY KEY (empleado_id);


--
-- Name: empresa pk_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empresa
    ADD CONSTRAINT pk_empresa PRIMARY KEY (empresa_id);


--
-- Name: estado_empresa pk_estado_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.estado_empresa
    ADD CONSTRAINT pk_estado_empresa PRIMARY KEY (estado_empresa_id);


--
-- Name: fact_tipo_empresa pk_fact_tipo_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fact_tipo_empresa
    ADD CONSTRAINT pk_fact_tipo_empresa PRIMARY KEY (fact_tipo_empresa_id);


--
-- Name: grupo pk_grupo; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grupo
    ADD CONSTRAINT pk_grupo PRIMARY KEY (grupo_id);


--
-- Name: impresora_empresa pk_impresora_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.impresora_empresa
    ADD CONSTRAINT pk_impresora_empresa PRIMARY KEY (impresora_empresa_id);


--
-- Name: informe_mensual pk_informe_mensual; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.informe_mensual
    ADD CONSTRAINT pk_informe_mensual PRIMARY KEY (informe_mensual_id);


--
-- Name: invoice pk_invoice; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.invoice
    ADD CONSTRAINT pk_invoice PRIMARY KEY (invoice_id);


--
-- Name: marca pk_marca; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marca
    ADD CONSTRAINT pk_marca PRIMARY KEY (marca_id);


--
-- Name: marca_vehiculo pk_marca_vehiculo; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marca_vehiculo
    ADD CONSTRAINT pk_marca_vehiculo PRIMARY KEY (marca_vehiculo_id);


--
-- Name: menu pk_menu; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.menu
    ADD CONSTRAINT pk_menu PRIMARY KEY (menu_id);


--
-- Name: modelo_marca pk_modelo_marca; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.modelo_marca
    ADD CONSTRAINT pk_modelo_marca PRIMARY KEY (modelo_marca_id);


--
-- Name: opcion_usuario pk_opcion_usuario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opcion_usuario
    ADD CONSTRAINT pk_opcion_usuario PRIMARY KEY (opcion_usuario_id);


--
-- Name: pago_empleado pk_pago_empleado; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pago_empleado
    ADD CONSTRAINT pk_pago_empleado PRIMARY KEY (pago_empleado_id);


--
-- Name: pagos_empresa pk_pagos_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_empresa
    ADD CONSTRAINT pk_pagos_empresa PRIMARY KEY (pagos_empresa_id);


--
-- Name: producto pk_producto; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT pk_producto PRIMARY KEY (producto_id);


--
-- Name: producto_empleado pk_producto_empleado; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto_empleado
    ADD CONSTRAINT pk_producto_empleado PRIMARY KEY (producto_empleado_id);


--
-- Name: producto_precios pk_producto_precios; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto_precios
    ADD CONSTRAINT pk_producto_precios PRIMARY KEY (producto_precios_id);


--
-- Name: proporcion pk_proporcion_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proporcion
    ADD CONSTRAINT pk_proporcion_id PRIMARY KEY (proporcion_id);


--
-- Name: proveedor pk_proveedor; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT pk_proveedor PRIMARY KEY (proveedor_id);


--
-- Name: resolucion_empresa pk_resolucion_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resolucion_empresa
    ADD CONSTRAINT pk_resolucion_empresa PRIMARY KEY (resolucion_empresa_id);


--
-- Name: responsabilidad_fiscal_cliente pk_responsabilidad_fiscal_cliente; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsabilidad_fiscal_cliente
    ADD CONSTRAINT pk_responsabilidad_fiscal_cliente PRIMARY KEY (responsabilidad_fiscal_cliente_id);


--
-- Name: responsabilidad_fiscal pk_responsabilidad_fiscal_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsabilidad_fiscal
    ADD CONSTRAINT pk_responsabilidad_fiscal_id PRIMARY KEY (responsabilidad_fiscal_id);


--
-- Name: retiro_caja pk_retiro_caja; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retiro_caja
    ADD CONSTRAINT pk_retiro_caja PRIMARY KEY (retiro_caja_id);


--
-- Name: rol pk_rol; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rol
    ADD CONSTRAINT pk_rol PRIMARY KEY (rol_id);


--
-- Name: rol_usuario pk_rol_usuario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rol_usuario
    ADD CONSTRAINT pk_rol_usuario PRIMARY KEY (rol_usuario_id);


--
-- Name: sub_grupo pk_sub_grupo; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_grupo
    ADD CONSTRAINT pk_sub_grupo PRIMARY KEY (sub_grupo_id);


--
-- Name: sub_menu pk_sub_menu; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_menu
    ADD CONSTRAINT pk_sub_menu PRIMARY KEY (sub_menu_id);


--
-- Name: sub_producto pk_sub_producto; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_producto
    ADD CONSTRAINT pk_sub_producto PRIMARY KEY (sub_producto_id);


--
-- Name: tipo_bono pk_tipo_bono; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_bono
    ADD CONSTRAINT pk_tipo_bono PRIMARY KEY (tipo_bono_id);


--
-- Name: tipo_documento pk_tipo_documento; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_documento
    ADD CONSTRAINT pk_tipo_documento PRIMARY KEY (tipo_documento_id);


--
-- Name: tipo_empresa pk_tipo_empresa; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_empresa
    ADD CONSTRAINT pk_tipo_empresa PRIMARY KEY (tipo_empresa_id);


--
-- Name: tipo_identificacion pk_tipo_identificacion; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_identificacion
    ADD CONSTRAINT pk_tipo_identificacion PRIMARY KEY (tipo_identificacion_id);


--
-- Name: tipo_impresion pk_tipo_impresion; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_impresion
    ADD CONSTRAINT pk_tipo_impresion PRIMARY KEY (tipo_impresion_id);


--
-- Name: tipo_pago pk_tipo_pago; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_pago
    ADD CONSTRAINT pk_tipo_pago PRIMARY KEY (tipo_pago_id);


--
-- Name: tipo_pago_documento pk_tipo_pago_documento; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_pago_documento
    ADD CONSTRAINT pk_tipo_pago_documento PRIMARY KEY (tipo_pago_documento_id);


--
-- Name: tipo_resolucion pk_tipo_resolucion; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tipo_resolucion
    ADD CONSTRAINT pk_tipo_resolucion PRIMARY KEY (tipo_resolucion_id);


--
-- Name: usuario pk_usuario; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT pk_usuario PRIMARY KEY (usuario_id);


--
-- Name: usuario_empleado pk_usuario_empleado; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuario_empleado
    ADD CONSTRAINT pk_usuario_empleado PRIMARY KEY (usuario_empleado_id);


--
-- Name: vehiculo pk_vehiculo; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT pk_vehiculo PRIMARY KEY (vehiculo_id);


--
-- Name: abono fk_abon_reference_usuario; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.abono
    ADD CONSTRAINT fk_abon_reference_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: abono fk_abono_reference_docu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.abono
    ADD CONSTRAINT fk_abono_reference_docu FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: abono fk_abono_reference_tipa; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.abono
    ADD CONSTRAINT fk_abono_reference_tipa FOREIGN KEY (tipo_pago_id) REFERENCES public.tipo_pago(tipo_pago_id);


--
-- Name: activacion_usuario fk_act_usu_reference_act; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activacion_usuario
    ADD CONSTRAINT fk_act_usu_reference_act FOREIGN KEY (activacion_id) REFERENCES public.activacion(activacion_id);


--
-- Name: activacion_usuario fk_activ_reference_usua; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activacion_usuario
    ADD CONSTRAINT fk_activ_reference_usua FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: campo_inventario_usuario fk_campo_inventario_reference_usuario; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.campo_inventario_usuario
    ADD CONSTRAINT fk_campo_inventario_reference_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: campo_inventario_usuario fk_campo_usuario_reference_campo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.campo_inventario_usuario
    ADD CONSTRAINT fk_campo_usuario_reference_campo FOREIGN KEY (campo_inventario_id) REFERENCES public.campo_inventario(campo_inventario_id);


--
-- Name: cliente fk_ciudad_reference_cli; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT fk_ciudad_reference_cli FOREIGN KEY (ciudad_id) REFERENCES public.ciudad(ciudad_id);


--
-- Name: ciudad fk_ciudad_reference_depar; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT fk_ciudad_reference_depar FOREIGN KEY (departamento_id) REFERENCES public.departamento(departamento_id);


--
-- Name: proveedor fk_ciudad_reference_prov; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT fk_ciudad_reference_prov FOREIGN KEY (ciudad_id) REFERENCES public.ciudad(ciudad_id);


--
-- Name: configuracion fk_configuracion_reference_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.configuracion
    ADD CONSTRAINT fk_configuracion_reference_empr FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: documento_detalle fk_detalle_reference_docu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_detalle
    ADD CONSTRAINT fk_detalle_reference_docu FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: documento_detalle fk_detalle_reference_prod; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_detalle
    ADD CONSTRAINT fk_detalle_reference_prod FOREIGN KEY (producto_id) REFERENCES public.producto(producto_id);


--
-- Name: documento_orden fk_docu_ord_reference_orden; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_orden
    ADD CONSTRAINT fk_docu_ord_reference_orden FOREIGN KEY (orden_id) REFERENCES public.documento(documento_id);


--
-- Name: documento fk_docu_reference_clien; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_clien FOREIGN KEY (cliente_id) REFERENCES public.cliente(cliente_id);


--
-- Name: documento_nota fk_docu_reference_docu_nota; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_nota
    ADD CONSTRAINT fk_docu_reference_docu_nota FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: documento_nota fk_docu_reference_docu_nota_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_nota
    ADD CONSTRAINT fk_docu_reference_docu_nota_id FOREIGN KEY (nota_id) REFERENCES public.documento(documento_id);


--
-- Name: documento_invoice fk_docu_reference_invo_docu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_invoice
    ADD CONSTRAINT fk_docu_reference_invo_docu FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: documento fk_docu_reference_invoice; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_invoice FOREIGN KEY (invoice_id) REFERENCES public.invoice(invoice_id);


--
-- Name: documento fk_docu_reference_marc_vehi; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_marc_vehi FOREIGN KEY (modelo_marca_id) REFERENCES public.modelo_marca(modelo_marca_id);


--
-- Name: documento_orden fk_docu_reference_orden; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_orden
    ADD CONSTRAINT fk_docu_reference_orden FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: documento fk_docu_reference_proveedor; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_proveedor FOREIGN KEY (proveedor_id) REFERENCES public.proveedor(proveedor_id);


--
-- Name: documento fk_docu_reference_resolucion; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_resolucion FOREIGN KEY (resolucion_empresa_id) REFERENCES public.resolucion_empresa(resolucion_empresa_id);


--
-- Name: documento fk_docu_reference_tipo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_tipo FOREIGN KEY (tipo_documento_id) REFERENCES public.tipo_documento(tipo_documento_id);


--
-- Name: documento fk_docu_reference_usuario; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento
    ADD CONSTRAINT fk_docu_reference_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: bono fk_documento_reference_bono; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT fk_documento_reference_bono FOREIGN KEY (documento_id) REFERENCES public.documento(documento_id);


--
-- Name: cliente fk_empe_reference_cli; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT fk_empe_reference_cli FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: empresa fk_empr_referen_estado_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empresa
    ADD CONSTRAINT fk_empr_referen_estado_empr FOREIGN KEY (estado_empresa_id) REFERENCES public.estado_empresa(estado_empresa_id);


--
-- Name: pagos_empresa fk_empr_referen_pagos_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pagos_empresa
    ADD CONSTRAINT fk_empr_referen_pagos_empr FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: empresa fk_empr_referen_tipo_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.empresa
    ADD CONSTRAINT fk_empr_referen_tipo_empr FOREIGN KEY (tipo_empresa_id) REFERENCES public.tipo_empresa(tipo_empresa_id);


--
-- Name: usuario fk_empr_referen_usu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT fk_empr_referen_usu FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: bono fk_empr_reference_bono; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT fk_empr_reference_bono FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: grupo fk_empr_reference_grupo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.grupo
    ADD CONSTRAINT fk_empr_reference_grupo FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: marca fk_empr_reference_marca; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.marca
    ADD CONSTRAINT fk_empr_reference_marca FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: proporcion fk_empr_reference_proporc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proporcion
    ADD CONSTRAINT fk_empr_reference_proporc FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: proveedor fk_empr_reference_prov; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.proveedor
    ADD CONSTRAINT fk_empr_reference_prov FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: sub_grupo fk_empr_reference_sub_grupo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_grupo
    ADD CONSTRAINT fk_empr_reference_sub_grupo FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: impresora_empresa fk_impre_reference_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.impresora_empresa
    ADD CONSTRAINT fk_impre_reference_empr FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: impresora_empresa fk_impre_reference_tipo_imp; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.impresora_empresa
    ADD CONSTRAINT fk_impre_reference_tipo_imp FOREIGN KEY (tipo_impresion_id) REFERENCES public.tipo_impresion(tipo_impresion_id);


--
-- Name: informe_mensual fk_info_mensu_reference_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.informe_mensual
    ADD CONSTRAINT fk_info_mensu_reference_empr FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: documento_invoice fk_invo_reference_invo_docu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documento_invoice
    ADD CONSTRAINT fk_invo_reference_invo_docu FOREIGN KEY (invoice_id) REFERENCES public.invoice(invoice_id);


--
-- Name: modelo_marca fk_modelo_reference_marca; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.modelo_marca
    ADD CONSTRAINT fk_modelo_reference_marca FOREIGN KEY (marca_vehiculo_id) REFERENCES public.marca_vehiculo(marca_vehiculo_id);


--
-- Name: opcion_usuario fk_opcion_reference_sub_m; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opcion_usuario
    ADD CONSTRAINT fk_opcion_reference_sub_m FOREIGN KEY (sub_menu_id) REFERENCES public.sub_menu(sub_menu_id);


--
-- Name: opcion_usuario fk_opcion_reference_usua; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.opcion_usuario
    ADD CONSTRAINT fk_opcion_reference_usua FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: producto_empleado fk_pro_emp_reference_empleado; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto_empleado
    ADD CONSTRAINT fk_pro_emp_reference_empleado FOREIGN KEY (empleado_id) REFERENCES public.empleado(empleado_id);


--
-- Name: producto_precios fk_prod_reference_precio; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto_precios
    ADD CONSTRAINT fk_prod_reference_precio FOREIGN KEY (producto_id) REFERENCES public.producto(producto_id);


--
-- Name: control_inventario fk_producto_referen_control_inv; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.control_inventario
    ADD CONSTRAINT fk_producto_referen_control_inv FOREIGN KEY (producto_id) REFERENCES public.producto(producto_id);


--
-- Name: producto fk_producto_reference_empr; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_reference_empr FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: producto fk_producto_reference_grupo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_reference_grupo FOREIGN KEY (grupo_id) REFERENCES public.grupo(grupo_id);


--
-- Name: producto fk_producto_reference_marca; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_reference_marca FOREIGN KEY (marca_id) REFERENCES public.marca(marca_id);


--
-- Name: producto fk_producto_reference_prov; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_reference_prov FOREIGN KEY (proveedor_id) REFERENCES public.proveedor(proveedor_id);


--
-- Name: producto fk_producto_reference_sub_grupo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT fk_producto_reference_sub_grupo FOREIGN KEY (sub_grupo_id) REFERENCES public.sub_grupo(sub_grupo_id);


--
-- Name: responsabilidad_fiscal_cliente fk_responsabilidad_fiscal_clie; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsabilidad_fiscal_cliente
    ADD CONSTRAINT fk_responsabilidad_fiscal_clie FOREIGN KEY (cliente_id) REFERENCES public.cliente(cliente_id);


--
-- Name: responsabilidad_fiscal_cliente fk_responsabilidad_fiscal_fiscal; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.responsabilidad_fiscal_cliente
    ADD CONSTRAINT fk_responsabilidad_fiscal_fiscal FOREIGN KEY (responsabilidad_fiscal_id) REFERENCES public.responsabilidad_fiscal(responsabilidad_fiscal_id);


--
-- Name: rol_usuario fk_rol_usu_reference_rol; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rol_usuario
    ADD CONSTRAINT fk_rol_usu_reference_rol FOREIGN KEY (rol_id) REFERENCES public.rol(rol_id);


--
-- Name: rol_usuario fk_rol_usu_reference_usua; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rol_usuario
    ADD CONSTRAINT fk_rol_usu_reference_usua FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: sub_menu fk_sub_menu_reference_menu; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_menu
    ADD CONSTRAINT fk_sub_menu_reference_menu FOREIGN KEY (menu_id) REFERENCES public.menu(menu_id);


--
-- Name: sub_producto fk_sub_pro_referen_sub_pro_hi; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_producto
    ADD CONSTRAINT fk_sub_pro_referen_sub_pro_hi FOREIGN KEY (producto_hijo) REFERENCES public.producto(producto_id);


--
-- Name: sub_producto fk_sub_pro_referen_sub_pro_pa; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sub_producto
    ADD CONSTRAINT fk_sub_pro_referen_sub_pro_pa FOREIGN KEY (producto_padre) REFERENCES public.producto(producto_id);


--
-- Name: bono fk_tipo_bono_reference_bono; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT fk_tipo_bono_reference_bono FOREIGN KEY (tipo_bono_id) REFERENCES public.tipo_bono(tipo_bono_id);


--
-- Name: cliente fk_tipo_emp_reference_cli; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT fk_tipo_emp_reference_cli FOREIGN KEY (fact_tipo_empresa_id) REFERENCES public.fact_tipo_empresa(fact_tipo_empresa_id);


--
-- Name: cliente fk_tipo_iden_reference_cli; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cliente
    ADD CONSTRAINT fk_tipo_iden_reference_cli FOREIGN KEY (tipo_identificacion_id) REFERENCES public.tipo_identificacion(tipo_identificacion_id);


--
-- Name: resolucion_empresa fk_tipo_resolu_reference_reso_empresa; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.resolucion_empresa
    ADD CONSTRAINT fk_tipo_resolu_reference_reso_empresa FOREIGN KEY (empresa_id) REFERENCES public.empresa(empresa_id);


--
-- Name: usuario_empleado fk_usu_emple_reference_empleado; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuario_empleado
    ADD CONSTRAINT fk_usu_emple_reference_empleado FOREIGN KEY (empleado_id) REFERENCES public.empleado(empleado_id);


--
-- Name: usuario_empleado fk_usu_emple_reference_usuario; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.usuario_empleado
    ADD CONSTRAINT fk_usu_emple_reference_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: bono fk_usu_reference_bono; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT fk_usu_reference_bono FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id);


--
-- Name: retiro_caja fk_usuario_aplica_reference_retiro_caja; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retiro_caja
    ADD CONSTRAINT fk_usuario_aplica_reference_retiro_caja FOREIGN KEY (usuario_aplica_id) REFERENCES public.usuario(usuario_id);


--
-- Name: retiro_caja fk_usuario_hace_reference_retiro_caja; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retiro_caja
    ADD CONSTRAINT fk_usuario_hace_reference_retiro_caja FOREIGN KEY (usuario_hace_id) REFERENCES public.usuario(usuario_id);


--
-- Name: bono fk_vehiculo_reference_bono; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bono
    ADD CONSTRAINT fk_vehiculo_reference_bono FOREIGN KEY (vehiculo_id) REFERENCES public.vehiculo(vehiculo_id);


--
-- Name: vehiculo fk_vehiculo_reference_client; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT fk_vehiculo_reference_client FOREIGN KEY (cliente_id) REFERENCES public.cliente(cliente_id);


--
-- Name: vehiculo fk_vehiculo_reference_marca; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT fk_vehiculo_reference_marca FOREIGN KEY (marca_vehiculo_id) REFERENCES public.marca_vehiculo(marca_vehiculo_id);


--
-- Name: vehiculo fk_vehiculo_reference_modelo; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehiculo
    ADD CONSTRAINT fk_vehiculo_reference_modelo FOREIGN KEY (modelo_marca_id) REFERENCES public.modelo_marca(modelo_marca_id);


--
-- PostgreSQL database dump complete
--

