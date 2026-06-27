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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    is_dangerous boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    n_stars integer,
    distance_from_earth integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    size_km numeric(20,2),
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Main Asteroid Belt', 'Ubicado entre las órbitas de Marte y Júpiter.', false, 1);
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 'Región exterior del sistema solar, más allá de Neptuno.', false, 1);
INSERT INTO public.asteroid_belt VALUES (3, 'Hoth Asteroid Field', 'Campo de asteroides extremadamente denso y peligroso.', true, 4);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Nuestra galaxia hogar, una espiral barrada.', 100000000, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'La galaxia espiral más cercana a la Vía Láctea.', 1000000000, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Tercera galaxia más grande del Grupo Local.', 40000000, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Galaxia espiral con un núcleo brillante y un anillo oscuro.', 100000000, 31000000);
INSERT INTO public.galaxy VALUES (5, 'Far Far Away', 'Una galaxia muy, muy lejana...', 400000000, 999999999);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Galaxia enana satélite de la Vía Láctea.', 30000000, 163000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Único satélite natural de la Tierra.', false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'La luna más grande y cercana de Marte.', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'La luna más pequeña y externa de Marte.', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Luna de Júpiter con alta actividad volcánica.', false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Luna helada de Júpiter con un océano subterráneo.', false, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'La luna más grande de todo el sistema solar.', false, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Luna joviana con la superficie más craterizada.', false, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'La luna más grande de Saturno con atmósfera densa.', false, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Luna helada de Saturno que expulsa géiseres.', false, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Luna de Saturno con un cráter que la hace lucir como la Estrella de la Muerte.', false, 6);
INSERT INTO public.moon VALUES (11, 'Iapetus', 'La luna de dos tonos de Saturno.', false, 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Segunda luna más grande de Saturno.', false, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 'Luna helada de Saturno con acantilados de hielo.', false, 6);
INSERT INTO public.moon VALUES (14, 'Tethys', 'Luna de tamaño medio de Saturno.', false, 6);
INSERT INTO public.moon VALUES (15, 'Titania', 'La luna más grande de Urano.', false, 7);
INSERT INTO public.moon VALUES (16, 'Oberon', 'La luna mayor más externa de Urano.', false, 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 'La más oscura de las lunas de Urano.', false, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 'La más brillante de las lunas de Urano.', false, 7);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Luna de Urano con superficie extremadamente accidentada.', false, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'La luna más grande de Neptuno, con órbita retrógrada.', false, 8);
INSERT INTO public.moon VALUES (21, 'Ghomrassen', 'Una de las lunas del planeta Tatooine.', false, 9);
INSERT INTO public.moon VALUES (22, 'Endor (Forest Moon)', 'Luna santuario cubierta de bosques, hogar de los Ewoks.', true, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'El planeta más pequeño y cercano al Sol.', false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'El planeta más caliente del sistema solar.', false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Nuestro planeta hogar, el pálido punto azul.', true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'El planeta rojo, objetivo de futuras exploraciones.', false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gigante gaseoso, el más grande del sistema.', false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Famoso por su prominente sistema de anillos.', false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Gigante de hielo con un eje de rotación inclinado.', false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'El planeta más alejado del Sol.', false, 1);
INSERT INTO public.planet VALUES (9, 'Tatooine', 'Planeta desértico orbitado por dos soles.', true, 4);
INSERT INTO public.planet VALUES (10, 'Kamino', 'Planeta oceánico conocido por sus instalaciones de clonación.', true, 6);
INSERT INTO public.planet VALUES (11, 'Coruscant', 'Ecumeneópolis que cubre todo el planeta.', true, 4);
INSERT INTO public.planet VALUES (12, 'Hoth', 'Planeta helado y desolado, base temporal rebelde.', false, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Estrella enana amarilla en el centro del sistema solar.', 1392700.00, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'La estrella más brillante en el cielo nocturno.', 2380000.00, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Supergigante roja en la constelación de Orión.', 1000000000.00, 1);
INSERT INTO public.star VALUES (4, 'Tatoo I', 'Sol principal del sistema Tatooine.', 1500000.00, 5);
INSERT INTO public.star VALUES (5, 'Tatoo II', 'Sol secundario del sistema Tatooine.', 1100000.00, 5);
INSERT INTO public.star VALUES (6, 'Prime', 'Estrella central del sistema Kamino.', 2000000.00, 5);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

