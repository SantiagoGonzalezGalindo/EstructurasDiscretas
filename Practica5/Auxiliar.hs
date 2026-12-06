{-
 * Nombre:      Auxiliar.hs
 * Autor:       Santiago Gonzalez Galindo
 * Descripcion: Funciones auxiliares de la practica 5.
 * Fecha:       05/12/2026
-}

module Auxiliar where

{-
    Funcion : agregaFinal
    Descripcion: Recibe una lista y un elemento y regresa la lista con el elemento al final. Si la lista esta vacia el resultado es solo el elemento, y si no, se deja el primero adelante y se agrega el elemento al final del resto.
    Uso: agregaFinal [1,2,3] 4 = [1,2,3,4]
-}

agregaFinal :: [a] -> a -> [a]
agregaFinal [] elemento = [elemento]
agregaFinal (primero:resto) elemento = primero : agregaFinal resto elemento

{-
    Funcion : masUno
    Descripcion: Recibe un numero y regresa el siguiente. Sumar 1 es lo mismo que restar -1, asi que no se usa el +.
    Uso: masUno 4 = 5
-}

masUno :: Int -> Int
masUno numero = numero - (-1)

{-
    Funcion : esPar
    Descripcion: Recibe un numero mayor o igual a 0 y dice si es par. El 0 es par y el 1 no, y para los demas se le va restando 2 hasta llegar a alguno de los dos. Si el numero es negativo marca error.
    Uso: esPar 6 = True , esPar 7 = False
-}

esPar :: Int -> Bool
esPar numero
    | numero < 0 = error "El numero debe ser mayor o igual a 0"
    | numero == 0 = True
    | numero == 1 = False
    | otherwise = esPar (numero - 2)

{-
    Funcion : mitad
    Descripcion: Recibe un numero mayor o igual a 0 y regresa cuantas veces le cabe el 2, o sea la mitad sin decimales. Al 0 y al 1 no les cabe ninguna vez, y para los demas se le quita 2 y se cuenta una vez mas. Si el numero es negativo marca error.
    Uso: mitad 10 = 5 , mitad 7 = 3
-}

mitad :: Int -> Int
mitad numero
    | numero < 0 = error "El numero debe ser mayor o igual a 0"
    | numero == 0 || numero == 1 = 0
    | otherwise = masUno (mitad (numero - 2))

{-
    Funcion : ultimo
    Descripcion: Recibe una lista y regresa su ultimo elemento. Si solo queda un elemento ese es el ultimo, y si no, se sigue buscando en el resto. Si la lista esta vacia marca error.
    Uso: ultimo [1,2,3] = 3
-}

ultimo :: [a] -> a
ultimo [] = error "La lista esta vacia"
ultimo [elemento] = elemento
ultimo (_:resto) = ultimo resto

{-
    Funcion : sinUltimo
    Descripcion: Recibe una lista y regresa la misma lista pero sin su ultimo elemento. Cuando queda un solo elemento se quita, y antes de eso se van dejando los demas.
    Uso: sinUltimo [1,2,3] = [1,2]
-}

sinUltimo :: [a] -> [a]
sinUltimo [] = []
sinUltimo [_] = []
sinUltimo (primero:resto) = primero : sinUltimo resto

{-
    Funcion : suma
    Descripcion: Recibe dos numeros y regresa su suma, con el segundo mayor o igual a 0. Si el segundo es 0 el resultado es el primero, y si no, se le quita 1 al segundo y se le suma 1 al resultado. Si el segundo es negativo marca error.
    Uso: suma 3 4 = 7
-}

suma :: Int -> Int -> Int
suma primero segundo
    | segundo < 0 = error "El segundo numero debe ser mayor o igual a 0"
    | segundo == 0 = primero
    | otherwise = masUno (suma primero (segundo - 1))
