#!/usr/bin/env bash
set -euo pipefail

# 1. Validar argumento
if [ "$#" -ne 1 ]; then
  echo "Uso: $0 <nombre_proyecto>" >&2
  exit 1
fi

nombre_proyecto="$1"

# 2. Comprobar si ya existe
if [ -e "$nombre_proyecto" ]; then
  echo "Error: ya existe un archivo o directorio llamado '$nombre_proyecto'." >&2
  exit 1
fi

# 3. Crear estructura
mkdir -p "$nombre_proyecto/src/js"
mkdir -p "$nombre_proyecto/src/css"

# 4. Poblar archivos
cat > "$nombre_proyecto/src/js/main.js" <<'JS'
console.log('main.js cargado');
JS

cat > "$nombre_proyecto/src/css/style.css" <<'CSS'
body {
  font-family: Arial, sans-serif;
}
CSS

cat > "$nombre_proyecto/src/index.html" <<HTML
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <title>$nombre_proyecto</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <h1>Hola, $nombre_proyecto</h1>
  <script src="js/main.js"></script>
</body>
</html>
HTML

cat > "$nombre_proyecto/README.md" <<MD
# $nombre_proyecto

Proyecto creado automáticamente con crear_proyecto.sh
MD

# 5. Mensaje final
echo "¡Proyecto '$nombre_proyecto' creado con éxito!"
