CREATE OR REPLACE FUNCTION valor_aleatorio_entre (lim_inferior INT, lim_superior
INT) RETURNS INT AS
$$
BEGIN
RETURN FLOOR(RANDOM() * (lim_superior - lim_inferior + 1) + lim_inferior)::INT;
END;
$$ LANGUAGE plpgsql


DO $$
DECLARE
    n INTEGER := valor_aleatorio_entre(1, 100);
BEGIN
    RAISE NOTICE 'Valor gerado %', n;
    IF n % 3 = 0 THEN
        RAISE NOTICE '% é múltiplo de 3', n;
    ELSE
        RAISE NOTICE '% NÃO é múltiplo de 3', n;
    END IF;

END;
$$;