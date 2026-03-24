CREATE OR REPLACE FUNCTION valor_aleatorio_entre (lim_inferior INT, lim_superior
INT) RETURNS INT AS
$$
BEGIN
RETURN FLOOR(RANDOM() * (lim_superior - lim_inferior + 1) + lim_inferior)::INT;
END;
$$ LANGUAGE plpgsql



---- Questão 1.1 ---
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

--- Questão 1.2 ---
DO $$
DECLARE
    n INTEGER;
BEGIN
    n := valor_aleatorio_entre(1, 100);

    IF n % 3 = 0 OR n % 5 = 0 THEN
        RAISE NOTICE '% é múltiplo de 3 ou de 5', n;
    ELSE
        RAISE NOTICE '% NÃO é múltiplo de 3 nem de 5', n;
    END IF;

END;
$$;


--- Questão 1.1 com CASE ---

DO $$
DECLARE
    n INTEGER;
BEGIN
    n := valor_aleatorio_entre(1, 100);

    CASE
        WHEN n % 3 = 0 THEN
            RAISE NOTICE '% é múltiplo de 3', n;
        ELSE
            RAISE NOTICE '% NÃO é múltiplo de 3', n;
    END CASE;

END;
$$;




--- Questão 1.2 com CASE ---
DO $$
DECLARE
    n INTEGER;
BEGIN
    n := valor_aleatorio_entre(1, 100);

    CASE
        WHEN n % 3 = 0 OR n % 5 = 0 THEN
            RAISE NOTICE '% é múltiplo de 3 e ou de 5', n;
        ELSE
            RAISE NOTICE '% NÃO é múltiplo de 3 nem de 5', n;
    END CASE;

END;
$$;