def held_karp(dist):

    n = len(dist)
    total = 1 << n

    dp = [[float('inf')] * n for _ in range(total)]
    padre = [[-1] * n for _ in range(total)]

    dp[1][0] = 0

    for mascara in range(total):
        if not (mascara & 1):
            continue
        for j in range(n):
            if mascara & (1 << j):
                if dp[mascara][j] == float('inf'):
                    continue
                for k in range(n):
                    if not (mascara & (1 << k)):

                        nueva = mascara | (1 << k)

                        costo = dp[mascara][j] + dist[j][k]
                        if costo < dp[nueva][k]:
                            dp[nueva][k] = costo
                            padre[nueva][k] = j

    completa = total - 1

    mejor_costo = float('inf')
    ultima = -1

    for j in range(1, n):

        costo = dp[completa][j] + dist[j][0]

        if costo < mejor_costo:

            mejor_costo = costo
            ultima = j

    ruta = []
    mascara = completa
    actual = ultima

    while actual != 0:

        ruta.append(actual)

        anterior = padre[mascara][actual]

        mascara ^= (1 << actual)

        actual = anterior

    ruta.reverse()

    ruta = [0] + ruta + [0]

    return ruta, mejor_costo


print("TSP - PROGRAMACION DINAMICA HELD-KARP")
n = int(input("Ingrese numero de ciudades: "))

if n < 2:
    print("Cantidad de ciudades no valida")

else:

    dist = []
    print("Ingrese la matriz de distancias:")

    for i in range(n):

        fila = list(map(int, input().split()))
        while len(fila) != n or any(x < 0 for x in fila):
            print("Fila incorrecta. Ingrese nuevamente:")
            fila = list(map(int, input().split()))

        dist.append(fila)

    ruta, costo = held_karp(dist)

    print("\nRUTA OPTIMA:")
    print(" -> ".join(map(str, ruta)))
    print("COSTO MINIMO:", costo)
