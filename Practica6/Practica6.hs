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

{-
    Tipo : Recorrido
    Descripcion: Son las tres formas de recorrer un arbol. Se llaman igual que en practica6_test.hs, por eso es PosOrden y no PostOrden.
    Uso: InOrden , PreOrden , PosOrden
-}

data Recorrido = InOrden | PreOrden | PosOrden deriving (Eq, Show)

{-
    Funcion : recorrido
    Descripcion: Recibe un arbol y una forma de recorrerlo y regresa la lista de sus elementos en ese orden. En InOrden va primero el subarbol izquierdo, luego la raiz y al final el derecho; en PreOrden va primero la raiz y luego los dos subarboles; y en PosOrden van primero los dos subarboles y al final la raiz. Un arbol vacio da la lista vacia.
    Uso: recorrido (AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))) InOrden = [4,3,5]
-}

recorrido :: Arbol a -> Recorrido -> [a]
recorrido Vacio _ = []
recorrido (AB raiz izquierdo derecho) InOrden = recorrido izquierdo InOrden ++ [raiz] ++ recorrido derecho InOrden
recorrido (AB raiz izquierdo derecho) PreOrden = [raiz] ++ recorrido izquierdo PreOrden ++ recorrido derecho PreOrden
recorrido (AB raiz izquierdo derecho) PosOrden = recorrido izquierdo PosOrden ++ recorrido derecho PosOrden ++ [raiz]

{-
    Funcion : esBalanceado
    Descripcion: Recibe un arbol y dice si esta balanceado, o sea que en cada nodo la altura del subarbol izquierdo y la del derecho no se llevan por mas de 1. Un arbol vacio si esta balanceado, y si no, se revisa la raiz y luego cada subarbol.
    Uso: esBalanceado (AB 1 (AB 2 Vacio Vacio) (AB 3 Vacio Vacio)) = True
-}

esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB _ izquierdo derecho) = abs (altura izquierdo - altura derecho) <= 1 && esBalanceado izquierdo && esBalanceado derecho

{-
    Funcion : listaArbol
    Descripcion: Recibe una lista y regresa un arbol binario de busqueda con sus elementos, metidos en el mismo orden de la lista, asi que el primero queda como raiz. Una lista vacia da un arbol vacio, y si no, se arma el arbol con todos menos el ultimo y al final se inserta el ultimo.
    Uso: listaArbol [5,3,7,1,9] = AB 5 (AB 3 (AB 1 Vacio Vacio) Vacio) (AB 7 Vacio (AB 9 Vacio Vacio))
-}

listaArbol :: Ord a => [a] -> Arbol a
listaArbol [] = Vacio
listaArbol lista = inserta (ultimo lista) (listaArbol (sinUltimo lista))
