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
    name character varying(100) NOT NULL,
    galaxy_types text,
    distance_from_earth numeric NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer NOT NULL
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
    planet_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    radius_km integer NOT NULL,
    description text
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
    star_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_order integer NOT NULL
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
    galaxy_id integer NOT NULL,
    is_spherical boolean NOT NULL,
    has_life boolean DEFAULT false,
    brightness_level integer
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
-- Name: star_system_info; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_system_info (
    star_system_info_id integer NOT NULL,
    name character varying(100) NOT NULL,
    number_of_stars integer NOT NULL,
    is_mapped boolean NOT NULL
);


ALTER TABLE public.star_system_info OWNER TO freecodecamp;

--
-- Name: star_system_info_star_system_info_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_system_info_star_system_info_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_system_info_star_system_info_id_seq OWNER TO freecodecamp;

--
-- Name: star_system_info_star_system_info_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_system_info_star_system_info_id_seq OWNED BY public.star_system_info.star_system_info_id;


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
-- Name: star_system_info star_system_info_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_system_info ALTER COLUMN star_system_info_id SET DEFAULT nextval('public.star_system_info_star_system_info_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, false, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2.5, false, 10000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2.7, false, 12000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 29.3, false, 13000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 23.1, false, 400);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Elliptical', 11.0, true, 13000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, true, 1737, 'Orbits Earth');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, false, 11, 'Small Mars moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, false, 6, 'Small Mars moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, true, 1821, 'Volcanic activity');
INSERT INTO public.moon VALUES (5, 'Europa', 5, true, 1560, 'Subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, true, 2634, 'Largest moon');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, true, 2410, 'Heavily cratered');
INSERT INTO public.moon VALUES (8, 'Mimas', 6, true, 198, 'Death star lookalike');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, true, 252, 'Icy geysers');
INSERT INTO public.moon VALUES (10, 'Tethys', 6, true, 531, 'Large crater');
INSERT INTO public.moon VALUES (11, 'Dione', 6, true, 561, 'Ice moon');
INSERT INTO public.moon VALUES (12, 'Rhea', 6, true, 763, 'Oxygen atmosphere');
INSERT INTO public.moon VALUES (13, 'Titan', 6, true, 2574, 'Thick atmosphere');
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, true, 734, 'Two-toned color');
INSERT INTO public.moon VALUES (15, 'Ariel', 7, true, 578, 'Uranus moon');
INSERT INTO public.moon VALUES (16, 'Umbriel', 7, true, 584, 'Darkest moon');
INSERT INTO public.moon VALUES (17, 'Titania', 7, true, 788, 'Largest Uranus moon');
INSERT INTO public.moon VALUES (18, 'Oberon', 7, true, 761, 'Old surface');
INSERT INTO public.moon VALUES (19, 'Miranda', 7, true, 235, 'Extreme topography');
INSERT INTO public.moon VALUES (20, 'Triton', 8, true, 1353, 'Retrograde orbit');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 1, false, true, 2);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, true, 3);
INSERT INTO public.planet VALUES (4, 'Mars', 1, false, true, 4);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, false, true, 5);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, false, true, 6);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, false, true, 7);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, false, true, 8);
INSERT INTO public.planet VALUES (9, 'Proxima b', 3, false, true, 1);
INSERT INTO public.planet VALUES (10, 'Sirius Prime', 2, false, true, 1);
INSERT INTO public.planet VALUES (11, 'Betelgeuse Alpha', 4, false, true, 1);
INSERT INTO public.planet VALUES (12, 'Vega Minor', 6, false, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, true, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 1, true, false, 2);
INSERT INTO public.star VALUES (3, 'Alpha Centauri', 1, true, false, 3);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, true, false, 10);
INSERT INTO public.star VALUES (5, 'Rigel', 1, true, false, 8);
INSERT INTO public.star VALUES (6, 'Vega', 1, true, false, 5);


--
-- Data for Name: star_system_info; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_system_info VALUES (1, 'Solar System', 1, true);
INSERT INTO public.star_system_info VALUES (2, 'Alpha Centauri System', 3, true);
INSERT INTO public.star_system_info VALUES (3, 'Sirius System', 2, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: star_system_info_star_system_info_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_system_info_star_system_info_id_seq', 4, true);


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
-- Name: star_system_info star_system_info_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_system_info
    ADD CONSTRAINT star_system_info_name_key UNIQUE (name);


--
-- Name: star_system_info star_system_info_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_system_info
    ADD CONSTRAINT star_system_info_pkey PRIMARY KEY (star_system_info_id);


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

