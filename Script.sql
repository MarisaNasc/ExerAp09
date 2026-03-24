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


--- Questão 1.3 ---
--- Estrutura com IF

DO $$
DECLARE
    op INTEGER := valor_aleatorio_entre(1, 4);
    n1 INTEGER := valor_aleatorio_entre(1, 100);
    n2 INTEGER := valor_aleatorio_entre(1, 100);
    resultado NUMERIC;
BEGIN    

    RAISE NOTICE 'Operação escolhida: %', op;

    IF op = 1 THEN
        resultado := n1 + n2;
        RAISE NOTICE '% + % = %', n1, n2, resultado;

    ELSIF op = 2 THEN
        resultado := n1 - n2;
        RAISE NOTICE '% - % = %', n1, n2, resultado;

    ELSIF op = 3 THEN
        resultado := n1 * n2;
        RAISE NOTICE '% * % = %', n1, n2, resultado;

    ELSIF op = 4 THEN
        IF n2 <> 0 THEN
            resultado := n1 / n2;
            RAISE NOTICE '% / % = %', n1, n2, resultado;
        ELSE
            RAISE NOTICE 'Divisão por zero!';
        END IF;
    END IF;

END;
$$;

--- Questão 1.3 com Case ---
DO $$
DECLARE
    op INTEGER := valor_aleatorio_entre(1, 4);
    n1 INTEGER := valor_aleatorio_entre(1, 10);
    n2 INTEGER := valor_aleatorio_entre(1, 10);
    resultado NUMERIC;
BEGIN    

    RAISE NOTICE 'Operação escolhida: %', op;

    CASE op
        WHEN 1 THEN
            resultado := n1 + n2;
            RAISE NOTICE '% + % = %', n1, n2, resultado;

        WHEN 2 THEN
            resultado := n1 - n2;
            RAISE NOTICE '% - % = %', n1, n2, resultado;

        WHEN 3 THEN
            resultado := n1 * n2;
            RAISE NOTICE '% * % = %', n1, n2, resultado;

        WHEN 4 THEN
            CASE
                WHEN n2 <> 0 THEN
                    resultado := n1 / n2;
                    RAISE NOTICE '% / % = %', n1, n2, resultado;
                ELSE
                    RAISE NOTICE 'Divisão por zero!';
            END CASE;
    END CASE;

END;
$$;

--- Questão 1.4 com Case ---

DO $$
DECLARE
    valor_compra INT := valor_aleatorio_entre(1, 100);
    valor_venda INT;
BEGIN    

    IF valor_compra < 20 THEN
        valor_venda := valor_compra + (valor_compra * 0.45);
    ELSE
        valor_venda := valor_compra + (valor_compra * 0.30);
    END IF;

    RAISE NOTICE 'Valor de compra: R$ %', valor_compra;
    RAISE NOTICE 'Valor de venda: R$ %', valor_venda;

END;
$$;

--- Questão 1.4 com Case ---

DO $$
DECLARE
    valor_compra INT := valor_aleatorio_entre(1, 100);
    valor_venda INT;
BEGIN

    CASE
        WHEN valor_compra < 20 THEN
            valor_venda := valor_compra + (valor_compra * 0.45);
        ELSE
            valor_venda := valor_compra + (valor_compra * 0.30);
    END CASE;

    RAISE NOTICE 'Valor de compra: R$ %', valor_compra;
    RAISE NOTICE 'Valor de venda: R$ %', valor_venda;

END;
$$;