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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    name character varying(100) NOT NULL,
    mass numeric(15,2),
    age_in_millions_of_years integer,
    description text,
    is_active boolean
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_holes_black_holes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_holes_black_holes_id_seq OWNER TO freecodecamp;

--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_holes_black_holes_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    planets_with_life integer,
    distance_from_earth numeric(15,2),
    description text,
    has_life boolean,
    habitable boolean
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
    name character varying(100) NOT NULL,
    diameter integer,
    orbit_days integer,
    description text,
    gravity numeric(10,2),
    has_water boolean,
    is_spherical boolean,
    planet_id integer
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
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    diameter integer,
    description text,
    gravity numeric(10,2),
    has_life boolean,
    has_water boolean,
    star_id integer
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
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    temperature integer,
    description text,
    is_spherical boolean,
    mass numeric(10,2),
    has_planet boolean,
    galaxy_id integer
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
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_holes_black_holes_id_seq'::regclass);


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
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 'Sagittarius A*', 4300000.00, 13600, 'Supermassive black hole at the center of the Milky Way', true);
INSERT INTO public.black_hole VALUES (2, 'M87*', 6500000000.00, 13000, 'Black hole at the center of Messier 87', true);
INSERT INTO public.black_hole VALUES (3, 'Cygnus X-1', 21.20, 6000, 'Stellar-mass black hole', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 1, 0.00, 'Our home galaxy', true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 0, 2537000.00, 'Nearest large galaxy', false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 10000, 2, 3000000.00, 'Spiral galaxy', true, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 12000, 1, 23000000.00, 'Spiral galaxy', false, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 13000, 0, 29000000.00, 'Bright galaxy', false, false);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 11000, 3, 21000000.00, 'Face-on spiral galaxy', true, true);
INSERT INTO public.galaxy VALUES (7, 'Cartwheel', 9000, 0, 500000000.00, 'Ring galaxy', false, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 27, 'Earth''s moon', 1.62, true, true, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 0, 'Moon of Mars', 0.01, false, false, 2);
INSERT INTO public.moon VALUES (3, 'Nova I', 1800, 18, 'Natural satellite of Nova', 0.90, true, true, 3);
INSERT INTO public.moon VALUES (21, 'Europa', 3121, 4, 'Moon of Jupiter', 1.31, true, true, 16);
INSERT INTO public.moon VALUES (22, 'Ganymede', 5268, 7, 'Largest moon', 1.43, true, true, 16);
INSERT INTO public.moon VALUES (23, 'Callisto', 4821, 17, 'Moon of Jupiter', 1.24, true, true, 16);
INSERT INTO public.moon VALUES (24, 'Io', 3643, 2, 'Volcanic moon', 1.80, false, true, 16);
INSERT INTO public.moon VALUES (25, 'Titan', 5150, 16, 'Moon of Saturn', 1.35, true, true, 17);
INSERT INTO public.moon VALUES (26, 'Enceladus', 504, 1, 'Ice moon', 0.11, true, true, 17);
INSERT INTO public.moon VALUES (27, 'Rhea', 1528, 5, 'Moon of Saturn', 0.26, false, true, 17);
INSERT INTO public.moon VALUES (28, 'Dione', 1123, 3, 'Moon of Saturn', 0.23, false, true, 17);
INSERT INTO public.moon VALUES (29, 'Titania', 1578, 9, 'Moon of Uranus', 0.38, false, true, 18);
INSERT INTO public.moon VALUES (30, 'Oberon', 1523, 14, 'Moon of Uranus', 0.35, false, true, 18);
INSERT INTO public.moon VALUES (31, 'Triton', 2706, 6, 'Moon of Neptune', 0.78, true, true, 19);
INSERT INTO public.moon VALUES (32, 'Nereid', 340, 360, 'Moon of Neptune', 0.07, false, false, 19);
INSERT INTO public.moon VALUES (33, 'Charon', 1212, 6, 'Moon of Nova', 0.29, false, true, 3);
INSERT INTO public.moon VALUES (34, 'Deimos', 12, 1, 'Moon of Mars', 0.00, false, false, 2);
INSERT INTO public.moon VALUES (35, 'Miranda', 471, 1, 'Moon of Uranus', 0.08, false, true, 18);
INSERT INTO public.moon VALUES (36, 'Ariel', 1158, 3, 'Moon of Uranus', 0.27, false, true, 18);
INSERT INTO public.moon VALUES (37, 'Umbriel', 1169, 4, 'Moon of Uranus', 0.23, false, true, 18);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4500, 12742, 'Our planet', 9.81, true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4500, 6779, 'Red planet', 3.71, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Nova', 3000, 14000, 'Rocky exoplanet', 11.20, false, true, 3);
INSERT INTO public.planet VALUES (14, 'Venus', 4500, 12104, 'Hot planet', 8.87, false, false, 1);
INSERT INTO public.planet VALUES (15, 'Mercury', 4500, 4879, 'Closest planet', 3.70, false, false, 1);
INSERT INTO public.planet VALUES (16, 'Jupiter', 4500, 139820, 'Gas giant', 24.79, false, false, 1);
INSERT INTO public.planet VALUES (17, 'Saturn', 4500, 116460, 'Ringed planet', 10.44, false, false, 1);
INSERT INTO public.planet VALUES (18, 'Uranus', 4500, 50724, 'Ice giant', 8.69, false, true, 2);
INSERT INTO public.planet VALUES (19, 'Neptune', 4500, 49244, 'Blue giant', 11.15, false, true, 2);
INSERT INTO public.planet VALUES (20, 'Kepler-22b', 4000, 30000, 'Exoplanet', 15.00, false, true, 3);
INSERT INTO public.planet VALUES (21, 'Proxima b', 4800, 12000, 'Nearby exoplanet', 10.50, false, true, 2);
INSERT INTO public.planet VALUES (22, 'Gliese 581g', 7000, 15000, 'Potentially habitable', 9.20, false, true, 4);
INSERT INTO public.planet VALUES (23, 'HD 209458 b', 5000, 143000, 'Hot Jupiter', 9.00, false, false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 5778, 'Our star', true, 1.00, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4500, 3042, 'Nearest star', true, 0.12, true, 2);
INSERT INTO public.star VALUES (3, 'TRI-1', 5000, 6200, 'Star in Triangulum', true, 1.30, true, 3);
INSERT INTO public.star VALUES (4, 'Sirius', 300, 9940, 'Brightest star', true, 2.06, true, 1);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 10, 3500, 'Red supergiant', true, 18.00, true, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 8, 12100, 'Blue supergiant', true, 21.00, true, 2);
INSERT INTO public.star VALUES (7, 'Vega', 455, 9602, 'Bright star', true, 2.14, true, 2);


--
-- Name: black_holes_black_holes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_holes_black_holes_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 37, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 23, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_holes_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_holes_name_key UNIQUE (name);


--
-- Name: black_hole black_holes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_holes_pkey PRIMARY KEY (black_hole_id);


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

