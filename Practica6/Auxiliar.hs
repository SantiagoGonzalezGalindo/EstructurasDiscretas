{-
 * Nombre:      Auxiliar.hs
 * Autor:       Santiago Gonzalez Galindo
 * Descripcion: Tipo Arbol y funciones auxiliares de la practica 6.
 * Fecha:       05/12/2026
-}

module Auxiliar where

{-
    Tipo : Arbol
    Descripcion: Es el tipo de dato de los arboles binarios que da la practica. Vacio es un arbol sin nada y AB r i d es un nodo con la raiz r, el subarbol izquierdo i y el subarbol derecho d. Va en este modulo porque las funciones auxiliares lo necesitan y Haskell no deja que dos archivos se importen entre si.
    Uso: Vacio , AB 4 Vacio (AB 3 Vacio Vacio)
-}

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)
