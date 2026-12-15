# Informe de fallos y propuestas de mejora · Grupo 5

## 1. Qué hemos analizado

-   **Carpeta de imágenes:** `dataset/dataset_clean` (según la
    configuración mostrada en `config_local.py`).
-   **Excel (versión del campus virtual):** `matIA-Data Set.xlsx` (ruta
    mostrada en la configuración).
-   **Inventario de archivos:** 745 archivos contabilizados en la
    carpeta analizada.
-   **Fecha y comandos ejecutados:** 15/12/2026. Se muestran estos comandos:
    -   `py -3 retos/reto0_comprobar.py`
    -   `py -3 retos/reto1_contar.py`
    -   `py -3 retos/reto2_depur.py`
    -   `py -3 retos/reto3_cajas.py`
    -   `matia-ayed/herramienta/listar_archivos.sh Downloads/matia_yolo_fase1/dataset/dataset_clean matia-ayed/resultados/inventario.csv`
    -   `py -3 retos/reto4_imagenes.py`
    -   `py -3 retos/reto5_cruzar.py`

## 2. Resultados principales

### Inventario y comprobación inicial (Reto 0)

| Indicador | Resultado |
| --- | ---: |
| Archivos totales | 745 |
| Imágenes JPG | 375 |
| Archivos TXT | 367 |
| Archivos YAML | 1 |
| Archivos cache | 2 |
| Imágenes en `train` | 262 |
| Etiquetas en `train` | 254 |
| Imágenes en `valid` | 75 |
| Etiquetas en `valid` | 74 |
| Imágenes en `test` | 38 |
| Etiquetas en `test` | 38 |

### Recuento de materiales (Reto 1)

| Columna | Registros | Valores distintos | Vacíos | Repetidos |
| --- | ---: | ---: | ---: | ---: |
| `id_material` | 208 | 208 | 0 | 0 |
| `codigo_material` | 208 | 206 | 2 | 0 |
| `Descripcion_material_hqsmlg` | 208 | 79 | 26 | 29 |

-   Comparación de métodos para 10.400 valores: método ingenuo **0,0969
    s**; diccionario **0,0006 s**.
-   Las categorías más frecuentes tal como aparecen escritas son:
    categoría vacía (26), `PORTA` (13), `CLAN VASCULAR` (10), `PINZA`
    (8), `KOCHER CURVO S/D` (8), `DISECTOR` (7), `CLAN INTESTINAL` (7),
    `SONDA ACANALADA` (6), `TIJERAS MEC` (5) y `KOCHER RECTO C/D` (5).

### Depuración y normalización (Reto 2)

| Indicador | Antes | Después de normalizar |
| --- | ---: | ---: |
| Códigos distintos (sin vacíos) | 206 | 206 |
| Códigos vacíos | 2 | 2 |
| Códigos repetidos | 0 | 0 |
| Categorías distintas | 79 | 79 |
| Materiales sin categoría | 26 | 26 |

-   Se muestran 15 códigos con formato distinto del habitual.
-   Se detectan posibles categorías parecidas por erratas o diferencias
    de escritura; aparecen **3.081 comparaciones**. La herramienta solo
    propone similitudes: no determina por sí sola que sean el mismo
    instrumento.
-   Se detecta una descripción repetida: `PINZA AGARRE LAPAROSCOPICA`,
    asociada a los identificadores `matcg000010` y `matcg000013`.

### Piezas por caja (Reto 3)

| Indicador | Resultado |
| --- | ---: |
| Piezas calculadas en total | 463 |
| Materiales incluidos en alguna caja | 179 de 208 |
| Materiales sin caja | 29 |
| Cajas con código repetido en la hoja Cajas | 2 |
| Cajas con composición que no están en la hoja Cajas | 1 |

-   Códigos de caja repetidos: `CG-FISTULA` y `CG-LAPAROTOMIA`.
-   Caja con composición que no aparece en la hoja Cajas: `CG-APENDICE`.
-   Incidencias detectadas: 9 filas de total mezcladas con los datos, 4
    códigos de caja inexistentes y 1 código con espacios o minúsculas.
-   En `CG-LPS_OBESIDAD` se calculan 40 piezas, pero aparecen 43
    escritas en la hoja.
-   Entre los materiales con más unidades aparecen `matcg000052` (33),
    `matcg000051` (14), `matcg000119` (14), `matcg000036` (11),
    `matcg000035` (11), `matcg000031` (10), `matcg000071` (10) y
    `matcg000120` (10).

### Imágenes por código (Reto 4)

| Código | Imágenes | Etiquetas |
| --- | ---: | ---: |
| NB114R | 219 | 210 |
| BN022R | 69 | 69 |
| IMG | 56 | 56 |
| BN090R | 19 | 19 |
| BN204R | 12 | 12 |
| **Total** | **375** | **366** |

-   Imágenes por partición: `train` 262, `valid` 75 y `test` 38.
-   Se detectan **9 imágenes sin etiqueta `.txt`**.

### Cruce entre tabla e imágenes (Reto 5)

| Indicador | Resultado |
| --- | ---: |
| Códigos distintos en la tabla | 206 |
| Códigos distintos en nombres de archivo | 5 |
| Códigos presentes en ambos | 3 (1,5 % de los códigos de la tabla) |
| Códigos de la tabla sin ninguna imagen | 203 (98,5 %) |
| Códigos de nombres de archivo que no están en la tabla | 2 |
| Imágenes totales | 375 |
| Imágenes cuyo código está en la tabla | 100 (26,7 %) |

-   Códigos presentes en ambos: `BN022R`, `BN090R` y `BN204R`.
-   Códigos de nombres de archivo que no aparecen en la tabla: `IMG` y
    `NB114R`.

## 3. Fallos encontrados

| N.º | Fallo | Evidencia (archivo, código o cifra concreta) | Elementos afectados | Gravedad |
| ---: | --- | --- | --- | --- |
| 1 | Hay materiales sin código | Reto 1 y reto 2: 2 valores vacíos en `codigo_material`. | 2 registros de materiales. | Alta |
| 2 | Hay materiales sin categoría o descripción | Reto 1 y reto 2: 26 valores vacíos en `Descripcion_material_hqsmlg`. | 26 materiales. | Media |
| 3 | Existen categorías con posibles diferencias de escritura o erratas | Reto 2: 79 categorías distintas y 3.081 comparaciones de similitud; ejemplos como `ADSON C/D` / `ADSON S/D` y `TIJERA MAC` / `TIJERAS MAR`. | Nombres de categorías. | Media |
| 4 | Hay descripciones repetidas | Reto 2: `PINZA AGARRE LAPAROSCOPICA` aparece en `matcg000010` y `matcg000013`. | 2 identificadores de material. | Media |
| 5 | Hay materiales que no están asignados a ninguna caja | Reto 3: 29 de 208 materiales sin caja. | 29 materiales. | Alta |
| 6 | Hay códigos de caja repetidos | Reto 3: `CG-FISTULA` y `CG-LAPAROTOMIA` aparecen repetidos en la hoja Cajas. | Registros de cajas. | Media |
| 7 | Hay una composición de caja que no figura en la hoja de cajas | Reto 3: `CG-APENDICE`. | Caja `CG-APENDICE`. | Alta |
| 8 | Hay filas de totales mezcladas con los datos | Reto 3: 9 filas identificadas como "fila de total mezclada con los datos". | Hoja de composición de cajas. | Media |
| 9 | Hay códigos de caja inexistentes o no reconocidos | Reto 3: 4 filas con motivo "no existe". | 4 filas de códigos de caja. | Alta |
| 10 | Hay códigos de caja con espacios o minúsculas | Reto 3: 1 fila con formato irregular. | 1 código de caja. | Media |
| 11 | El total escrito no coincide con el cálculo | Reto 3: `CG-LPS_OBESIDAD`, 40 piezas calculadas frente a 43 escritas. | Caja `CG-LPS_OBESIDAD`. | Alta |
| 12 | Faltan archivos de etiqueta para algunas imágenes | Reto 4: 9 imágenes sin etiqueta `.txt`; 375 imágenes frente a 366 etiquetas. | 9 imágenes del conjunto de datos. | Alta |
| 13 | Hay códigos de imágenes que no coinciden con los códigos de la tabla | Reto 5: solo 3 códigos coinciden; `IMG` y `NB114R` no aparecen en la tabla. | Nombres de archivo e inventario Excel. | Alta |
| 14 | La mayoría de códigos de la tabla no tienen imágenes asociadas | Reto 5: 203 de 206 códigos de la tabla sin ninguna imagen (98,5 %). | 203 códigos de materiales. | Alta |
| 15 | Hay discrepancias entre imágenes y etiquetas para un código | Reto 4: `NB114R` tiene 219 imágenes y 210 etiquetas (diferencia de 9). | Archivos de `NB114R`. | Alta |

## 4. Propuestas de mejora

| N.º de fallo | Propuesta | Quién la haría (hospital, etiquetado, equipo técnico) | Cómo comprobaríamos que funciona |
| ---: | --- | --- | --- |
| 1 | Completar los códigos vacíos contrastándolos con el inventario oficial del hospital. | Hospital | Volver a ejecutar el reto 1 y comprobar que `codigo_material` no tiene vacíos. |
| 2 | Completar las categorías o descripciones que faltan usando la denominación validada del material. | Hospital | Ejecutar de nuevo el reto 1 y comprobar que disminuyen o desaparecen los 26 vacíos. |
| 3 | Revisar manualmente las categorías similares y establecer una denominación normalizada, sin fusionar instrumentos distintos solo por parecido textual. | Hospital y equipo técnico | Ejecutar el reto 2 y revisar la tabla de similitudes; confirmar cada equivalencia con personal responsable. |
| 4 | Revisar si las dos filas con la misma descripción corresponden al mismo material o a materiales distintos. | Hospital | Contrastar identificadores y referencias; volver a ejecutar el reto 2 para comprobar las descripciones repetidas. |
| 5 | Asignar cada material a su caja correspondiente o documentar por qué debe quedar fuera de una caja. | Hospital | Repetir el reto 3 y comprobar que los 29 materiales quedan justificados o asignados. |
| 6 | Corregir los códigos repetidos en la hoja Cajas y dejar una única entrada válida por caja. | Hospital | Repetir el reto 3 y comprobar que no aparecen códigos de caja repetidos. |
| 7 | Añadir `CG-APENDICE` a la hoja Cajas si es una caja válida, o corregir la composición si es un error. | Hospital | Ejecutar el reto 3 y comprobar que no quedan composiciones sin correspondencia en la hoja Cajas. |
| 8 | Separar las filas de totales de las filas de materiales y mantenerlas fuera de las tablas de datos. | Hospital | Repetir el reto 3 y comprobar que no se detectan filas de total mezcladas. |
| 9 | Verificar los cuatro códigos inexistentes contra el listado oficial y corregirlos. | Hospital | Repetir el reto 3 y comprobar que los códigos quedan reconocidos. |
| 10 | Aplicar un formato único a los códigos de caja: espacios eliminados y mayúsculas consistentes. | Hospital y equipo técnico | Ejecutar de nuevo el reto 3 y comprobar que no quedan códigos con espacios o minúsculas. |
| 11 | Revisar la composición de `CG-LPS_OBESIDAD` y corregir el total o las cantidades que lo generan. | Hospital | Volver a calcular las piezas con el reto 3 y comprobar que el total calculado coincide con el escrito. |
| 12 | Crear o recuperar los archivos `.txt` que faltan y verificar que cada imagen tenga su etiqueta correspondiente. | Equipo de etiquetado | Repetir el reto 4 y comprobar que el número de imágenes y etiquetas coincide y que no hay imágenes sin etiqueta. |
| 13 | Revisar la nomenclatura de los archivos y asociar cada imagen al código correcto del inventario. | Equipo de etiquetado y equipo técnico | Repetir el reto 5 y comprobar que los códigos coinciden con la tabla o están documentados como excepciones. |
| 14 | Completar el conjunto de imágenes para los códigos sin fotografías, priorizando los materiales que deban formar parte del sistema. | Hospital y equipo de etiquetado | Repetir el reto 5 y comprobar que aumenta el número de códigos de la tabla con imágenes asociadas. |
| 15 | Revisar las nueve imágenes de diferencia de `NB114R` y generar o corregir las etiquetas correspondientes. | Equipo de etiquetado | Repetir el reto 4 y comprobar que imágenes y etiquetas quedan emparejadas para `NB114R`. |

## 5. Cómo lo hemos comprobado

-   **Comprobaciones automatizadas:** se ejecutaron los retos 0 a 5
    mediante los comandos indicados en el apartado 1.
-   **Cifras contrastadas entre retos:**
    -   Reto 0: 745 archivos inventariados.
    -   Reto 4: 375 imágenes y 366 etiquetas; la diferencia es de 9,
        igual que las 9 imágenes sin etiqueta detectadas por el propio
        reto.
    -   Reto 3: 463 piezas calculadas; 179 materiales incluidos en
        alguna caja y 29 sin caja.
    -   Reto 5: 100 imágenes con código presente en la tabla,
        equivalentes al 26,7 % de las 375 imágenes.
-   **Revisión manual:** se han contrastado las cifras y los códigos
    visibles en las salidas de los retos.
-   **Comando para repetir la comprobación:** `py -3 retos/retoN_*.py`,
    sustituyendo `N` por el número del reto y usando el nombre concreto
    del script mostrado en el apartado 1.

## 6. Límites de la herramienta

Analizando solo los nombres de archivo y las etiquetas, la herramienta
no puede:

-   Confirmar que el instrumento fotografiado sea realmente el que
    indica el código o el nombre del archivo.
-   Determinar si dos instrumentos visualmente parecidos son el mismo
    modelo o cumplen la misma función.
-   Detectar con seguridad errores en el contenido visual de una imagen,
    como fotografías borrosas, cortes, mala iluminación o un instrumento
    parcialmente oculto.
-   Saber si una imagen está etiquetada correctamente en cuanto a la
    posición o los límites del instrumento sin analizar y validar su
    contenido visual.
-   Decidir automáticamente si dos categorías parecidas son
    equivalentes: las similitudes de texto son propuestas que debe
    validar una persona.
-   Determinar si un material sin caja está realmente mal asignado o si
    debe quedar fuera por decisión del hospital.
-   Confirmar que las cantidades y composiciones de las cajas son
    correctas en la práctica; solo puede señalar diferencias entre los
    datos registrados.

Por tanto, los resultados sirven para localizar incoherencias y
priorizar revisiones, pero las decisiones sobre identidad, clasificación
y composición deben validarse con el inventario y el personal
responsable.

## 7. Uso de IA

Se ha utilizado ChatGPT para organizar los resultados de los scripts,
resumir las cifras y redactar los fallos y las propuestas de mejora en
el formato solicitado.

La IA no ha ejecutado los scripts ni ha accedido al Excel o a la carpeta
original. La comprobación de los resultados corresponde a los scripts de 
los retos y a la revisión humana.
