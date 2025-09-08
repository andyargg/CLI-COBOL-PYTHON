IDENTIFICATION DIVISION.
       PROGRAM-ID. STOCK-LECTURA.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
      

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 COMANDO-COMPLETO     PIC X(100).
       01 STOCK-DISPLAY        PIC Z(4)9.
       01 CONTADOR-PRODUCTOS   PIC 9(3) VALUE 0.

       PROCEDURE DIVISION.

       
       DISPLAY " ".
       
      
       MOVE "/mnt/c/COBOL/TP/mi_entorno/bin/python /mnt/c/COBOL/TP/Services/accesoDatos.py lectura" TO COMANDO-COMPLETO.

       CALL 'SYSTEM' USING COMANDO-COMPLETO.

       
       
       
       GOBACK.