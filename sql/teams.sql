-- Table: public.teams

-- DROP TABLE IF EXISTS public.teams;

CREATE TABLE IF NOT EXISTS public.teams
(
    team_id integer NOT NULL,
    city character varying(50) COLLATE pg_catalog."default",
    name character varying(50) COLLATE pg_catalog."default",
    full_name character varying(100) COLLATE pg_catalog."default",
    abbreviation character varying(10) COLLATE pg_catalog."default",
    conference character varying(20) COLLATE pg_catalog."default",
    division character varying(20) COLLATE pg_catalog."default",
    extraction_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT teams_pkey PRIMARY KEY (team_id)
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.teams
    OWNER to postgres;