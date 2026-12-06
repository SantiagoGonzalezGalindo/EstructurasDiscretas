{-
 * Nombre:      Practica6.hs
 * Autor:       Santiago Gonzalez Galindo
 * Descripcion: Funciones recursivas sobre arboles binarios de la practica 6.
 * Fecha:       05/12/2026
-}

module Practica6 where

import Auxiliar

{-
    Funcion : nVacios
    Descripcion: Recibe un arbol y regresa cuantos nodos vacios tiene. Un arbol vacio cuenta como uno, y si no, se suman los vacios del subarbol izquierdo y del derecho.
    Uso: nVacios (AB 4 Vacio (AB 3 Vacio Vacio)) = 3
-}

nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB _ izquierdo derecho) = nVacios izquierdo + nVacios derecho

{-
    Funcion : refleja
    Descripcion: Recibe un arbol y regresa el mismo arbol pero como si se viera en un espejo: el subarbol izquierdo pasa a la derecha y el derecho a la izquierda, y eso mismo se hace adentro de cada subarbol.
    Uso: refleja (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) = AB 4 (AB 3 (AB 5 Vacio Vacio) Vacio) Vacio
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB raiz izquierdo derecho) = AB raiz (refleja derecho) (refleja izquierdo)

{-
    Funcion : minimo
    Descripcion: Recibe un arbol y regresa su elemento mas chico. Si el nodo no tiene hijos el minimo es la raiz, y si tiene, se compara la raiz con el minimo de cada subarbol que no este vacio. Se revisa todo el arbol porque no tiene que estar ordenado. Si el arbol esta vacio marca error.
    Uso: minimo (AB 9.0 (AB 4.0 Vacio (AB 5.0 Vacio (AB 6.1 Vacio Vacio))) Vacio) = 4.0
-}

minimo :: Ord a => Arbol a -> a
minimo Vacio = error "El arbol esta vacio"
minimo (AB raiz Vacio Vacio) = raiz
minimo (AB raiz izquierdo Vacio) = min raiz (minimo izquierdo)
minimo (AB raiz Vacio derecho) = min raiz (minimo derecho)
minimo (AB raiz izquierdo derecho) = min raiz (min (minimo izquierdo) (minimo derecho))
