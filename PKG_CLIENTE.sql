CREATE  OR REPLACE PACKAGE PKG_CLIENTE IS  


FUNCTION FN_VALIDA_EMAIL (p_email VARCHAR2) RETURN NUMBER;

FUNCTION FN_NORMALIZAR_CEP(P_CEP VARCHAR2) RETURN VARCHAR2;

PROCEDURE PRC_DELETAR_CLIENTE (P_ID NUMBER);

PROCEDURE PRC_LISTAR_CLIENTES ( p_nome   IN  VARCHAR2,p_email  IN  VARCHAR2,p_rc     OUT SYS_REFCURSOR );


PROCEDURE PRC_INSERIR_CLIENTE (p_id_cliente out number );

PROCEDURE  PRC_ATUALIZAR_CLIENTE ;

END PKG_CLIENTE;
/

CREATE OR REPLACE PACKAGE BODY PKG_CLIENTE IS 



FUNCTION FN_VALIDA_EMAIL (p_email VARCHAR2)

RETURN NUMBER
IS
    BEGIN
       IF p_email IS NULL THEN RETURN 0; END IF;

       IF REGEXP_LIKE(p_email,
         '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}(\.[A-Za-z]{2,4})*$')
       THEN
          RETURN 1;
       ELSE
          RETURN 0;
       END IF;
    END FN_VALIDA_EMAIL;


FUNCTION FN_NORMALIZAR_CEP(P_CEP VARCHAR2)
RETURN VARCHAR2
AS
    v_cep VARCHAR2(20);
    BEGIN
    
        v_cep := REGEXP_REPLACE(p_cep, '[^0-9]', '');

        RETURN SUBSTR(v_cep, 1, 8);
    END FN_NORMALIZAR_CEP;


PROCEDURE PRC_DELETAR_CLIENTE(P_ID NUMBER)IS 

    BEGIN

      DELETE TB_CLIENTE WHERE ID_CLIENTE = P_ID;
   
    END;


PROCEDURE PRC_LISTAR_CLIENTES ( p_nome   IN  VARCHAR2,p_email  IN  VARCHAR2,p_rc     OUT SYS_REFCURSOR ) 

AS
    BEGIN
	
        OPEN p_rc FOR
            SELECT ID_CLIENTE
                  ,NOME
                  ,EMAIL
                  ,CEP
                  ,LOGRADOURO
                  ,BAIRRO
                  ,CIDADE
                  ,UF
				  ,ATIVO 
                  ,DT_CRIACAO
                  ,DT_ATUALIZACAO
              FROM TB_CLIENTE
             WHERE (nome  LIKE '%' || UPPER(p_nome)  || '%')
               AND (p_email IS NULL OR UPPER(email) LIKE '%' || UPPER(p_email) || '%')
             ORDER BY NOME;
    END PRC_LISTAR_CLIENTES;


PROCEDURE PRC_INSERIR_CLIENTE (p_id_cliente out number ) as

    BEGIN

      select  SEQ_CLIENTE.NEXTVAL 
	  into p_id_cliente from dual;

 EXCEPTION
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20001, 'Falha ao obter próximo valor da sequence "SEQ_CLIENTE". '||SQLERRM);   
 END;
	
	
PROCEDURE  PRC_ATUALIZAR_CLIENTE AS

 BEGIN
   commit;
 END;
	
	
END PKG_CLIENTE;
/
