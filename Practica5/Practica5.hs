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

{-
    Funcion : recuperaElemento
    Descripcion: Recibe una lista y un indice y regresa el elemento que esta en ese indice, contando desde 0. Si el indice es 0 es el primero, y si no, se busca en el resto con el indice menos 1. Si el indice es negativo o se acaba la lista, marca error.
    Uso: recuperaElemento [2,4,6] 1 = 4
-}

recuperaElemento :: [a] -> Int -> a
recuperaElemento [] _ = error "El indice esta fuera de la lista"
recuperaElemento (primero:resto) indice
    | indice < 0 = error "El indice esta fuera de la lista"
    | indice == 0 = primero
    | otherwise = recuperaElemento resto (indice - 1)

{-
    Funcion : rota
    Descripcion: Recibe una lista y un numero de veces y pasa el primer elemento al final esas veces. Si las veces son negativas hace lo contrario: pasa el ultimo elemento al principio. Una lista vacia o rotar 0 veces deja la lista igual.
    Uso: rota [1,2,3,4,5] 2 = [3,4,5,1,2] , rota [1,2,3,4,5] (-1) = [5,1,2,3,4]
-}

rota :: [a] -> Int -> [a]
rota [] _ = []
rota lista 0 = lista
rota (primero:resto) veces
    | veces > 0 = rota (agregaFinal resto primero) (veces - 1)
    | otherwise = rota (ultimo (primero:resto) : sinUltimo (primero:resto)) (veces + 1)

{-
    Funcion : extranio
    Descripcion: Recibe un numero positivo y regresa la lista de numeros por los que pasa hasta llegar a 1. Si es par se divide entre dos y si es impar se multiplica por tres y se le suma uno. Las cuentas se hacen con mitad, suma y masUno de Auxiliar, sin div, +, * ni even. Si el numero no es positivo marca error.
    Uso: extranio 6 = [6,3,10,5,16,8,4,2,1]
-}

extranio :: Int -> [Int]
extranio numero
    | numero <= 0 = error "El numero debe ser positivo"
    | numero == 1 = [1]
    | esPar numero = numero : extranio (mitad numero)
    | otherwise = numero : extranio (masUno (suma numero (suma numero numero)))
