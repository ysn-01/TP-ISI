-- Table: public.games

-- DROP TABLE IF EXISTS public.games;

CREATE TABLE IF NOT EXISTS public.games
(
    game_id integer NOT NULL,
    game_date timestamp with time zone,
    season integer,
    home_team_id integer,
    home_team_name character varying(100) COLLATE pg_catalog."default",
    home_team_score integer,
    visitor_team_id integer,
    visitor_team_name character varying(100) COLLATE pg_catalog."default",
    visitor_team_score integer,
    winner character varying(50) COLLATE pg_catalog."default",
    point_difference integer,
    extraction_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT games_pkey PRIMARY KEY (game_id),
    CONSTRAINT games_home_team_id_fkey FOREIGN KEY (home_team_id)
        REFERENCES public.teams (team_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,
    CONSTRAINT games_visitor_team_id_fkey FOREIGN KEY (visitor_team_id)
        REFERENCES public.teams (team_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.games
    OWNER to postgres;