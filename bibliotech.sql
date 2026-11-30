--
-- PostgreSQL database dump
--

\restrict 36QgwsxIk31tfkNj1Wf2fawXHE75YIfiJnDhzkfAcKUsYpWXwSoZz62OMlaxVef

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: autor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.autor (
    id_autor integer NOT NULL,
    nombre character varying(50) NOT NULL,
    apellido1 character varying(50) NOT NULL
);


ALTER TABLE public.autor OWNER TO postgres;

--
-- Name: autor_id_autor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.autor_id_autor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.autor_id_autor_seq OWNER TO postgres;

--
-- Name: autor_id_autor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.autor_id_autor_seq OWNED BY public.autor.id_autor;


--
-- Name: categorias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categorias (
    id integer NOT NULL,
    categoria character varying(50) NOT NULL
);


ALTER TABLE public.categorias OWNER TO postgres;

--
-- Name: categorias_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categorias_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categorias_id_seq OWNER TO postgres;

--
-- Name: categorias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categorias_id_seq OWNED BY public.categorias.id;


--
-- Name: ciudad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ciudad (
    id_ciudad integer NOT NULL,
    nombre_ciudad character varying(50) NOT NULL
);


ALTER TABLE public.ciudad OWNER TO postgres;

--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ciudad_id_ciudad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ciudad_id_ciudad_seq OWNER TO postgres;

--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ciudad_id_ciudad_seq OWNED BY public.ciudad.id_ciudad;


--
-- Name: distrito; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.distrito (
    id_distrito integer NOT NULL,
    nombre_distrito character varying(50) NOT NULL,
    id_ciudad integer NOT NULL
);


ALTER TABLE public.distrito OWNER TO postgres;

--
-- Name: distrito_id_distrito_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.distrito_id_distrito_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.distrito_id_distrito_seq OWNER TO postgres;

--
-- Name: distrito_id_distrito_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.distrito_id_distrito_seq OWNED BY public.distrito.id_distrito;


--
-- Name: libro; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.libro (
    isbn character varying(20) NOT NULL,
    titulo character varying(150) NOT NULL,
    anio_publicacion integer NOT NULL,
    editorial character varying(150) NOT NULL,
    id_autor integer NOT NULL,
    idioma character varying(30) DEFAULT 'Español'::character varying NOT NULL
);


ALTER TABLE public.libro OWNER TO postgres;

--
-- Name: libro_categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.libro_categoria (
    isbn character varying(20) NOT NULL,
    id_categoria integer NOT NULL
);


ALTER TABLE public.libro_categoria OWNER TO postgres;

--
-- Name: prestamo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prestamo (
    id_prestamo integer NOT NULL,
    fecha_retiro date NOT NULL,
    fecha_limite date NOT NULL,
    id_usuario integer NOT NULL,
    estado character varying(20) DEFAULT 'ACTIVO'::character varying NOT NULL,
    CONSTRAINT chk_prestamo_estado CHECK (((estado)::text = ANY (ARRAY[('ACTIVO'::character varying)::text, ('DEVUELTO'::character varying)::text, ('VENCIDO'::character varying)::text]))),
    CONSTRAINT chk_prestamo_fechas CHECK ((fecha_limite >= fecha_retiro))
);


ALTER TABLE public.prestamo OWNER TO postgres;

--
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prestamo_id_prestamo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prestamo_id_prestamo_seq OWNER TO postgres;

--
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prestamo_id_prestamo_seq OWNED BY public.prestamo.id_prestamo;


--
-- Name: prestamo_libro; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prestamo_libro (
    id integer NOT NULL,
    id_prestamo integer NOT NULL,
    isbn character varying(20) NOT NULL
);


ALTER TABLE public.prestamo_libro OWNER TO postgres;

--
-- Name: prestamo_libro_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prestamo_libro_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prestamo_libro_id_seq OWNER TO postgres;

--
-- Name: prestamo_libro_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prestamo_libro_id_seq OWNED BY public.prestamo_libro.id;


--
-- Name: telefonos_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.telefonos_usuario (
    id integer NOT NULL,
    telefono character varying(20) NOT NULL,
    id_usuario integer NOT NULL
);


ALTER TABLE public.telefonos_usuario OWNER TO postgres;

--
-- Name: telefonos_usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.telefonos_usuario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.telefonos_usuario_id_seq OWNER TO postgres;

--
-- Name: telefonos_usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.telefonos_usuario_id_seq OWNED BY public.telefonos_usuario.id;


--
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    id_usuario integer NOT NULL,
    nombre character varying(50) NOT NULL,
    apellido1 character varying(50) NOT NULL,
    apellido2 character varying(50) NOT NULL,
    dni character varying(20) NOT NULL,
    correo_electronico character varying(150) NOT NULL,
    calle text NOT NULL,
    id_distrito integer NOT NULL
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuario_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuario_id_usuario_seq OWNER TO postgres;

--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuario_id_usuario_seq OWNED BY public.usuario.id_usuario;


--
-- Name: autor id_autor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autor ALTER COLUMN id_autor SET DEFAULT nextval('public.autor_id_autor_seq'::regclass);


--
-- Name: categorias id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias ALTER COLUMN id SET DEFAULT nextval('public.categorias_id_seq'::regclass);


--
-- Name: ciudad id_ciudad; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciudad ALTER COLUMN id_ciudad SET DEFAULT nextval('public.ciudad_id_ciudad_seq'::regclass);


--
-- Name: distrito id_distrito; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.distrito ALTER COLUMN id_distrito SET DEFAULT nextval('public.distrito_id_distrito_seq'::regclass);


--
-- Name: prestamo id_prestamo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo ALTER COLUMN id_prestamo SET DEFAULT nextval('public.prestamo_id_prestamo_seq'::regclass);


--
-- Name: prestamo_libro id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo_libro ALTER COLUMN id SET DEFAULT nextval('public.prestamo_libro_id_seq'::regclass);


--
-- Name: telefonos_usuario id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefonos_usuario ALTER COLUMN id SET DEFAULT nextval('public.telefonos_usuario_id_seq'::regclass);


--
-- Name: usuario id_usuario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuario_id_usuario_seq'::regclass);


--
-- Data for Name: autor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.autor (id_autor, nombre, apellido1) FROM stdin;
1	Gabriel	Garcia
2	Robert	Martin
3	Isabel	Allende
\.


--
-- Data for Name: categorias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categorias (id, categoria) FROM stdin;
1	Realismo Mágico
2	Ingenieria Software
3	Novela Histórica
\.


--
-- Data for Name: ciudad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ciudad (id_ciudad, nombre_ciudad) FROM stdin;
1	Miami
2	Los Angeles
3	New York
\.


--
-- Data for Name: distrito; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.distrito (id_distrito, nombre_distrito, id_ciudad) FROM stdin;
1	Brickell	1
2	Hollywood	2
3	Manhattan	3
\.


--
-- Data for Name: libro; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.libro (isbn, titulo, anio_publicacion, editorial, id_autor, idioma) FROM stdin;
978-0307474728	Cien años de soledad	1967	Sudamericana	1	Español
978-8401352836	La casa de los espíritus	1982	Plaza & Janés	3	Español
978-0132350884	Clean Code	2008	Anaya Multimedia	2	Español
\.


--
-- Data for Name: libro_categoria; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.libro_categoria (isbn, id_categoria) FROM stdin;
978-0307474728	1
978-0132350884	2
978-8401352836	3
\.


--
-- Data for Name: prestamo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prestamo (id_prestamo, fecha_retiro, fecha_limite, id_usuario, estado) FROM stdin;
1	2026-11-01	2026-11-15	1	DEVUELTO
3	2026-11-10	2026-11-25	3	VENCIDO
2	2026-11-05	2026-11-20	2	DEVUELTO
\.


--
-- Data for Name: prestamo_libro; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prestamo_libro (id, id_prestamo, isbn) FROM stdin;
1	1	978-0307474728
2	2	978-0132350884
3	3	978-8401352836
\.


--
-- Data for Name: telefonos_usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.telefonos_usuario (id, telefono, id_usuario) FROM stdin;
1	8811-2233	1
3	8877-8899	2
\.


--
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (id_usuario, nombre, apellido1, apellido2, dni, correo_electronico, calle, id_distrito) FROM stdin;
2	Ana	Salazar	Mora	202220333	ana.salazar@email.com	6801 Hollywood Blvd	2
1	Carlos	Méndez	Rojas	101110222	carlos.mendez2026@email.com	1200 Brickell Ave	1
3	Luis	Vargas	Soto	303330444	luis.vargas@email.com	742 Evergreen Terrace	3
\.


--
-- Name: autor_id_autor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.autor_id_autor_seq', 3, true);


--
-- Name: categorias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categorias_id_seq', 5, true);


--
-- Name: ciudad_id_ciudad_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ciudad_id_ciudad_seq', 3, true);


--
-- Name: distrito_id_distrito_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.distrito_id_distrito_seq', 3, true);


--
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prestamo_id_prestamo_seq', 3, true);


--
-- Name: prestamo_libro_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prestamo_libro_id_seq', 3, true);


--
-- Name: telefonos_usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.telefonos_usuario_id_seq', 3, true);


--
-- Name: usuario_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuario_id_usuario_seq', 3, true);


--
-- Name: autor pk_autor; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autor
    ADD CONSTRAINT pk_autor PRIMARY KEY (id_autor);


--
-- Name: categorias pk_id_categoria; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT pk_id_categoria PRIMARY KEY (id);


--
-- Name: ciudad pk_id_ciudad; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT pk_id_ciudad PRIMARY KEY (id_ciudad);


--
-- Name: distrito pk_id_distrito; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.distrito
    ADD CONSTRAINT pk_id_distrito PRIMARY KEY (id_distrito);


--
-- Name: telefonos_usuario pk_id_telefono; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefonos_usuario
    ADD CONSTRAINT pk_id_telefono PRIMARY KEY (id);


--
-- Name: usuario pk_id_usuario; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT pk_id_usuario PRIMARY KEY (id_usuario);


--
-- Name: libro pk_libro; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro
    ADD CONSTRAINT pk_libro PRIMARY KEY (isbn);


--
-- Name: libro_categoria pk_libro_categoria; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro_categoria
    ADD CONSTRAINT pk_libro_categoria PRIMARY KEY (isbn, id_categoria);


--
-- Name: prestamo pk_prestamo; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT pk_prestamo PRIMARY KEY (id_prestamo);


--
-- Name: prestamo_libro pk_prestamo_libro; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo_libro
    ADD CONSTRAINT pk_prestamo_libro PRIMARY KEY (id);


--
-- Name: categorias uq_categorias_nombre; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT uq_categorias_nombre UNIQUE (categoria);


--
-- Name: usuario uq_usuario_correo; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT uq_usuario_correo UNIQUE (correo_electronico);


--
-- Name: usuario uq_usuario_dni; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT uq_usuario_dni UNIQUE (dni);


--
-- Name: distrito fk_distrito_ciudad; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.distrito
    ADD CONSTRAINT fk_distrito_ciudad FOREIGN KEY (id_ciudad) REFERENCES public.ciudad(id_ciudad);


--
-- Name: libro fk_libro_autor; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro
    ADD CONSTRAINT fk_libro_autor FOREIGN KEY (id_autor) REFERENCES public.autor(id_autor);


--
-- Name: libro_categoria fk_libro_categoria_categorias; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro_categoria
    ADD CONSTRAINT fk_libro_categoria_categorias FOREIGN KEY (id_categoria) REFERENCES public.categorias(id);


--
-- Name: libro_categoria fk_libro_categoria_libro; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.libro_categoria
    ADD CONSTRAINT fk_libro_categoria_libro FOREIGN KEY (isbn) REFERENCES public.libro(isbn);


--
-- Name: prestamo_libro fk_prestamo_libro_libro; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo_libro
    ADD CONSTRAINT fk_prestamo_libro_libro FOREIGN KEY (isbn) REFERENCES public.libro(isbn);


--
-- Name: prestamo_libro fk_prestamo_libro_prestamo; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo_libro
    ADD CONSTRAINT fk_prestamo_libro_prestamo FOREIGN KEY (id_prestamo) REFERENCES public.prestamo(id_prestamo);


--
-- Name: prestamo fk_prestamo_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT fk_prestamo_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: telefonos_usuario fk_telefonos_usuario; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefonos_usuario
    ADD CONSTRAINT fk_telefonos_usuario FOREIGN KEY (id_usuario) REFERENCES public.usuario(id_usuario);


--
-- Name: usuario fk_usuario_distrito; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT fk_usuario_distrito FOREIGN KEY (id_distrito) REFERENCES public.distrito(id_distrito);


--
-- PostgreSQL database dump complete
--

\unrestrict 36QgwsxIk31tfkNj1Wf2fawXHE75YIfiJnDhzkfAcKUsYpWXwSoZz62OMlaxVef

