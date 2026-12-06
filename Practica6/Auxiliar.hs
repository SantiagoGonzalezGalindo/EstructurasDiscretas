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

{-
    Funcion : altura
    Descripcion: Recibe un arbol y regresa cuantos niveles tiene. Un arbol vacio no tiene niveles, y si no, es 1 por la raiz mas la altura del subarbol mas alto.
    Uso: altura (AB 4 Vacio (AB 3 Vacio Vacio)) = 2
-}

altura :: Arbol a -> Int
altura Vacio = 0
altura (AB _ izquierdo derecho) = 1 + max (altura izquierdo) (altura derecho)

{-
    Funcion : inserta
    Descripcion: Recibe un elemento y un arbol binario de busqueda y regresa el arbol con el elemento en su lugar. Si el arbol esta vacio el elemento queda como raiz; si es menor que la raiz se mete a la izquierda y si es mayor a la derecha. Si ya estaba, el arbol se queda igual.
    Uso: inserta 3 (AB 5 Vacio Vacio) = AB 5 (AB 3 Vacio Vacio) Vacio
-}

inserta :: Ord a => a -> Arbol a -> Arbol a
inserta elemento Vacio = AB elemento Vacio Vacio
inserta elemento (AB raiz izquierdo derecho)
    | elemento < raiz = AB raiz (inserta elemento izquierdo) derecho
    | elemento > raiz = AB raiz izquierdo (inserta elemento derecho)
    | otherwise = AB raiz izquierdo derecho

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
