Algoritmo TSP_Fuerza_Bruta
	
    Definir n, i, j, k Como Entero
    Definir costo, mejorCosto Como Real
    Definir aux, pivote Como Entero
    Definir terminado Como Logico
	
    Dimension dist[10,10]
    Dimension perm[10]
    Dimension mejorRuta[10]
	
    Escribir "PROBLEMA TSP - FUERZA BRUTA"
    Escribir "Ingrese numero de ciudades (2 a 10):"
    Leer n
	
    Si n < 2 O n > 10 Entonces
        Escribir "Cantidad no valida"
    SiNo
		
        Escribir "Ingrese la matriz de distancias:"
		
        Para i <- 1 Hasta n Hacer
            Para j <- 1 Hasta n Hacer
                Leer dist[i,j]
            FinPara
        FinPara
		
        Para i <- 1 Hasta n-1 Hacer
            perm[i] <- i+1
        FinPara
		
        mejorCosto <- 999999999
        terminado <- Falso
		
        Repetir
			
            costo <- dist[1,perm[1]]
			
            Para i <- 1 Hasta n-2 Hacer
                costo <- costo + dist[perm[i],perm[i+1]]
            FinPara
			
            costo <- costo + dist[perm[n-1],1]
			
            Si costo < mejorCosto Entonces
				
                mejorCosto <- costo
				
                Para i <- 1 Hasta n-1 Hacer
                    mejorRuta[i] <- perm[i]
                FinPara
				
            FinSi
			
            pivote <- 0
            i <- n-2
			
            Mientras i >= 1 Hacer
                Si perm[i] < perm[i+1] Entonces
                    pivote <- i
                    i <- 0
                SiNo
                    i <- i-1
                FinSi
				
            FinMientras
			
            Si pivote = 0 Entonces
                terminado <- Verdadero
				
            SiNo
                j <- n-1
                Mientras perm[j] < perm[pivote] Hacer
                    j <- j-1
                FinMientras
				
                aux <- perm[pivote]
                perm[pivote] <- perm[j]
                perm[j] <- aux
	
                i <- pivote+1
                j <- n-1
				
                Mientras i < j Hacer
					
                    aux <- perm[i]
                    perm[i] <- perm[j]
                    perm[j] <- aux
					
                    i <- i+1
                    j <- j-1
					
                FinMientras
            FinSi
			
        Hasta Que terminado
		
        Escribir ""
        Escribir "RUTA OPTIMA:"
        Escribir Sin Saltar "1 -> "
		
        Para i <- 1 Hasta n-1 Hacer
            Escribir Sin Saltar mejorRuta[i], " -> "
        FinPara
		
        Escribir "1"
        Escribir "COSTO MINIMO: ", mejorCosto
		
    FinSi
FinAlgoritmo
