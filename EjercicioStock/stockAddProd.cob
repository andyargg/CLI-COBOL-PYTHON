IDENTIFICATION DIVISION.
       PROGRAM-ID. STOCK-ADD-PROD.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
       DATA DIVISION.

       WORKING-STORAGE SECTION.
       01 STOCK-INGRESADO         PIC 9(3).
       01 PRECIO                  PIC 9(3).
       01 STOCK-STRING            PIC X(3).
       01 PRECIO-STRING           PIC X(3).
       01 NOMBRE-PRODUCTO         PIC X(20).
       01 COMANDO-COMPLETO        PIC X(150).
       

       PROCEDURE DIVISION.

           DISPLAY "INGRESE EL NOMBRE DEL NUEVO PRODUCTO".
           ACCEPT NOMBRE-PRODUCTO.

           DISPLAY "INGRESE EL STOCK INICIAL".
           ACCEPT STOCK-INGRESADO.
           
           DISPLAY "INGRESE EL PRECIO".
           ACCEPT PRECIO.

           MOVE STOCK-INGRESADO TO STOCK-STRING.
           MOVE PRECIO TO PRECIO-STRING.

           STRING
               "/mnt/c/COBOL/TP/mi_entorno/bin/python "   DELIMITED BY SIZE
               "/mnt/c/COBOL/TP/Services/accesoDatos.py sumarProd " DELIMITED BY SIZE
               FUNCTION TRIM(NOMBRE-PRODUCTO)              DELIMITED BY SIZE
               " "                                         DELIMITED BY SIZE
               FUNCTION TRIM(STOCK-STRING)                 DELIMITED BY SIZE
               " "                                         DELIMITED BY SIZE
               FUNCTION TRIM(PRECIO-STRING)                DELIMITED BY SIZE
               INTO COMANDO-COMPLETO
           END-STRING.
           
           DISPLAY "Ejecutando el comando: " COMANDO-COMPLETO.
           CALL 'SYSTEM' USING COMANDO-COMPLETO.
         
           GOBACK.