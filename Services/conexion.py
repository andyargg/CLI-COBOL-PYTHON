# conexion.py
import mysql.connector
from mysql.connector import Error

class ConexionBD:
    _conexion = None

    @staticmethod
    def obtener_conexion():
        # """retorna una instancia unica de conexión a la base de datos."""
        if ConexionBD._conexion is None:
            try:
                ConexionBD._conexion = mysql.connector.connect(
                    host="172.23.15.174",  
                    user="root",
                    password="",
                    database="bd",
                    port=3306
                )
                print("Conexión a la base de datos establecida.")
            except Error as e:
                print(f"Error al conectar con la base de datos: {e}")
                ConexionBD._conexion = None
        return ConexionBD._conexion

    @staticmethod
    def cerrar_conexion():
        # """cierra la conexion si está abierta."""
        if ConexionBD._conexion is not None:
            ConexionBD._conexion.close()
            ConexionBD._conexion = None
            print("Conexión cerrada.")
