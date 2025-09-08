IDENTIFICATION DIVISION.
       PROGRAM-ID. STOCK-SUMAR.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
       DATA DIVISION.
       FILE SECTION.
       WORKING-STORAGE SECTION.
       01 STOCK-INGRESADO         PIC 9(3).
       01 STOCK-STRING            PIC X(3).
       01 PRODUCTO-BUSCADO        PIC X(20).
       01 COMANDO-COMPLETO        PIC X(100).
       

       PROCEDURE DIVISION.

           DISPLAY "INGRESE EL ID DEL PRODUCTO".
           ACCEPT PRODUCTO-BUSCADO.

           DISPLAY "INGRESE EL STOCK A SUMAR".
           ACCEPT STOCK-INGRESADO.

           MOVE STOCK-INGRESADO TO STOCK-STRING.

           STRING
               "/mnt/c/COBOL/TP/mi_entorno/bin/python "   DELIMITED BY SIZE
               "/mnt/c/COBOL/TP/Services/accesoDatos.py sumarStock " DELIMITED BY SIZE
               FUNCTION TRIM(PRODUCTO-BUSCADO)              DELIMITED BY SIZE
               " "                                         DELIMITED BY SIZE
               FUNCTION TRIM(STOCK-STRING)                 DELIMITED BY SIZE
               INTO COMANDO-COMPLETO
           END-STRING.

           DISPLAY "Ejecutando el comando: " COMANDO-COMPLETO.

           CALL 'SYSTEM' USING COMANDO-COMPLETO.

           GOBACK.