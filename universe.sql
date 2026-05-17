--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    description character varying(255),
    has_life boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    name character varying(255) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    description text,
    name character varying(255) NOT NULL,
    has_life boolean,
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    description text,
    name character varying(255) NOT NULL,
    has_life boolean,
    age_in_millions_of_years numeric,
    distance_from_earth numeric,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: stalite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.stalite (
    stalite_id integer NOT NULL,
    description text,
    has_life boolean,
    planet_id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.stalite OWNER TO freecodecamp;

--
-- Name: stalite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.stalite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stalite_id_seq OWNER TO freecodecamp;

--
-- Name: stalite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.stalite_id_seq OWNED BY public.stalite.stalite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    description character varying(255),
    has_life boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: stalite stalite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.stalite ALTER COLUMN stalite_id SET DEFAULT nextval('public.stalite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Blablabla', true, 66054, 1462.26, 'DARB_EL_TABANNA');
INSERT INTO public.galaxy VALUES (2, 'Blablabla', true, 6560, 5902.3031, 'XXW223');
INSERT INTO public.galaxy VALUES (3, 'baloley', true, 523, 6994.26, 'ALMANDO');
INSERT INTO public.galaxy VALUES (4, 'baloley', true, 523, 6994.26, 'BANGGRAND');
INSERT INTO public.galaxy VALUES (5, 'Blablabla', true, 6560, 5902.3031, 'XXW22F3');
INSERT INTO public.galaxy VALUES (6, 'baloley', true, 523, 6994.26, 'ALMANDSO');
INSERT INTO public.galaxy VALUES (7, 'baloley', true, 523, 6994.26, 'BAANGGRAND');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Blablabla', 'moon', true, 6560.23, 5902.3031, 1);
INSERT INTO public.moon VALUES (4, 'Blablabla', 'moon2', true, 6560.23, 5902.3031, 1);
INSERT INTO public.moon VALUES (5, 'Blablabla', 'moon3', true, 6560.23, 5902.3031, 3);
INSERT INTO public.moon VALUES (6, 'Blablabla', 'moon5', true, 6560.23, 5902.3031, 1);
INSERT INTO public.moon VALUES (7, 'Blablabla', 'moon4', true, 6560.23, 5902.3031, 3);
INSERT INTO public.moon VALUES (8, 'Blablabla', 'moon7', true, 6560.23, 5902.3031, 1);
INSERT INTO public.moon VALUES (9, 'Blablabla', 'moon6', true, 6560.23, 5902.3031, 3);
INSERT INTO public.moon VALUES (10, 'Blablabla', 'moon10', false, 430.20, 1200.9900, 1);
INSERT INTO public.moon VALUES (11, 'Blablabla', 'moon11', true, 1500.00, 3400.5000, 1);
INSERT INTO public.moon VALUES (12, 'Blablabla', 'moon12', false, 2700.30, 5600.2200, 1);
INSERT INTO public.moon VALUES (13, 'Blablabla', 'moon13', true, 9800.10, 9100.8800, 1);
INSERT INTO public.moon VALUES (14, 'Blablabla', 'moon14', false, 600.55, 2100.4500, 1);
INSERT INTO public.moon VALUES (15, 'Blablabla', 'moon15', true, 3100.40, 4700.3000, 1);
INSERT INTO public.moon VALUES (16, 'Blablabla', 'moon16', false, 7200.00, 8500.6000, 1);
INSERT INTO public.moon VALUES (17, 'Blablabla', 'moon17', true, 1100.20, 2600.7000, 1);
INSERT INTO public.moon VALUES (18, 'Blablabla', 'moon18', false, 3900.90, 6800.3300, 1);
INSERT INTO public.moon VALUES (19, 'Blablabla', 'moon19', true, 250.75, 900.1000, 1);
INSERT INTO public.moon VALUES (20, 'Blablabla', 'moon20', false, 5400.60, 7300.8800, 1);
INSERT INTO public.moon VALUES (21, 'Blablabla', 'moon21', true, 1800.10, 4100.2200, 1);
INSERT INTO public.moon VALUES (22, 'Blablabla', 'moon22', false, 760.40, 2200.4500, 1);
INSERT INTO public.moon VALUES (23, 'Blablabla', 'moon23', true, 9900.90, 9200.1100, 1);
INSERT INTO public.moon VALUES (24, 'Blablabla', 'moon24', false, 3300.00, 6100.3000, 1);
INSERT INTO public.moon VALUES (25, 'Blablabla', 'moon25', true, 1450.60, 3600.8800, 1);
INSERT INTO public.moon VALUES (26, 'Blablabla', 'moon26', false, 8700.25, 8400.9900, 1);
INSERT INTO public.moon VALUES (27, 'Blablabla', 'moon27', true, 520.10, 1300.7700, 1);
INSERT INTO public.moon VALUES (28, 'Blablabla', 'moon28', false, 6400.80, 7000.5500, 1);
INSERT INTO public.moon VALUES (29, 'Blablabla', 'moon29', true, 2750.30, 5000.4000, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Blablabla', 'EARTH', true, 6560.23, 5902.3031, 1);
INSERT INTO public.planet VALUES (3, 'Blablabla', 'ORANUTH', true, 6560.23, 5902.3031, 1);
INSERT INTO public.planet VALUES (4, 'baloley', 'PLAUTO', true, 522.623, 6994.26, 1);
INSERT INTO public.planet VALUES (5, 'baloley', 'NEPTUN', true, 522.623, 6994.26, 1);
INSERT INTO public.planet VALUES (9, 'Blablabla', 'ORMHIB', true, 6560.23, 5902.3031, 5);
INSERT INTO public.planet VALUES (10, 'baloley', 'ALWOM', true, 522.623, 6994.26, 3);
INSERT INTO public.planet VALUES (11, 'baloley', 'MK222', true, 522.623, 6994.26, 4);
INSERT INTO public.planet VALUES (12, 'Blablabla', 'SSSORMHIB', true, 6560.23, 5902.3031, 5);
INSERT INTO public.planet VALUES (13, 'baloley', 'SSALWOM', true, 522.623, 6994.26, 3);
INSERT INTO public.planet VALUES (14, 'baloley', 'SSMK222', true, 522.623, 6994.26, 4);
INSERT INTO public.planet VALUES (15, 'Blablabla', 'DDDSSSORMHIB', true, 6560.23, 5902.3031, 5);
INSERT INTO public.planet VALUES (16, 'baloley', 'DDDSSALWOM', true, 522.623, 6994.26, 3);
INSERT INTO public.planet VALUES (17, 'baloley', 'DDSSMK222', true, 522.623, 6994.26, 4);


--
-- Data for Name: stalite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.stalite VALUES (7, 'BLABLA', true, 1, 'STARX');
INSERT INTO public.stalite VALUES (8, 'BLABLA', true, 3, 'STARW');
INSERT INTO public.stalite VALUES (9, 'BLABLA', true, 5, 'STARY');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Blablabla', true, 65603, 5902.3031, 1, 'THE_SUN');
INSERT INTO public.star VALUES (3, 'Blablabla', true, 6560, 5902.3031, 1, 'MRAKZ110');
INSERT INTO public.star VALUES (4, 'baloley', true, 523, 6994.26, 1, 'LZ221');
INSERT INTO public.star VALUES (5, 'baloley', true, 523, 6994.26, 1, 'MMM1111');
INSERT INTO public.star VALUES (7, 'Blablabla', true, 6560, 5902.3031, 3, 'XSDXW223');
INSERT INTO public.star VALUES (8, 'baloley', true, 523, 6994.26, 2, 'ALgghMANDO');
INSERT INTO public.star VALUES (9, 'baloley', true, 523, 6994.26, 1, 'BSDANGGRAND');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 7, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 29, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 17, true);


--
-- Name: stalite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.stalite_id_seq', 9, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 9, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: stalite stalite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.stalite
    ADD CONSTRAINT stalite_name_key UNIQUE (name);


--
-- Name: stalite stalite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.stalite
    ADD CONSTRAINT stalite_pkey PRIMARY KEY (stalite_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: stalite fk_stalite_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.stalite
    ADD CONSTRAINT fk_stalite_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

