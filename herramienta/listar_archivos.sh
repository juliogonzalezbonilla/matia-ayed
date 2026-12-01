#!/usr/bin/env bash
# MatIA · Paso 1: inventario de NOMBRES de archivo de un directorio.
#
# Uso:   bash herramienta/listar_archivos.sh DIRECTORIO [SALIDA.csv]
# Ej.:   bash herramienta/listar_archivos.sh dataset_nombres resultados/inventario.csv
#
# Debe escribir un CSV con una fila por archivo:
#   carpeta,subcarpeta,nombre,base,extension
# Ejemplo de fila:
#   train,images,0b18-NB114R_18_JPG.rf.XYZ.JPG,0b18-NB114R_18_JPG.rf.XYZ,JPG

DIRECTORIO="$1"
SALIDA="${2:-resultados/inventario.csv}"      # si no se indica salida, usa esta

# 1. Comprobaciones
if [ -z "$DIRECTORIO" ]; then
    echo "Uso: bash herramienta/listar_archivos.sh DIRECTORIO [SALIDA.csv]"
    exit 1
fi

# TODO 1: si "$DIRECTORIO" no es una carpeta ([ ! -d … ]), avisa y termina con exit 1
if [ ! -d "$DIRECTORIO" ]; then
    echo "Error: $DIRECTORIO no es una carpeta"
    exit 1
fi
mkdir -p "$(dirname "$SALIDA")"

# 2. Cabecera del CSV
echo "carpeta,subcarpeta,nombre,base,extension" > "$SALIDA"

# 3. Una fila por archivo. Recortes de texto de Bash (no lanzan programas, son rápidos):
#    ${var##*/}  lo que va después de la última /      ${var%/*}  lo que va antes de la última /
#    ${var##*.}  lo que va después del último punto    ${var%.*}  lo que va antes del último punto
#    ${var#"$DIRECTORIO"/}  quita el directorio del principio   ${var%%/*}  lo que va antes de la primera /
find "$DIRECTORIO" -type f | sort | while read -r ruta; do
    nombre=${ruta##*/}
    carpeta_archivo=${ruta%/*}
    subcarpeta=${carpeta_archivo##*/}
    relativa=${ruta#"$DIRECTORIO"/}
    carpeta=${relativa%%/*}
    if [[ "$nombre" == *.* ]]; then
        extension=${nombre##*.}
        base=${nombre%.*}
    else
        extension=""
        base="$nombre"
    fi
    echo "$carpeta,$subcarpeta,$nombre,$base,$extension" >> "$SALIDA"
done

# 4. Resumen en la terminal
total=$(($(wc -l < "$SALIDA") - 1))
echo "Inventario guardado en $SALIDA ($total archivos)"
echo
echo "Archivos por extensión:"
tail -n +2 "$SALIDA" | cut -d, -f5 | sort | uniq -c | sort -rn
echo
echo "Archivos por carpeta y subcarpeta:"
tail -n +2 "$SALIDA" | cut -d, -f1,2 | sort | uniq -c | sort -rn
