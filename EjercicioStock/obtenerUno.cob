IDENTIFICATION DIVISION.
       PROGRAM-ID. OBTENER-UNO.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
      

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 COMANDO-COMPLETO     PIC X(100).
       01 ID-PRODUCTO          PIC 9(3).


       PROCEDURE DIVISION.

       
       DISPLAY "INGRESE EL ID DEL PRODUCTO A LEER".
       ACCEPT ID-PRODUCTO.
       
       STRING
               "/mnt/c/COBOL/TP/mi_entorno/bin/python "    DELIMITED BY SIZE
               "/mnt/c/COBOL/TP/Services/accesoDatos.py obtenerUno " DELIMITED BY SIZE
               FUNCTION TRIM(ID-PRODUCTO)                  DELIMITED BY SIZE
               " "                                         DELIMITED BY SIZE
               INTO COMANDO-COMPLETO
       END-STRING.

       CALL 'SYSTEM' USING COMANDO-COMPLETO.

       
       
       
       GOBACK.