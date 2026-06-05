# Conversión de binario a hexadecimal con validación

def binario_a_hexadecimal(bin_str):
    """
    Convierte una cadena binaria a hexadecimal.
    bin_str: cadena que contiene solo '0' y '1'
    Retorna: cadena hexadecimal en mayúsculas
    """
    try:
        # Convertir de binario (base 2) a entero
        decimal_value = int(bin_str, 2)
        # Convertir de entero a hexadecimal (base 16)
        return format(decimal_value, 'X')  # 'X' para mayúsculas
    except ValueError:
        return None


if __name__ == "__main__":
    binario = input("Ingrese un número binario: ").strip()

    # Validar que solo contenga 0 y 1
    if not binario or any(c not in '01' for c in binario):
        print("Error: Ingrese solo dígitos binarios (0 o 1).")
    else:
        hexadecimal = binario_a_hexadecimal(binario)
        if hexadecimal is not None:
            print(f"El número binario {binario} en hexadecimal es: {hexadecimal}")
        else:
            print("Error en la conversión.")
