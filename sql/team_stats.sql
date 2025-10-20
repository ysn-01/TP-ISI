-- Table: public.team_stats

-- DROP TABLE IF EXISTS public.team_stats;

CREATE TABLE IF NOT EXISTS public.team_stats
(
    stat_id integer NOT NULL DEFAULT nextval('team_stats_stat_id_seq'::regclass),
    team_id integer,
    team_name character varying(100) COLLATE pg_catalog."default",
    season integer,
    total_games integer,
    total_wins integer,
    total_losses integer,
    win_percentage character varying(10) COLLATE pg_catalog."default",
    total_score integer,
    avg_score numeric(5,2),
    avg_opponent_score numeric(5,2),
    calculation_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT team_stats_pkey PRIMARY KEY (stat_id),
    CONSTRAINT team_stats_team_id_fkey FOREIGN KEY (team_id)
        REFERENCES public.teams (team_id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.team_stats
    OWNER to postgres;