
# Problema del Viajante de Comercio (TSP)

## Descripción
Este proyecto implementa el Problema del Viajante de Comercio (TSP), cuyo objetivo es encontrar la ruta de menor costo que permita visitar todas las ciudades una sola vez y regresar a la ciudad inicial.

## Algoritmos utilizados

Se desarrollaron dos estrategias para resolver el problema:

- **Fuerza Bruta:** evalúa todas las rutas posibles y selecciona aquella con el menor costo.
- **Programación Dinámica (Held-Karp):** utiliza subproblemas, máscaras de bits y almacenamiento de resultados para encontrar la ruta óptima de manera más eficiente.

## Lenguajes utilizados

Se realizaron cuatro implementaciones:

| Lenguaje | Algoritmo |
|---|---|
| PSeInt | Fuerza Bruta |
| PSeInt | Programación Dinámica |
| Python | Fuerza Bruta |
| Python | Programación Dinámica (Held-Karp) |

## Comparación de algoritmos

Se comparan ambos métodos considerando:

- Número de operaciones.
- Tiempo de ejecución.
- Diferentes cantidades de ciudades.

## Objetivo del proyecto

Comprender y comparar las diferencias entre la fuerza bruta y la programación dinámica, identificando sus ventajas, limitaciones y eficiencia al resolver el problema TSP.

## Conclusión

Held-Karp permite reducir considerablemente los cálculos repetidos frente a la fuerza bruta, manteniendo la exactitud de la solución óptima. Sin embargo, ambos algoritmos presentan limitaciones cuando aumenta la cantidad de ciudades.
