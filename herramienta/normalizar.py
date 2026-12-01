"""MatIA · Funciones para depurar texto y códigos. Retos 2 y 4."""

TILDES = {"Á": "A", "É": "E", "Í": "I", "Ó": "O", "Ú": "U", "Ü": "U"}


def normalizar_codigo(texto):
    """' bn022r ' -> 'BN022R' ; '8393184.0' -> '8393184' ; '' -> ''."""
    codigo = str(texto).strip().upper()
    if codigo.endswith(".0") and codigo[:-2].isdigit():
        codigo = codigo[:-2]
    return codigo


def normalizar_texto(texto):
    """' Mosquito  curvo ' -> 'MOSQUITO CURVO': mayúsculas, sin tildes, sin espacios sobrantes."""
    normalizado = "".join(TILDES.get(letra, letra) for letra in str(texto).strip().upper())
    while "  " in normalizado:
        normalizado = normalizado.replace("  ", " ")
    return normalizado


def es_codigo_fabricante(codigo):
    """True si el código (ya normalizado) tiene la forma habitual: 2 letras, 3 cifras, 1 letra y
    quizá 1 cifra al final. 'BN022R' -> True ; '8393184' -> False ; 'CONMED' -> False."""
    if len(codigo) not in (6, 7):
        return False
    return (
        codigo[0:2].isalpha()
        and codigo[2:5].isdigit()
        and codigo[5:6].isalpha()
        and (len(codigo) == 6 or codigo[6:7].isdigit())
    )


def codigo_de_nombre(nombre):
    """'0b181205-NB114R_18_JPG.rf.XYZ' -> 'NB114R'. Formato: hash-CODIGO_indice_...  ('' si no encaja)."""
    if "-" not in nombre:
        return ""
    resto = nombre.split("-", 1)[1]
    if "_" not in resto:
        return ""
    return normalizar_codigo(resto.split("_", 1)[0])


def pruebas_reto2():
    assert normalizar_codigo(" bn022r ") == "BN022R"
    assert normalizar_codigo("8393184.0") == "8393184"
    assert normalizar_codigo("") == ""
    assert normalizar_texto(" Mosquito  curvo ") == "MOSQUITO CURVO"
    assert normalizar_texto("Disección") == "DISECCION"
    assert normalizar_texto("") == ""
    assert es_codigo_fabricante("BN022R") and es_codigo_fabricante("EA831R5")
    assert not es_codigo_fabricante("8393184") and not es_codigo_fabricante("CONMED") and not es_codigo_fabricante("")


def pruebas_reto4():
    assert codigo_de_nombre("0b181205-NB114R_18_JPG.rf.XYZ") == "NB114R"
    assert codigo_de_nombre("CAJA_cirugiaGeneralA_s3_01") == ""
    assert codigo_de_nombre("abc-SINGUIONBAJO") == ""
