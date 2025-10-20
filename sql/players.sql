-- Table: public.players

-- DROP TABLE IF EXISTS public.players;

CREATE TABLE IF NOT EXISTS public.players
(
    player_id integer NOT NULL,
    player_name character varying(50) COLLATE pg_catalog."default",
    height character varying(10) COLLATE pg_catalog."default",
    "position" character varying(10) COLLATE pg_catalog."default",
    position_meaning character varying(50) COLLATE pg_catalog."default",
    weight_lb integer,
    weight_kg numeric(6,2),
    jersey_number character varying(10) COLLATE pg_catalog."default",
    country character varying(50) COLLATE pg_catalog."default",
    team_id integer,
    team_name character varying(100) COLLATE pg_catalog."default",
    extraction_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT players_pkey PRIMARY KEY (player_id),
    CONSTRAINT players_team_id_fkey FOREIGN KEY (team_id)
        REFERENCES public.teams (team_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.players
    OWNER to postgres;