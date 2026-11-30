import itertools
import random
import time

def fuerza_bruta(dist):
    n = len(dist)
    ops = 0
    mejor_costo = float('inf')
    for perm in itertools.permutations(range(1, n)):
        ruta = [0] + list(perm) + [0]
        costo = 0
        for i in range(len(ruta) - 1):
            costo += dist[ruta[i]][ruta[i + 1]]
            ops += 1
        if costo < mejor_costo:
            mejor_costo = costo
    return mejor_costo, ops

def held_karp(dist):
    n = len(dist)
    total = 1 << n
    ops = 0 
    dp = [[float('inf')] * n for _ in range(total)]
    dp[1][0] = 0
    for mascara in range(total):
        if not (mascara & 1):
            continue
        for j in range(n):
            if mascara & (1 << j) and dp[mascara][j] != float('inf'):
                for k in range(n):
                    if not (mascara & (1 << k)):
                        nueva = mascara | (1 << k)
                        costo = dp[mascara][j] + dist[j][k]
                        ops += 1
                        if costo < dp[nueva][k]:
                            dp[nueva][k] = costo
    completa = total - 1
    mejor = min(dp[completa][j] + dist[j][0] for j in range(1, n))
    return mejor, ops

def matriz_aleatoria(n):
    return [[0 if i == j else random.randint(5, 99) for j in range(n)] for i in range(n)]

random.seed(1)
print(f"{'N':>3} {'ops fuerza bruta':>18} {'ops Held-Karp':>15} {'t fuerza bruta':>15} {'t Held-Karp':>13} {'igual costo':>12}")

for n in (8, 10, 11):
    dist = matriz_aleatoria(n)
    t = time.perf_counter(); c1, o1 = fuerza_bruta(dist); t1 = time.perf_counter() - t
    t = time.perf_counter(); c2, o2 = held_karp(dist);   t2 = time.perf_counter() - t
    print(f"{n:>3} {o1:>18,} {o2:>15,} {t1:>14.4f}s {t2:>12.4f}s {str(c1 == c2):>12}")
