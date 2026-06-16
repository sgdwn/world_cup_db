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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(40) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(40) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (65, 2018, 'Final', 707, 708, 4, 2);
INSERT INTO public.games VALUES (66, 2018, 'Third Place', 709, 710, 2, 0);
INSERT INTO public.games VALUES (67, 2018, 'Semi-Final', 708, 710, 2, 1);
INSERT INTO public.games VALUES (68, 2018, 'Semi-Final', 707, 709, 1, 0);
INSERT INTO public.games VALUES (69, 2018, 'Quarter-Final', 708, 716, 3, 2);
INSERT INTO public.games VALUES (70, 2018, 'Quarter-Final', 710, 718, 2, 0);
INSERT INTO public.games VALUES (71, 2018, 'Quarter-Final', 709, 720, 2, 1);
INSERT INTO public.games VALUES (72, 2018, 'Quarter-Final', 707, 722, 2, 0);
INSERT INTO public.games VALUES (73, 2018, 'Eighth-Final', 710, 724, 2, 1);
INSERT INTO public.games VALUES (74, 2018, 'Eighth-Final', 718, 726, 1, 0);
INSERT INTO public.games VALUES (75, 2018, 'Eighth-Final', 709, 728, 3, 2);
INSERT INTO public.games VALUES (76, 2018, 'Eighth-Final', 720, 730, 2, 0);
INSERT INTO public.games VALUES (77, 2018, 'Eighth-Final', 708, 732, 2, 1);
INSERT INTO public.games VALUES (78, 2018, 'Eighth-Final', 716, 734, 2, 1);
INSERT INTO public.games VALUES (79, 2018, 'Eighth-Final', 722, 736, 2, 1);
INSERT INTO public.games VALUES (80, 2018, 'Eighth-Final', 707, 738, 4, 3);
INSERT INTO public.games VALUES (81, 2014, 'Final', 739, 738, 1, 0);
INSERT INTO public.games VALUES (82, 2014, 'Third Place', 741, 720, 3, 0);
INSERT INTO public.games VALUES (83, 2014, 'Semi-Final', 738, 741, 1, 0);
INSERT INTO public.games VALUES (84, 2014, 'Semi-Final', 739, 720, 7, 1);
INSERT INTO public.games VALUES (85, 2014, 'Quarter-Final', 741, 748, 1, 0);
INSERT INTO public.games VALUES (86, 2014, 'Quarter-Final', 738, 709, 1, 0);
INSERT INTO public.games VALUES (87, 2014, 'Quarter-Final', 720, 724, 2, 1);
INSERT INTO public.games VALUES (88, 2014, 'Quarter-Final', 739, 707, 1, 0);
INSERT INTO public.games VALUES (89, 2014, 'Eighth-Final', 720, 756, 2, 1);
INSERT INTO public.games VALUES (90, 2014, 'Eighth-Final', 724, 722, 2, 0);
INSERT INTO public.games VALUES (91, 2014, 'Eighth-Final', 707, 760, 2, 0);
INSERT INTO public.games VALUES (92, 2014, 'Eighth-Final', 739, 762, 2, 1);
INSERT INTO public.games VALUES (93, 2014, 'Eighth-Final', 741, 730, 2, 1);
INSERT INTO public.games VALUES (94, 2014, 'Eighth-Final', 748, 766, 2, 1);
INSERT INTO public.games VALUES (95, 2014, 'Eighth-Final', 738, 726, 1, 0);
INSERT INTO public.games VALUES (96, 2014, 'Eighth-Final', 709, 770, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (707, 'France');
INSERT INTO public.teams VALUES (708, 'Croatia');
INSERT INTO public.teams VALUES (709, 'Belgium');
INSERT INTO public.teams VALUES (710, 'England');
INSERT INTO public.teams VALUES (716, 'Russia');
INSERT INTO public.teams VALUES (718, 'Sweden');
INSERT INTO public.teams VALUES (720, 'Brazil');
INSERT INTO public.teams VALUES (722, 'Uruguay');
INSERT INTO public.teams VALUES (724, 'Colombia');
INSERT INTO public.teams VALUES (726, 'Switzerland');
INSERT INTO public.teams VALUES (728, 'Japan');
INSERT INTO public.teams VALUES (730, 'Mexico');
INSERT INTO public.teams VALUES (732, 'Denmark');
INSERT INTO public.teams VALUES (734, 'Spain');
INSERT INTO public.teams VALUES (736, 'Portugal');
INSERT INTO public.teams VALUES (738, 'Argentina');
INSERT INTO public.teams VALUES (739, 'Germany');
INSERT INTO public.teams VALUES (741, 'Netherlands');
INSERT INTO public.teams VALUES (748, 'Costa Rica');
INSERT INTO public.teams VALUES (756, 'Chile');
INSERT INTO public.teams VALUES (760, 'Nigeria');
INSERT INTO public.teams VALUES (762, 'Algeria');
INSERT INTO public.teams VALUES (766, 'Greece');
INSERT INTO public.teams VALUES (770, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 96, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 770, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games opponent_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT opponent_id FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games winner_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT winner_id FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

