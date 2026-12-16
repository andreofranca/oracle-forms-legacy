-- =====================================================================
-- validacoes_forms.sql
-- Tirar a validação do trigger e dar um dono só para a regra
--
-- Antes: cada tela Forms tinha sua cópia da validação no trigger.
-- Depois: package no banco; Forms, APEX e API chamam a mesma função.
-- =====================================================================

CREATE OR REPLACE PACKAGE pkg_pedidos AS
  -- Retorna NULL se válido; senão, a mensagem para exibir ao usuário.
  FUNCTION validar_pedido (
    p_cliente_id IN NUMBER,
    p_valor      IN NUMBER
  ) RETURN VARCHAR2;
END pkg_pedidos;
/

CREATE OR REPLACE PACKAGE BODY pkg_pedidos AS

  FUNCTION validar_pedido (
    p_cliente_id IN NUMBER,
    p_valor      IN NUMBER
  ) RETURN VARCHAR2 AS
    v_ativo NUMBER;
  BEGIN
    IF p_valor IS NULL OR p_valor <= 0 THEN
      RETURN 'Valor do pedido deve ser positivo.';
    END IF;

    SELECT COUNT(*) INTO v_ativo
      FROM clientes
     WHERE id = p_cliente_id
       AND ativo = 'S';

    IF v_ativo = 0 THEN
      RETURN 'Cliente inexistente ou inativo.';
    END IF;

    RETURN NULL;  -- válido
  END validar_pedido;

END pkg_pedidos;
/

-- No Forms, o trigger WHEN-VALIDATE-RECORD vira só isto:
--   DECLARE
--     v_erro VARCHAR2(200);
--   BEGIN
--     v_erro := pkg_pedidos.validar_pedido(:pedidos.cliente_id,
--                                          :pedidos.valor);
--     IF v_erro IS NOT NULL THEN
--       MESSAGE(v_erro);
--       RAISE FORM_TRIGGER_FAILURE;
--     END IF;
--   END;
--
-- A mesma função é chamada pela API e pelo APEX: uma regra, três telas,
-- zero divergência.
