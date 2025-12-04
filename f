print("=== Picas y Fijas (2 jugadores) ===")
print("Los números deben ser del 1 al 9, sin repetir.\n")

while True:
    num1 = input("Jugador 1, escribe tu número secreto de 3 cifras: ")
    if len(num1) == 3 and num1.isdigit() and "0" not in num1 and len(set(num1)) == 3:
        break
    print("Número inválido. Intenta de nuevo.")

while True:
    num2 = input("Jugador 2, escribe tu número secreto de 3 cifras: ")
    if len(num2) == 3 and num2.isdigit() and "0" not in num2 and len(set(num2)) == 3:
        break
    print("Número inválido. Intenta de nuevo.")

print("\n--- ¡Empieza el juego! ---\n")

turno = 1

while True:
    if turno == 1:
        intento = input("Jugador 1, intenta adivinar el número del Jugador 2: ")
        secreto = num2
    else:
        intento = input("Jugador 2, intenta adivinar el número del Jugador 1: ")
        secreto = num1

    if not (len(intento) == 3 and intento.isdigit() and "0" not in intento and len(set(intento)) == 3):
        print("Intento inválido. Debe ser de 3 cifras, sin 0 y sin repetir.")
        continue

    picas = 0
    fijas = 0
    for i in range(3):
        if intento[i] == secreto[i]:
            fijas += 1
        elif intento[i] in secreto:
            picas += 1

    print(f"Picas: {picas}, Fijas: {fijas}\n")

    if fijas == 3:
        if turno == 1:
            print("¡¡Jugador 1 gana!!")
        else:
            print("¡¡Jugador 2 gana!!")
        break

    turno = 2 if turno == 1 else 1
