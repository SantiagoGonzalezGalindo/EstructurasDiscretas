{-
 * Nombre:      Practica5.hs
 * Autor:       Santiago Gonzalez Galindo
 * Descripcion: Funciones recursivas sobre listas de la practica 5.
 * Fecha:       05/12/2026
-}

module Practica5 where

import Data.Char (toUpper)
import Auxiliar

{-
    Funcion : hollerBack
    Descripcion: Recibe una cadena y la regresa en mayusculas. Si la cadena esta vacia se queda igual, y si no, se pasa a mayuscula la primera letra y se sigue con el resto.
    Uso: hollerBack "haskell" = "HASKELL"
-}

hollerBack :: String -> String
hollerBack [] = []
hollerBack (letra:resto) = toUpper letra : hollerBack resto

{-
    Funcion : decimal_binario
    Descripcion: Recibe un numero mayor o igual a 0 y regresa su numero en binario como lista. El 0 y el 1 ya estan en binario, y para los demas se saca el binario de la mitad y al final se pone 0 si el numero es par o 1 si es impar. Si el numero es negativo marca error.
    Uso: decimal_binario 10 = [1,0,1,0]
-}

decimal_binario :: Int -> [Int]
decimal_binario numero
    | numero < 0 = error "El numero debe ser mayor o igual a 0"
    | numero == 0 = [0]
    | numero == 1 = [1]
    | esPar numero = agregaFinal (decimal_binario (mitad numero)) 0
    | otherwise = agregaFinal (decimal_binario (mitad numero)) 1

{-
    Funcion : replica
    Descripcion: Recibe un elemento y un numero de veces y regresa una lista con el elemento repetido esas veces. Si las veces son 0 (o menos) la lista queda vacia, y si no, se pone el elemento adelante y se repite con una vez menos.
    Uso: replica 2 5 = [2,2,2,2,2]
-}

replica :: a -> Int -> [a]
replica elemento veces
    | veces <= 0 = []
    | otherwise = elemento : replica elemento (veces - 1)
