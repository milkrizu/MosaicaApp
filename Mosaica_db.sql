--
-- PostgreSQL database dump
--

\restrict Cra1hy12KmUdx0l9O6bwLqfFGr2hXApHG9ngCxZxMiSwxC5hClvcBPfj7O7cnfJ

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-23 14:35:25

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
-- TOC entry 228 (class 1259 OID 16956)
-- Name: material; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.material (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    type_id integer,
    price numeric(12,2) NOT NULL,
    stock_quantity numeric(12,2),
    min_quantity numeric(12,2),
    pack_quantity numeric(12,2),
    unit_id integer,
    CONSTRAINT material_min_quantity_check CHECK ((min_quantity >= (0)::numeric)),
    CONSTRAINT material_pack_quantity_check CHECK ((pack_quantity > (0)::numeric)),
    CONSTRAINT material_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT material_stock_quantity_check CHECK ((stock_quantity >= (0)::numeric))
);


ALTER TABLE public.material OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16955)
-- Name: material_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.material_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.material_id_seq OWNER TO postgres;

--
-- TOC entry 4914 (class 0 OID 0)
-- Dependencies: 227
-- Name: material_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.material_id_seq OWNED BY public.material.id;


--
-- TOC entry 230 (class 1259 OID 16979)
-- Name: material_supplier; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.material_supplier (
    id integer NOT NULL,
    material_id integer NOT NULL,
    supplier_id integer NOT NULL
);


ALTER TABLE public.material_supplier OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16978)
-- Name: material_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.material_supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.material_supplier_id_seq OWNER TO postgres;

--
-- TOC entry 4915 (class 0 OID 0)
-- Dependencies: 229
-- Name: material_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.material_supplier_id_seq OWNED BY public.material_supplier.id;


--
-- TOC entry 220 (class 1259 OID 16910)
-- Name: material_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.material_type (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    lose_percentage numeric(6,4),
    CONSTRAINT material_type_lose_percentage_check CHECK ((lose_percentage >= (0)::numeric))
);


ALTER TABLE public.material_type OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16909)
-- Name: material_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.material_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.material_type_id_seq OWNER TO postgres;

--
-- TOC entry 4916 (class 0 OID 0)
-- Dependencies: 219
-- Name: material_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.material_type_id_seq OWNED BY public.material_type.id;


--
-- TOC entry 232 (class 1259 OID 16998)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    type_id integer,
    min_partner_price numeric(12,2),
    roll_width numeric(12,2),
    param1 numeric(12,2),
    param2 numeric(12,2),
    CONSTRAINT product_min_partner_price_check CHECK ((min_partner_price >= (0)::numeric)),
    CONSTRAINT product_roll_width_check CHECK ((roll_width >= (0)::numeric))
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16997)
-- Name: product_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_id_seq OWNER TO postgres;

--
-- TOC entry 4917 (class 0 OID 0)
-- Dependencies: 231
-- Name: product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_id_seq OWNED BY public.product.id;


--
-- TOC entry 234 (class 1259 OID 17014)
-- Name: product_material; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_material (
    id integer NOT NULL,
    product_id integer NOT NULL,
    material_id integer NOT NULL,
    material_qty numeric(12,2),
    CONSTRAINT product_material_material_qty_check CHECK ((material_qty >= (0)::numeric))
);


ALTER TABLE public.product_material OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17013)
-- Name: product_material_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_material_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_material_id_seq OWNER TO postgres;

--
-- TOC entry 4918 (class 0 OID 0)
-- Dependencies: 233
-- Name: product_material_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_material_id_seq OWNED BY public.product_material.id;


--
-- TOC entry 224 (class 1259 OID 16929)
-- Name: product_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_type (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    coeff_type numeric(8,3) NOT NULL,
    CONSTRAINT product_type_coeff_type_check CHECK ((coeff_type > (0)::numeric))
);


ALTER TABLE public.product_type OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16928)
-- Name: product_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_type_id_seq OWNER TO postgres;

--
-- TOC entry 4919 (class 0 OID 0)
-- Dependencies: 223
-- Name: product_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_type_id_seq OWNED BY public.product_type.id;


--
-- TOC entry 222 (class 1259 OID 16920)
-- Name: supplier_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.supplier_type (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.supplier_type OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16919)
-- Name: supplier_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.supplier_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.supplier_type_id_seq OWNER TO postgres;

--
-- TOC entry 4920 (class 0 OID 0)
-- Dependencies: 221
-- Name: supplier_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.supplier_type_id_seq OWNED BY public.supplier_type.id;


--
-- TOC entry 226 (class 1259 OID 16939)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    type_id integer,
    inn character varying(20) NOT NULL,
    rating integer,
    start_date date,
    CONSTRAINT suppliers_rating_check CHECK (((rating >= 1) AND (rating <= 10)))
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16938)
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO postgres;

--
-- TOC entry 4921 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- TOC entry 218 (class 1259 OID 16901)
-- Name: unit_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.unit_type (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.unit_type OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16900)
-- Name: unit_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.unit_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.unit_type_id_seq OWNER TO postgres;

--
-- TOC entry 4922 (class 0 OID 0)
-- Dependencies: 217
-- Name: unit_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.unit_type_id_seq OWNED BY public.unit_type.id;


--
-- TOC entry 4686 (class 2604 OID 16959)
-- Name: material id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material ALTER COLUMN id SET DEFAULT nextval('public.material_id_seq'::regclass);


--
-- TOC entry 4687 (class 2604 OID 16982)
-- Name: material_supplier id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_supplier ALTER COLUMN id SET DEFAULT nextval('public.material_supplier_id_seq'::regclass);


--
-- TOC entry 4682 (class 2604 OID 16913)
-- Name: material_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_type ALTER COLUMN id SET DEFAULT nextval('public.material_type_id_seq'::regclass);


--
-- TOC entry 4688 (class 2604 OID 17001)
-- Name: product id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN id SET DEFAULT nextval('public.product_id_seq'::regclass);


--
-- TOC entry 4689 (class 2604 OID 17017)
-- Name: product_material id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_material ALTER COLUMN id SET DEFAULT nextval('public.product_material_id_seq'::regclass);


--
-- TOC entry 4684 (class 2604 OID 16932)
-- Name: product_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_type ALTER COLUMN id SET DEFAULT nextval('public.product_type_id_seq'::regclass);


--
-- TOC entry 4683 (class 2604 OID 16923)
-- Name: supplier_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier_type ALTER COLUMN id SET DEFAULT nextval('public.supplier_type_id_seq'::regclass);


--
-- TOC entry 4685 (class 2604 OID 16942)
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- TOC entry 4681 (class 2604 OID 16904)
-- Name: unit_type id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unit_type ALTER COLUMN id SET DEFAULT nextval('public.unit_type_id_seq'::regclass);


--
-- TOC entry 4902 (class 0 OID 16956)
-- Dependencies: 228
-- Data for Name: material; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.material (id, name, type_id, price, stock_quantity, min_quantity, pack_quantity, unit_id) FROM stdin;
1	Глина	1	15.29	1570.00	5500.00	30.00	1
2	Каолин	1	18.20	1030.00	3500.00	25.00	1
3	Гидрослюда	1	17.20	2147.00	3500.00	25.00	1
4	Монтмориллонит	1	17.67	3000.00	3000.00	30.00	1
5	Перлит	2	13.99	150.00	1000.00	50.00	2
6	Стекло	2	2.40	3000.00	1500.00	500.00	1
7	Дегидратированная глина	2	21.95	3000.00	2500.00	20.00	1
8	Шамот	2	27.50	2300.00	1960.00	20.00	1
9	Техническая сода	3	54.55	1200.00	1500.00	25.00	1
10	Жидкое стекло	3	76.59	500.00	1500.00	15.00	1
11	Кварц	4	375.96	1500.00	2500.00	10.00	1
12	Полевой шпат	4	15.99	750.00	1500.00	100.00	1
13	Краска-раствор	5	200.90	1496.00	2500.00	5.00	2
14	Порошок цветной	5	84.39	511.00	1750.00	25.00	1
15	Кварцевый песок	2	4.29	3000.00	1600.00	50.00	1
16	Жильный кварц	2	18.60	2556.00	1600.00	25.00	1
17	Барий углекислый	4	303.64	340.00	1500.00	25.00	1
18	Бура техническая	4	125.99	165.00	1300.00	25.00	1
19	Углещелочной реагент	3	3.45	450.00	1100.00	25.00	1
20	Пирофосфат натрия	3	700.99	356.00	1200.00	25.00	1
\.


--
-- TOC entry 4904 (class 0 OID 16979)
-- Dependencies: 230
-- Data for Name: material_supplier; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.material_supplier (id, material_id, supplier_id) FROM stdin;
1	13	19
2	2	3
3	2	9
4	6	19
5	15	1
6	5	6
7	1	4
8	15	20
9	7	9
10	12	4
11	1	1
12	14	19
13	16	17
14	12	1
15	3	9
16	6	20
17	12	12
18	4	9
19	11	11
20	17	17
21	10	12
22	8	17
23	1	6
24	11	15
25	3	3
26	5	9
27	8	19
28	17	20
29	18	20
30	9	18
31	20	20
32	3	4
33	16	15
34	5	10
35	15	15
36	4	4
37	13	12
38	6	7
39	14	12
40	2	1
41	10	18
42	18	7
43	7	11
44	18	13
45	4	3
46	10	16
47	10	7
48	14	16
49	14	8
50	19	16
51	11	14
52	16	13
53	13	16
54	11	13
55	7	2
56	15	14
57	17	7
58	8	2
59	7	7
60	3	5
61	20	7
62	5	5
63	9	7
64	1	10
65	9	16
66	4	10
67	19	12
68	9	8
69	18	2
70	20	5
71	16	10
72	6	2
73	19	8
74	17	5
75	20	8
76	2	5
77	8	11
78	19	5
79	13	8
80	12	10
\.


--
-- TOC entry 4894 (class 0 OID 16910)
-- Dependencies: 220
-- Data for Name: material_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.material_type (id, name, lose_percentage) FROM stdin;
1	Пластичные материалы	0.0012
2	Добавка	0.0020
3	Электролит	0.0015
4	Глазурь	0.0030
5	Пигмент	0.0025
\.


--
-- TOC entry 4906 (class 0 OID 16998)
-- Dependencies: 232
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (id, name, type_id, min_partner_price, roll_width, param1, param2) FROM stdin;
2	Обои "Прованс"	2	920.00	1.00	2.80	2.70
3	Обои "Классика"	3	780.00	0.53	2.20	2.90
4	Обои "Мозаика Люкс"	4	1150.75	1.06	3.00	3.30
5	Обои "Минимализм"	1	690.00	0.53	2.00	2.40
6	Обои "Нежность"	2	995.00	1.06	2.60	2.80
8	Обои "Ретро"	4	1025.00	1.00	2.40	2.90
1	Обои "Городской стиль"	1	850.50	1.07	2.50	3.10
7	Обои "Гранит"	4	880.00	1.06	2.90	3.00
15	ртилл	3	600.00	0.70	\N	\N
\.


--
-- TOC entry 4908 (class 0 OID 17014)
-- Dependencies: 234
-- Data for Name: product_material; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_material (id, product_id, material_id, material_qty) FROM stdin;
1	1	1	2.50
2	1	13	0.10
3	1	6	1.25
4	2	2	2.00
5	2	14	0.08
6	2	11	1.50
7	3	1	2.20
8	3	3	1.00
9	3	15	0.50
10	4	4	3.00
11	4	5	1.20
12	4	13	0.15
13	4	17	0.05
14	5	2	1.80
15	5	12	0.80
16	5	14	0.09
17	6	8	2.50
18	6	13	0.12
19	6	16	1.10
20	7	17	0.25
21	7	6	1.40
22	7	1	2.80
23	8	15	1.00
24	8	13	0.10
25	8	11	1.50
\.


--
-- TOC entry 4898 (class 0 OID 16929)
-- Dependencies: 224
-- Data for Name: product_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_type (id, name, coeff_type) FROM stdin;
2	Тип продукции 2	8.590
3	Тип продукции 3	3.450
4	Тип продукции 4	5.600
1	Тип продукции 1	1.200
\.


--
-- TOC entry 4896 (class 0 OID 16920)
-- Dependencies: 222
-- Data for Name: supplier_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.supplier_type (id, name) FROM stdin;
1	ЗАО
2	ООО
3	ПАО
4	ОАО
\.


--
-- TOC entry 4900 (class 0 OID 16939)
-- Dependencies: 226
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (id, name, type_id, inn, rating, start_date) FROM stdin;
1	БрянскСтройресурс	1	9432455179	8	2015-12-20
2	Стройкомплект	1	7803888520	7	2017-09-13
3	Железногорская руда	2	8430391035	7	2016-12-23
4	Белая гора	2	4318170454	8	2019-05-27
5	Тульский обрабатывающий завод 	2	7687851800	7	2015-06-16
6	ГорТехРазработка	3	6119144874	9	2021-12-27
7	Сапфир	4	1122170258	3	2022-04-10
8	ХимБытСервис	3	8355114917	5	2022-03-13
9	ВоронежРудоКомбинат	4	3532367439	8	2023-11-11
10	Смоленский добывающий комбинат	4	2362431140	3	2018-11-23
11	МосКарьер	3	4159215346	2	2012-07-07
12	КурскРесурс	1	9032455179	4	2021-07-23
13	Нижегородская разработка	4	3776671267	9	2016-05-23
14	Речная долина	4	7447864518	8	2015-06-25
15	Карелия добыча	3	9037040523	6	2017-03-09
16	Московский ХимЗавод	3	6221520857	4	2015-05-07
17	Горная компания	1	2262431140	3	2020-12-22
18	Минерал Ресурс	2	4155215346	7	2015-05-22
19	Арсенал	1	3961234561	5	2010-11-25
20	КамчаткаСтройМинералы	1	9600275878	7	2016-12-20
\.


--
-- TOC entry 4892 (class 0 OID 16901)
-- Dependencies: 218
-- Data for Name: unit_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.unit_type (id, name) FROM stdin;
1	кг
2	л
\.


--
-- TOC entry 4923 (class 0 OID 0)
-- Dependencies: 227
-- Name: material_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.material_id_seq', 20, true);


--
-- TOC entry 4924 (class 0 OID 0)
-- Dependencies: 229
-- Name: material_supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.material_supplier_id_seq', 80, true);


--
-- TOC entry 4925 (class 0 OID 0)
-- Dependencies: 219
-- Name: material_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.material_type_id_seq', 5, true);


--
-- TOC entry 4926 (class 0 OID 0)
-- Dependencies: 231
-- Name: product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_id_seq', 15, true);


--
-- TOC entry 4927 (class 0 OID 0)
-- Dependencies: 233
-- Name: product_material_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_material_id_seq', 25, true);


--
-- TOC entry 4928 (class 0 OID 0)
-- Dependencies: 223
-- Name: product_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_type_id_seq', 4, true);


--
-- TOC entry 4929 (class 0 OID 0)
-- Dependencies: 221
-- Name: supplier_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.supplier_type_id_seq', 4, true);


--
-- TOC entry 4930 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 20, true);


--
-- TOC entry 4931 (class 0 OID 0)
-- Dependencies: 217
-- Name: unit_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.unit_type_id_seq', 2, true);


--
-- TOC entry 4723 (class 2606 OID 16967)
-- Name: material material_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material
    ADD CONSTRAINT material_name_key UNIQUE (name);


--
-- TOC entry 4725 (class 2606 OID 16965)
-- Name: material material_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material
    ADD CONSTRAINT material_pkey PRIMARY KEY (id);


--
-- TOC entry 4727 (class 2606 OID 16986)
-- Name: material_supplier material_supplier_material_id_supplier_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_supplier
    ADD CONSTRAINT material_supplier_material_id_supplier_id_key UNIQUE (material_id, supplier_id);


--
-- TOC entry 4729 (class 2606 OID 16984)
-- Name: material_supplier material_supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_supplier
    ADD CONSTRAINT material_supplier_pkey PRIMARY KEY (id);


--
-- TOC entry 4705 (class 2606 OID 16918)
-- Name: material_type material_type_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_type
    ADD CONSTRAINT material_type_name_key UNIQUE (name);


--
-- TOC entry 4707 (class 2606 OID 16916)
-- Name: material_type material_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_type
    ADD CONSTRAINT material_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4735 (class 2606 OID 17020)
-- Name: product_material product_material_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_material
    ADD CONSTRAINT product_material_pkey PRIMARY KEY (id);


--
-- TOC entry 4737 (class 2606 OID 17022)
-- Name: product_material product_material_product_id_material_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_material
    ADD CONSTRAINT product_material_product_id_material_id_key UNIQUE (product_id, material_id);


--
-- TOC entry 4731 (class 2606 OID 17007)
-- Name: product product_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_name_key UNIQUE (name);


--
-- TOC entry 4733 (class 2606 OID 17005)
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (id);


--
-- TOC entry 4713 (class 2606 OID 16937)
-- Name: product_type product_type_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_type
    ADD CONSTRAINT product_type_name_key UNIQUE (name);


--
-- TOC entry 4715 (class 2606 OID 16935)
-- Name: product_type product_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_type
    ADD CONSTRAINT product_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4709 (class 2606 OID 16927)
-- Name: supplier_type supplier_type_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier_type
    ADD CONSTRAINT supplier_type_name_key UNIQUE (name);


--
-- TOC entry 4711 (class 2606 OID 16925)
-- Name: supplier_type supplier_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier_type
    ADD CONSTRAINT supplier_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4717 (class 2606 OID 16949)
-- Name: suppliers suppliers_inn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_inn_key UNIQUE (inn);


--
-- TOC entry 4719 (class 2606 OID 16947)
-- Name: suppliers suppliers_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_name_key UNIQUE (name);


--
-- TOC entry 4721 (class 2606 OID 16945)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- TOC entry 4701 (class 2606 OID 16908)
-- Name: unit_type unit_type_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unit_type
    ADD CONSTRAINT unit_type_name_key UNIQUE (name);


--
-- TOC entry 4703 (class 2606 OID 16906)
-- Name: unit_type unit_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unit_type
    ADD CONSTRAINT unit_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4741 (class 2606 OID 16987)
-- Name: material_supplier material_supplier_material_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_supplier
    ADD CONSTRAINT material_supplier_material_id_fkey FOREIGN KEY (material_id) REFERENCES public.material(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4742 (class 2606 OID 16992)
-- Name: material_supplier material_supplier_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material_supplier
    ADD CONSTRAINT material_supplier_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4739 (class 2606 OID 16968)
-- Name: material material_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material
    ADD CONSTRAINT material_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.material_type(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 4740 (class 2606 OID 16973)
-- Name: material material_unit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.material
    ADD CONSTRAINT material_unit_id_fkey FOREIGN KEY (unit_id) REFERENCES public.unit_type(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 4744 (class 2606 OID 17028)
-- Name: product_material product_material_material_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_material
    ADD CONSTRAINT product_material_material_id_fkey FOREIGN KEY (material_id) REFERENCES public.material(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4745 (class 2606 OID 17023)
-- Name: product_material product_material_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_material
    ADD CONSTRAINT product_material_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.product(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4743 (class 2606 OID 17008)
-- Name: product product_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.product_type(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- TOC entry 4738 (class 2606 OID 16950)
-- Name: suppliers suppliers_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.supplier_type(id) ON UPDATE CASCADE ON DELETE SET NULL;


-- Completed on 2025-10-23 14:35:26

--
-- PostgreSQL database dump complete
--

\unrestrict Cra1hy12KmUdx0l9O6bwLqfFGr2hXApHG9ngCxZxMiSwxC5hClvcBPfj7O7cnfJ

