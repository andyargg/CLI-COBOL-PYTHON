IDENTIFICATION DIVISION.
       PROGRAM-ID. BORRAR-PROD.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       DATA DIVISION.

       WORKING-STORAGE SECTION.

       01 ID-PRODUCTO             PIC X(20).
       01 COMANDO-COMPLETO        PIC X(100).

       PROCEDURE DIVISION.

           DISPLAY "INGRESE EL ID DEL PRODUCTO A BORRAR".
           ACCEPT ID-PRODUCTO.

           STRING
               "/mnt/c/COBOL/TP/mi_entorno/bin/python "   DELIMITED BY SIZE
               "/mnt/c/COBOL/TP/Services/accesoDatos.py borrarUno " DELIMITED BY SIZE
               FUNCTION TRIM(ID-PRODUCTO)                 DELIMITED BY SIZE
               INTO COMANDO-COMPLETO
           END-STRING.
       
           DISPLAY "Ejecutando el comando: " COMANDO-COMPLETO.

           CALL 'SYSTEM' USING COMANDO-COMPLETO.

           GOBACK.