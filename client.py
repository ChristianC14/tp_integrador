import socket

HOST = "127.0.0.1"   # IP del servidor
PORT = 5000

def main():
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.connect((HOST, PORT))

    try:
        # Recibo mensaje inicial del servidor (pedido de username)
        data = s.recv(1024)
        print(data.decode("utf-8"), end="")

        username = input().strip()
        s.sendall((username + "\n").encode("utf-8"))

        # Recibo respuesta de carga de datos / mensajes iniciales
        while True:
            data = s.recv(4096)
            if not data:
                break
            texto = data.decode("utf-8")
            print(texto, end="")

            # Si el servidor me muestra el prompt ">" espero comando
            if ">" in texto:
                cmd = input().strip()
                s.sendall((cmd + "\n").encode("utf-8"))
                if cmd == "/adios":
                    # Espero el "adios" y luego corto
                    resp = s.recv(1024)
                    print(resp.decode("utf-8"), end="")
                    break

    finally:
        s.close()

if __name__ == "__main__":
    main()
