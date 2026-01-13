CREATE TABLE TB_CLIENTE (ID_CLIENTE NUMBER NOT NULL
                        ,NOME VARCHAR2(100) NOT NULL
                        ,EMAIL VARCHAR2(100)
                        ,CEP   VARCHAR2(9)
                        ,LOGRADOURO VARCHAR2(200)
                        ,BAIRRO VARCHAR2(100)
                        ,CIDADE VARCHAR2(100)
                        ,UF     VARCHAR2(2)
                        ,ATIVO          NUMBER DEFAULT(1)
                        ,DT_CRIACAO DATE DEFAULT SYSTIMESTAMP
                        ,DT_ATUALIZACAO DATE );
                        
  ALTER TABLE TB_CLIENTE ADD CONSTRAINT TB_CLIENTE_PK PRIMARY KEY  (ID_CLIENTE);                 
  
  ALTER TABLE TB_CLIENTE ADD CONSTRAINT TB_CLIENTE_EMAIL_UK UNIQUE (EMAIL ) ;
  
  CREATE SEQUENCE SEQ_CLIENTE NOCACHE NOORDER;

ALTER TABLE TB_CLIENTE ADD 
  CONSTRAINT TB_CLIENTE_UF_CK  CHECK (UF IN ('AC' ,'AL' ,'AP' ,'AM' ,'BA' ,'CE' ,'DF' ,'ES' ,'GO' ,'MA' ,'MT' 
                                             ,'MS' ,'MG' ,'PA' ,'PB' ,'PR' ,'PE' ,'PI' ,'RJ' ,'RN' ,'RS' ,'RO' ,'RR' ,'SC' ,'SP' ,'SE' ,'TO')
  );
  
  
CREATE TABLE TB_UF (UF VARCHAR(2) )

ALTER TABLE TB_UF ADD CONSTRAINT TB_UF_UK UNIQUE (UF ) ;
  
  
  CREATE TABLE TB_LOG (ID_LOG NUMBER NOT NULL
                        ,ACAO_EXECUTADA VARCHAR2(100) NOT NULL
                        ,EMAIL VARCHAR2(100)
                        ,MENSAGEN  VARCHAR2(100)
                        ,ERRO VARCHAR2(4000)
                        ,DT_CRIACAO DATE DEFAULT SYSTIMESTAMP
                        );
                        
  ALTER TABLE TB_LOG ADD CONSTRAINT TB_LOG_PK PRIMARY KEY  (ID_LOG); 
  
  
    CREATE SEQUENCE SEQ_LOG NOCACHE NOORDER;
  
CREATE OR REPLACE TRIGGER TRG_LOG_BI
 BEFORE INSERT  ON TB_LOG
 FOR EACH ROW
 
 declare 
 v_id number;
 
BEGIN

    select SEQ_LOG.NEXTVAL     
     into  v_id
     from dual;
 
:NEW.ID_LOG :=  v_id;

EXCEPTION
  WHEN OTHERS THEN
    RAISE_APPLICATION_ERROR(-20001, 'Falha ao obter próximo valor da sequence "SEQ_LOG". '||SQLERRM);   
END;
/