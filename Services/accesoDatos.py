import sys
from conexion import ConexionBD  # Importamos la clase de conexión

def alta(item, stock, precio):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("INSERT INTO MERCANCIA (item, stock, precio) VALUES (%s, %s, %s)", (item, stock, precio))
        conexion.commit()
        cursor.close()
        print(f"item: {item} agregado")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def baja(item):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("DELETE FROM MERCANCIA WHERE item = %s", (item,))
        conexion.commit()
        cursor.close()
        print(f"Item {item} eliminado.")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def modificacion(item, stock, precio):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("UPDATE MERCANCIA SET stock = %s, precio = %s WHERE item = %s", (stock, precio, item))
        conexion.commit()
        cursor.close()
        print(f"Item {item} modificado.")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def lectura():
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("SELECT * FROM mercancia")
        resultados = cursor.fetchall()  
        
        if resultados:
            print("\n=== LISTADO DE PRODUCTOS ===")
            for fila in resultados:
                print(f"ID: {fila[0]}")
                print(f"NOMBRE-ITEM: {fila[1]}")
                print(f"STOCK: {fila[2]}")
                print(f"PRECIO: {fila[3]}")
                print("-" * 30)  
        else:
            print("No hay productos en la base de datos.")
            
        cursor.close()
    else:
        print("No se pudo establecer la conexión a la base de datos.")
def obtenerUno(id):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("SELECT * FROM mercancia WHERE id = %s", (id,))
        resultado = cursor.fetchone()

        if resultado:
            print("\n=== LISTADO DE PRODUCTOS ===")
            print(f"ID: {resultado[0]}")           
            print(f"NOMBRE-ITEM: {resultado[1]}")   
            print(f"STOCK: {resultado[2]}")        
            print(f"PRECIO: {resultado[3]}")       
            print("-" * 30)  
        else:
            print("No se encontró el producto con ese ID.")
            
        cursor.close()
    else:
        print("No se pudo establecer la conexión a la base de datos.")


def modificarUno(id, stock, precio):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("UPDATE mercancia SET stock = %s, precio = %s WHERE id = %s", (stock, precio, id))
        conexion.commit()
        cursor.close()
        print(f"Producto con ID {id} modificado.")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def restarStock(id, stock):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("UPDATE mercancia SET stock = stock - %s WHERE id = %s", (stock, id))  
        conexion.commit()
        cursor.close()
        print(f"Stock de producto con ID {id} restado.")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def sumarStock(id, stock):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("UPDATE mercancia SET stock = stock + %s WHERE id = %s", (stock, id))
        conexion.commit()
        cursor.close()
        print(f"Stock de producto con id {id} sumado")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

def sumarProd(nombreItem, stock, precio):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("INSERT INTO mercancia (nombreItem, stock, precio) VALUES (%s, %s, %s)", (nombreItem, stock, precio))

        conexion.commit()
        cursor.close()
        print(f"Producto agregado con exito")
    else:  
        print("No se pudo establecer conexion con la base de datos")

def borrarUno(id):
    conexion = ConexionBD.obtener_conexion()
    if conexion:
        cursor = conexion.cursor()
        cursor.execute("DELETE FROM mercancia WHERE id = %s", (id,))
        conexion.commit()
        cursor.close()
        print(f"Producto de ID {id} borrado")
    else:
        print("No se pudo establecer la conexión a la base de datos.")

if len(sys.argv) > 1:
    accion = sys.argv[1]


    if accion == "lectura":
        lectura()
    elif accion == "modificarUno":
        id_producto = sys.argv[2]
        stock = sys.argv[3]
        precio = sys.argv[4]
        modificarUno(id_producto, stock, precio)
    elif accion == "restarStock":
        id_producto = sys.argv[2]
        stock = sys.argv[3]
        restarStock(id_producto, stock)
    elif accion == "sumarStock":
        id_producto = sys.argv[2]
        stock = sys.argv[3]
        sumarStock(id_producto, stock)
    elif accion == "sumarProd":
        nombreItem = sys.argv[2]
        stock = sys.argv[3]
        precio = sys.argv[4]
        sumarProd(nombreItem, stock, precio)
    elif accion == "borrarUno":
        id = sys.argv[2]
        borrarUno(id)
    elif accion == "obtenerUno":
        id = sys.argv[2]
        obtenerUno(id)
