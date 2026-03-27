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
    name character varying(50),
    number_of_stars numeric,
    has_supermassive_black_hole boolean,
    is_visible_from_earth boolean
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
-- Name: galaxy_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_planet (
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.galaxy_planet OWNER TO freecodecamp;

--
-- Name: galaxy_star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_star (
    galaxy_id integer NOT NULL,
    star_id integer NOT NULL
);


ALTER TABLE public.galaxy_star OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer,
    name character varying(50),
    diameter_km numeric,
    is_spherical boolean,
    has_atmosphere boolean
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
    star_id integer,
    name character varying(50),
    radius_km numeric,
    has_life boolean,
    has_rings boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_moon (
    planet_id integer NOT NULL,
    moon_id integer NOT NULL
);


ALTER TABLE public.planet_moon OWNER TO freecodecamp;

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
    galaxy_id integer,
    name character varying(50),
    temperature numeric,
    is_spherical boolean,
    is_visible boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_planet (
    star_id integer NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.star_planet OWNER TO freecodecamp;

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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 250000000000, true, true);
INSERT INTO public.galaxy VALUES (2, 'andromeda', 1000000000000, true, true);
INSERT INTO public.galaxy VALUES (3, 'triangulum', 40000000000, true, true);
INSERT INTO public.galaxy VALUES (4, 'whirlpool', 100000000000, true, false);
INSERT INTO public.galaxy VALUES (5, 'sombrero', 80000000000, true, true);
INSERT INTO public.galaxy VALUES (6, 'large magellanic cloud', 30000000000, false, true);


--
-- Data for Name: galaxy_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_planet VALUES (1, 1);
INSERT INTO public.galaxy_planet VALUES (1, 2);
INSERT INTO public.galaxy_planet VALUES (1, 3);
INSERT INTO public.galaxy_planet VALUES (1, 4);
INSERT INTO public.galaxy_planet VALUES (1, 5);
INSERT INTO public.galaxy_planet VALUES (1, 6);
INSERT INTO public.galaxy_planet VALUES (1, 7);
INSERT INTO public.galaxy_planet VALUES (1, 8);
INSERT INTO public.galaxy_planet VALUES (2, 9);
INSERT INTO public.galaxy_planet VALUES (3, 10);
INSERT INTO public.galaxy_planet VALUES (4, 11);
INSERT INTO public.galaxy_planet VALUES (5, 12);


--
-- Data for Name: galaxy_star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_star VALUES (1, 1);
INSERT INTO public.galaxy_star VALUES (1, 2);
INSERT INTO public.galaxy_star VALUES (2, 3);
INSERT INTO public.galaxy_star VALUES (2, 4);
INSERT INTO public.galaxy_star VALUES (3, 5);
INSERT INTO public.galaxy_star VALUES (4, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 3, 'moon', 3474, true, false);
INSERT INTO public.moon VALUES (2, 4, 'phobos', 22, false, false);
INSERT INTO public.moon VALUES (3, 4, 'deimos', 12, false, false);
INSERT INTO public.moon VALUES (4, 5, 'io', 3643, true, false);
INSERT INTO public.moon VALUES (5, 5, 'europa', 3121, true, true);
INSERT INTO public.moon VALUES (6, 5, 'ganymede', 5268, true, true);
INSERT INTO public.moon VALUES (7, 5, 'callisto', 4820, true, false);
INSERT INTO public.moon VALUES (8, 6, 'titan', 5150, true, true);
INSERT INTO public.moon VALUES (9, 6, 'enceladus', 504, true, true);
INSERT INTO public.moon VALUES (10, 6, 'mimas', 396, true, false);
INSERT INTO public.moon VALUES (11, 6, 'tethys', 1062, true, false);
INSERT INTO public.moon VALUES (12, 6, 'dione', 1123, true, false);
INSERT INTO public.moon VALUES (13, 6, 'rhea', 1527, true, false);
INSERT INTO public.moon VALUES (14, 6, 'iapetus', 1469, true, false);
INSERT INTO public.moon VALUES (15, 8, 'triton', 2706, true, true);
INSERT INTO public.moon VALUES (16, 8, 'proteus', 420, false, false);
INSERT INTO public.moon VALUES (17, 7, 'miranda', 472, true, false);
INSERT INTO public.moon VALUES (18, 7, 'ariel', 1157, true, false);
INSERT INTO public.moon VALUES (19, 7, 'umbriel', 1169, true, false);
INSERT INTO public.moon VALUES (20, 7, 'oberon', 1523, true, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'mercury', 2440, false, false);
INSERT INTO public.planet VALUES (2, 1, 'venus', 6052, false, false);
INSERT INTO public.planet VALUES (3, 1, 'earth', 6371, true, false);
INSERT INTO public.planet VALUES (4, 1, 'mars', 3389, false, false);
INSERT INTO public.planet VALUES (5, 1, 'jupiter', 69911, false, true);
INSERT INTO public.planet VALUES (6, 1, 'saturn', 58232, false, true);
INSERT INTO public.planet VALUES (7, 1, 'uranus', 25362, false, true);
INSERT INTO public.planet VALUES (8, 1, 'neptune', 24622, false, true);
INSERT INTO public.planet VALUES (9, 2, 'kepler_22b', 24000, false, false);
INSERT INTO public.planet VALUES (10, 3, 'proxima_b', 7160, false, false);
INSERT INTO public.planet VALUES (11, 4, 'hd_209458_b', 100000, false, false);
INSERT INTO public.planet VALUES (12, 5, 'gliese_581g', 15000, false, false);


--
-- Data for Name: planet_moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_moon VALUES (3, 1);
INSERT INTO public.planet_moon VALUES (4, 2);
INSERT INTO public.planet_moon VALUES (4, 3);
INSERT INTO public.planet_moon VALUES (5, 4);
INSERT INTO public.planet_moon VALUES (5, 5);
INSERT INTO public.planet_moon VALUES (5, 6);
INSERT INTO public.planet_moon VALUES (5, 7);
INSERT INTO public.planet_moon VALUES (6, 8);
INSERT INTO public.planet_moon VALUES (6, 9);
INSERT INTO public.planet_moon VALUES (6, 10);
INSERT INTO public.planet_moon VALUES (6, 11);
INSERT INTO public.planet_moon VALUES (6, 12);
INSERT INTO public.planet_moon VALUES (6, 13);
INSERT INTO public.planet_moon VALUES (6, 14);
INSERT INTO public.planet_moon VALUES (8, 15);
INSERT INTO public.planet_moon VALUES (8, 16);
INSERT INTO public.planet_moon VALUES (7, 17);
INSERT INTO public.planet_moon VALUES (7, 18);
INSERT INTO public.planet_moon VALUES (7, 19);
INSERT INTO public.planet_moon VALUES (7, 20);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'sun', 5778, true, true);
INSERT INTO public.star VALUES (2, 1, 'sirius', 9940, true, true);
INSERT INTO public.star VALUES (3, 2, 'betelgeuse', 3500, true, true);
INSERT INTO public.star VALUES (4, 2, 'rigel', 12100, true, true);
INSERT INTO public.star VALUES (5, 3, 'polaris', 6015, true, true);
INSERT INTO public.star VALUES (6, 4, 'vega', 9602, true, true);


--
-- Data for Name: star_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_planet VALUES (1, 1);
INSERT INTO public.star_planet VALUES (1, 2);
INSERT INTO public.star_planet VALUES (1, 3);
INSERT INTO public.star_planet VALUES (1, 4);
INSERT INTO public.star_planet VALUES (1, 5);
INSERT INTO public.star_planet VALUES (1, 6);
INSERT INTO public.star_planet VALUES (1, 7);
INSERT INTO public.star_planet VALUES (1, 8);
INSERT INTO public.star_planet VALUES (2, 9);
INSERT INTO public.star_planet VALUES (3, 10);
INSERT INTO public.star_planet VALUES (4, 11);
INSERT INTO public.star_planet VALUES (5, 12);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy_planet galaxy_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet
    ADD CONSTRAINT galaxy_planet_pkey PRIMARY KEY (galaxy_id, planet_id);


--
-- Name: galaxy_star galaxy_star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_star
    ADD CONSTRAINT galaxy_star_pkey PRIMARY KEY (galaxy_id, star_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet_moon planet_moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moon
    ADD CONSTRAINT planet_moon_pkey PRIMARY KEY (planet_id, moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star_planet star_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planet
    ADD CONSTRAINT star_planet_pkey PRIMARY KEY (star_id, planet_id);


--
-- Name: galaxy_planet galaxy_planet_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet
    ADD CONSTRAINT galaxy_planet_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: galaxy_planet galaxy_planet_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_planet
    ADD CONSTRAINT galaxy_planet_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: galaxy_star galaxy_star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_star
    ADD CONSTRAINT galaxy_star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: galaxy_star galaxy_star_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_star
    ADD CONSTRAINT galaxy_star_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet_moon planet_moon_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moon
    ADD CONSTRAINT planet_moon_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: planet_moon planet_moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_moon
    ADD CONSTRAINT planet_moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
-- Name: star_planet star_planet_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planet
    ADD CONSTRAINT star_planet_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star_planet star_planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_planet
    ADD CONSTRAINT star_planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

