-- Table: public.logs

-- DROP TABLE IF EXISTS public.logs;

CREATE TABLE IF NOT EXISTS public.logs
(
    id_job integer,
    channel_id character varying(255) COLLATE pg_catalog."default",
    jobname character varying(255) COLLATE pg_catalog."default",
    status character varying(15) COLLATE pg_catalog."default",
    lines_read bigint,
    lines_written bigint,
    lines_updated bigint,
    lines_input bigint,
    lines_output bigint,
    lines_rejected bigint,
    errors bigint,
    startdate timestamp without time zone,
    enddate timestamp without time zone,
    logdate timestamp without time zone,
    depdate timestamp without time zone,
    replaydate timestamp without time zone,
    log_field text COLLATE pg_catalog."default"
)

TABLESPACE pg_default;

ALTER TABLE IF EXISTS public.logs
    OWNER to postgres;
-- Index: idx_logs_1

-- DROP INDEX IF EXISTS public.idx_logs_1;

CREATE INDEX IF NOT EXISTS idx_logs_1
    ON public.logs USING btree
    (id_job ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;
-- Index: idx_logs_2

-- DROP INDEX IF EXISTS public.idx_logs_2;

CREATE INDEX IF NOT EXISTS idx_logs_2
    ON public.logs USING btree
    (errors ASC NULLS LAST, status COLLATE pg_catalog."default" ASC NULLS LAST, jobname COLLATE pg_catalog."default" ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;
-- Index: idx_logs_3

-- DROP INDEX IF EXISTS public.idx_logs_3;

CREATE INDEX IF NOT EXISTS idx_logs_3
    ON public.logs USING btree
    (jobname COLLATE pg_catalog."default" ASC NULLS LAST, logdate ASC NULLS LAST)
    WITH (fillfactor=100, deduplicate_items=True)
    TABLESPACE pg_default;