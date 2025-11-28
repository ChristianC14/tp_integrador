import socket
import threading
import requests
import mysql.connector

# ================== CONFIGURACIÓN ==================

HOST = "0.0.0.0"
PORT = 5000

DB_CONFIG = {
    "host": "127.0.0.1",   # 'localhost' 
    "port": 3307,          # Puerto XAMPP
    "user": "root",        # usuario XAMPP
    "password": "",        
    "database": "bdd_redes_ifts"
}
# ================== FUNCIONES  ==================

def obtener_repositorios(username):
    url = f"https://api.github.com/users/{username}/repos"
    r = requests.get(url)
    if r.status_code == 200:
        return r.json()
    return []

def obtener_followers(username):
    url = f"https://api.github.com/users/{username}/followers"
    r = requests.get(url)
    if r.status_code == 200:
        return r.json()
    return []

def guardar_en_mysql(username, repos, followers):
    conn = mysql.connector.connect(**DB_CONFIG)
    cur = conn.cursor()

    # Borrar datos previos de ese usuario para no duplicar
    cur.execute("DELETE FROM repositorios WHERE username = %s", (username,))
    cur.execute("DELETE FROM followers WHERE username = %s", (username,))

    # Insertar repos
    for repo in repos:
        nombre = repo.get("name", "")
        url = repo.get("html_url", "")
        cur.execute(
            "INSERT INTO repositorios (username, repo_name, repo_url) VALUES (%s, %s, %s)",
            (username, nombre, url)
        )

    # Insertar followers
    for f in followers:
        login = f.get("login", "")
        url = f.get("html_url", "")
        cur.execute(
            "INSERT INTO followers (username, follower_login, follower_url) VALUES (%s, %s, %s)",
            (username, login, url)
        )

    conn.commit()
    cur.close()
    conn.close()

def obtener_repos_desde_db(username):
    conn = mysql.connector.connect(**DB_CONFIG)
    cur = conn.cursor()
    cur.execute(
        "SELECT repo_name FROM repositorios WHERE username = %s ORDER BY repo_name",
        (username,)
    )
    filas = cur.fetchall()
    cur.close()
    conn.close()
    return [f[0] for f in filas]

# ================== ATENCIÓN A CADA CLIENTE ==================

def manejar_cliente(conn, addr):
    print(f"[+] Nueva conexión desde {addr}")

    try:
        conn.sendall(b"Ingrese su nombre de usuario de GitHub:\n")
        data = conn.recv(1024)
        if not data:
            conn.close()
            return

        username = data.decode("utf-8").strip()
        print(f"[{addr}] Usuario GitHub: {username}")

        conn.sendall(b"Obteniendo datos de GitHub, espere...\n")

        repos = obtener_repositorios(username)
        followers = obtener_followers(username)

        if not repos and not followers:
            conn.sendall(b"No se pudieron obtener datos de GitHub. Revise el usuario.\n")
        else:
            guardar_en_mysql(username, repos, followers)
            conn.sendall(b"Datos de repositorios y followers guardados en la base de datos.\n")
            conn.sendall(b"Comandos disponibles: /repos, /adios\n")

        while True:
            conn.sendall(b"> ")
            cmd = conn.recv(1024)
            if not cmd:
                break

            cmd = cmd.decode("utf-8").strip()

            if cmd == "/repos":
                lista = obtener_repos_desde_db(username)
                if not lista:
                    conn.sendall(b"No hay repositorios cargados para este usuario.\n")
                else:
                    respuesta = "Repositorios:\n" + "\n".join(f"- {r}" for r in lista) + "\n"
                    conn.sendall(respuesta.encode("utf-8"))

            elif cmd == "/adios":
                conn.sendall(b"adios\n")
                break

            else:
                conn.sendall(b"Comando no reconocido. Use /repos o /adios\n")

    except Exception as e:
        print(f"[!] Error con {addr}: {e}")
    finally:
        print(f"[-] Cerrando conexión con {addr}")
        conn.close()

# ================== SERVIDOR PRINCIPAL ==================

def main():
    # Conexión de prueba a la BD al inicio
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        conn.close()
    except Exception as e:
        print(f"[FATAL] No se pudo conectar a MySQL: {e}")
        return

    server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    server.bind((HOST, PORT))
    server.listen(5)
    print(f"[SERVIDOR] Escuchando en {HOST}:{PORT}")

    try:
        while True:
            conn, addr = server.accept()
            hilo = threading.Thread(target=manejar_cliente, args=(conn, addr), daemon=True)
            hilo.start()
    except KeyboardInterrupt:
        print("\n[SERVIDOR] Apagando servidor...")
    finally:
        server.close()

if __name__ == "__main__":
    main()
