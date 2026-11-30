Algoritmo TSP_Held_Karp
	
    Definir n, total, i, j, k Como Entero
    Definir mascara, nueva, completa Como Entero
    Definir anterior, actual, ultima Como Entero
    Definir costo, mejorCosto Como Real
	
    Dimension dist[10,10]
    Dimension dp[1024,10]
    Dimension padre[1024,10]
    Dimension ruta[10]
	
    Escribir "PROBLEMA TSP - HELD KARP"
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
		
        total <- 2^n
	
        Para mascara <- 0 Hasta total-1 Hacer
            Para j <- 1 Hasta n Hacer
                dp[mascara+1,j] <- 999999999
                padre[mascara+1,j] <- -1
            FinPara
        FinPara

        dp[2,1] <- 0
		
        Para mascara <- 1 Hasta total-1 Hacer
			
            Si mascara MOD 2 = 1 Entonces
				
                Para j <- 1 Hasta n Hacer
					
                    Si Trunc(mascara/(2^(j-1))) MOD 2 = 1 Entonces
						
                        Si dp[mascara+1,j] < 999999999 Entonces
							
                            Para k <- 1 Hasta n Hacer
								
                                Si Trunc(mascara/(2^(k-1))) MOD 2 = 0 Entonces
									
                                    nueva <- mascara + 2^(k-1)
									
                                    costo <- dp[mascara+1,j] + dist[j,k]
									
                                    Si costo < dp[nueva+1,k] Entonces
										
                                        dp[nueva+1,k] <- costo
                                        padre[nueva+1,k] <- j
                                    FinSi
                                FinSi
                            FinPara
                        FinSi
                    FinSi
                FinPara
            FinSi
        FinPara
		
        completa <- total-1
        mejorCosto <- 999999999
        ultima <- -1
		
        Para j <- 2 Hasta n Hacer
			
            costo <- dp[completa+1,j] + dist[j,1]
			
            Si costo < mejorCosto Entonces
                mejorCosto <- costo
                ultima <- j
            FinSi
			
        FinPara
	
        mascara <- completa
        actual <- ultima
        i <- 1
		
        Mientras actual <> 1 Hacer
			
            ruta[i] <- actual
            anterior <- padre[mascara+1,actual]
            mascara <- mascara - 2^(actual-1)
            actual <- anterior
            i <- i+1
			
        FinMientras
		
        Escribir ""
        Escribir "RUTA OPTIMA:"
        Escribir Sin Saltar "1 -> "
		
        Para j <- i-1 Hasta 1 Con Paso -1 Hacer
            Escribir Sin Saltar ruta[j], " -> "
        FinPara
		
        Escribir "1"
        Escribir "COSTO MINIMO: ", mejorCosto
		
    FinSi
FinAlgoritmo
