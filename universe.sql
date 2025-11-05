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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    orbital_period_years numeric(5,2) NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    size_ly integer NOT NULL,
    number_of_stars bigint,
    constellation character varying(40)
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
    name character varying(40) NOT NULL,
    orbital_period_days numeric(6,2),
    random_facts text,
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
    name character varying(40) NOT NULL,
    is_exoplanet boolean NOT NULL,
    orbital_period_days numeric(7,2) NOT NULL,
    gravity_ms2 numeric(6,2),
    is_terrestrial boolean,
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
    name character varying(40) NOT NULL,
    constellation character varying(40),
    temperature_k integer NOT NULL,
    mass_solar_mass numeric(7,3),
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley''s Comet', 74.70);
INSERT INTO public.comet VALUES (2, 'Tempel 1', 5.59);
INSERT INTO public.comet VALUES (3, 'Comet Encke', 3.30);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda Galaxy', 152000, 1000000000000, 'Andromeda');
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 87400, 100000000000, 'Sagittarius');
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy', 61120, 40000000000, 'Triangulum');
INSERT INTO public.galaxy VALUES (4, 'Pinwheel Galaxy', 252000, NULL, 'Ursa Major');
INSERT INTO public.galaxy VALUES (5, 'Hoag''s Object', 148110, NULL, 'Serpens Caput');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 32200, 20000000000, 'Dorado/Mensa');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Titan', 15.94, 'Titan is the second-largest moon in the solar system, notable for having a dense atmosphere as the only moon in the solar system. It has stable bodies of surface liquid - rivers, lakes, and seas of liquid methane and ethane.', 6);
INSERT INTO public.moon VALUES (2, 'Moon', 27.32, 'The Moon and Earth gravitationally pull on each other. The resulting tidal forces are the main drivers of Earth''s tides, and have forced the Moon to face Earth with always the same near side.', 3);
INSERT INTO public.moon VALUES (3, 'Ganymede', 7.15, 'Ganymede is the largest and most massive moon in the Solar System, larger than the planet Mercury. It is composed of silicate rock and water in approximately equal proportions. Its internal ocean potentially contains more water than all of Earth''s oceans combined.', 5);
INSERT INTO public.moon VALUES (4, 'Rhea', 4.52, 'Rhea is the second-largest moon of Saturn and the ninth-largest moon in the Solar System. It is tidally locked, like Saturn''s other major moons. It has been visited by both Voyager probes.', 6);
INSERT INTO public.moon VALUES (5, 'Ariel', 2.52, ' Ariel orbits and rotates in Uranus'' equitorial plane, giving the moon an extreme seasonal cycle. All of Uranus'' moons are named after characters from the works of William Shakespeare or Alexander Pope''s The Rape of the Lock', 7);
INSERT INTO public.moon VALUES (6, 'Triton', 5.88, ' It is the only moon of Neptune massive enough to be rounded under its own gravity and hosts a thin, hazy atmosphere. It orbits Neptune in a retrograde orbit revolving in the opposite direction to the parent planet''s rotation', 8);
INSERT INTO public.moon VALUES (7, 'Charon', 6.39, 'With half the diameter and one-eighth the mass of Pluto, Charon is a very large moon in comparison to its parent body. Its gravitational influence is such that the barycenter of the Plutonian system lies outside Pluto, and the two bodies are tidally locked to each other.', 9);
INSERT INTO public.moon VALUES (8, 'Phobos', 0.32, 'Phobos is the larger of the two natural satellites of Mars. It is named after the Greek god of fear and panic, the son of Ares and twin brother of Deimos.', 4);
INSERT INTO public.moon VALUES (9, 'Deimos', 1.26, 'It is named after Deimos, the Ancient Greek god and personification of dread and terror.', 4);
INSERT INTO public.moon VALUES (10, 'Europa', 3.55, 'Europa has the smoothest surface of any known solid object in the Solar System. The apparent youth and smoothness of the surface is due to a water ocean beneath the surface, which could conceivably harbor extraterrestrial life.', 5);
INSERT INTO public.moon VALUES (11, 'Callisto', 16.69, 'It is the third-largest moon in the Solar System also its surface is the oldest and most heavily cratered in the Solar System.', 5);
INSERT INTO public.moon VALUES (12, 'Io', 1.77, 'It has the highest density and strongest surface gravity of any natural satellite, and the lowest amount of water by atomic ratio of any known astronomical object in the Solar System.', 5);
INSERT INTO public.moon VALUES (13, 'Amalthea', 0.50, 'It was the fifth moon of Jupiter to be discovered. It was the last natural satellite to be discovered by direct visual observation.', 5);
INSERT INTO public.moon VALUES (14, 'Enceladus', 1.37, ' It is covered by clean, freshly deposited snow hundreds of meters thick, making it one of the most reflective bodies of the Solar System.', 6);
INSERT INTO public.moon VALUES (15, 'Tethys', 1.89, 'Tethys has a low density of 0.98 g/cm3, the lowest of all the major moons in the Solar System, indicating that it is made of water ice with just a small fraction of rock.', 6);
INSERT INTO public.moon VALUES (16, 'Titania', 8.71, 'It is the largest moon of Uranus and the eighth-largest moon in the Solar System. Voyager 2 took several images of Titania, which allowed mapping of about 40% of its surface', 7);
INSERT INTO public.moon VALUES (17, 'Oberon', 13.46, 'It is the outermost and second-largest moon of the planet Uranus and the tenth-largest moon in the Solar System.', 7);
INSERT INTO public.moon VALUES (18, 'Iapetus', 79.32, 'It is the outermost of Saturn''s large moons. There is  a striking difference in coloration between its dark leading hemisphere and its bright trailing hemisphere.', 6);
INSERT INTO public.moon VALUES (19, 'Proteus', 1.12, 'Instead of an ellipsoid it is shaped more like an irregular polyhedron with several slightly concave facets and relief as high as 20 km.', 8);
INSERT INTO public.moon VALUES (20, 'Phoebe', 550.56, 'It was the first natural satellite to be discovered photographically and also the first target encountered upon the arrival of the Cassini spacecraft in the Saturn system in 2004.', 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 87.97, 3.70, true, 6);
INSERT INTO public.planet VALUES (2, 'Venus', false, 224.70, 8.87, true, 6);
INSERT INTO public.planet VALUES (3, 'Earth', false, 365.26, 9.81, true, 6);
INSERT INTO public.planet VALUES (4, 'Mars', false, 686.98, 3.72, true, 6);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 4332.59, 24.79, false, 6);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 10755.70, 10.44, false, 6);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 30688.50, 8.69, false, 6);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 60195.00, 11.27, false, 6);
INSERT INTO public.planet VALUES (9, 'Pluto', false, 90560.00, 0.62, false, 6);
INSERT INTO public.planet VALUES (10, 'Tau Ceti e', true, 168.00, NULL, NULL, 4);
INSERT INTO public.planet VALUES (11, 'Dimidium', true, 4.23, 7.90, false, 5);
INSERT INTO public.planet VALUES (12, 'Kepler-452b', true, 384.84, 18.64, NULL, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'AE Andromedae', 'Andromeda', 20000, 120.000, 1);
INSERT INTO public.star VALUES (2, 'alfa Andromedae', 'Andromeda', 7935, 1.875, 2);
INSERT INTO public.star VALUES (4, 'Tau Ceti', 'Cetus', 5320, 0.800, 2);
INSERT INTO public.star VALUES (5, '51 Pegasi', 'Pegasus', 5768, 1.090, 2);
INSERT INTO public.star VALUES (6, 'Sun', NULL, 5772, 1.000, 2);
INSERT INTO public.star VALUES (3, 'R136a1', 'Dorado', 46000, 291.000, 6);
INSERT INTO public.star VALUES (7, 'Kepler-452', 'Cygnus', 5757, 1.037, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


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

