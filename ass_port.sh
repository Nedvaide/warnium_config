PORT_FILE="./ports.txt"

assigner_port() {
  for port in {1..1000}; do
    if ! grep -q "^$port$" "$PORT_FILE"; then
      echo "$port" >> "$PORT_FILE"
      creer_serveur "$port"
      return
    fi
  done
}

creer_serveur() {
  docker run -d -p "$1:30120/udp" -p "$1:30120/tcp" --name fivem_server_"$1" altshiftzero/fivem:latest
}

assigner_port
