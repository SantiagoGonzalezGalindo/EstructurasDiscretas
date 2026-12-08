1. Objetivo de la practica

R: La practica sirve para practicar la recursion sobre arboles binarios en Haskell. Tales como:
- Usar el tipo de dato Arbol, que se define con el mismo tipo adentro (un arbol tiene dos subarboles).
- Recorrer un arbol completo, como en nVacios, refleja y minimo.
- Sacar los elementos de un arbol en distintos ordenes con InOrden, PreOrden y PosOrden.
- Revisar una propiedad en cada nodo, como en esBalanceado.
- Construir un arbol binario de busqueda a partir de una lista, como en listaArbol.
- Dibujar arboles con Mermaid en el README.
- Comprobar las funciones con pruebas unitarias usando HUnit.

2. Tiempo requerido en realizar la practica completa

R: Termine la practica en aproximadamente 3 horas y media, repartidas en tres dias.

3. Ejercicio favorito

R: Mi favorito fue esBalanceado porque no basta con revisar la raiz. Un arbol puede tener la misma altura de los dos lados en la raiz y aun asi estar chueco mas abajo. Por eso en cada nodo se revisa que la altura del lado izquierdo y la del derecho no se lleven por mas de 1, y con && se pide que los dos subarboles tambien esten balanceados. Para la altura hice la funcion altura en Auxiliar.hs.

4. Comentarios extra

R: El tipo Arbol lo puse en Auxiliar.hs y no en Practica6.hs porque las funciones auxiliares altura e inserta lo necesitan, y si Practica6.hs importa a Auxiliar y Auxiliar importa a Practica6.hs Haskell marca error porque no deja que dos archivos se importen entre si. Ademas practica6_test.hs importa los dos modulos, asi que el tipo se encuentra igual.

El recorrido se llama PosOrden y no PostOrden porque asi viene en practica6_test.hs y ese archivo no se puede modificar. Tambien note que en el ejemplo del PDF el PostOrden de AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio)) dice [5,4,3], pero al recorrerlo primero va el 5, luego el 3 y al final la raiz 4, o sea [5,3,4], que es lo que da mi funcion.

En minimo no use minimum porque esta prohibido. Use min para comparar solo dos elementos a la vez y se revisa todo el arbol, porque el arbol no tiene que ser de busqueda y el minimo puede estar en cualquier lado.

En listaArbol el primer elemento de la lista tiene que quedar como raiz, por eso la funcion arma el arbol con todos menos el ultimo y al final inserta el ultimo. Para eso use ultimo y sinUltimo en Auxiliar.hs, porque init y last no se pueden usar. Si un elemento se repite en la lista, inserta lo deja una sola vez.

El archivo practica6_test.hs no lo subi, como se pide, pero la practica pasa las 14 pruebas con runhaskell practica6_test.hs.

5. Sintaxis

R: Estos son dos arboles que hice yo. Los nodos Vacio solo los dibuje cuando un nodo tiene un solo hijo, para que se vea si ese hijo es el izquierdo o el derecho.

Arbol propio 1 (3 niveles): AB 10 (AB 5 (AB 2 Vacio Vacio) (AB 7 Vacio Vacio)) (AB 15 (AB 12 Vacio Vacio) (AB 20 Vacio Vacio))

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
    A((10)) --- B((5))
    A --- C((15))
    B --- D((2))
    B --- E((7))
    C --- F((12))
    C --- G((20))
```

Arbol propio 2 (4 niveles): AB 50 (AB 30 (AB 20 Vacio Vacio) (AB 40 (AB 35 Vacio Vacio) Vacio)) (AB 70 Vacio (AB 80 Vacio Vacio))

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
    A((50)) --- B((30))
    A --- C((70))
    B --- D((20))
    B --- E((40))
    C --- V1[Vacio]
    C --- F((80))
    E --- G((35))
    E --- V2[Vacio]
```

Y estos son los tres arboles que pide la practica.

Arbol 1: AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
    A((4)) --- V1[Vacio]
    A --- B((3))
    B --- V2[Vacio]
    B --- C((5))
```

Arbol 2: AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio))

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
    A((3)) --- B((7))
    A --- C((6))
    B --- D((12))
    B --- V1[Vacio]
    C --- E((11))
    C --- F((10))
```

Arbol 3: AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)

```mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
    A((8)) --- B((6))
    A --- C((15))
    B --- D((1))
    B --- E((7))
    D --- V1[Vacio]
    D --- F((4))
    F --- G((2))
    F --- V2[Vacio]
```

6. listaArbol: ¿Que sucede cuando la lista no esta ordenada y cuando lo esta?

R: Cuando la lista esta ordenada de menor a mayor cada elemento es mas grande que todos los anteriores, entonces siempre se va a la derecha y el arbol queda como una lista chueca: listaArbol [1,2,3,4,5] da AB 1 Vacio (AB 2 Vacio (AB 3 Vacio (AB 4 Vacio (AB 5 Vacio Vacio)))), con 5 niveles y sin ningun hijo izquierdo. Si esta ordenada de mayor a menor pasa lo mismo pero todo hacia la izquierda. Cuando la lista no esta ordenada los elementos se reparten a los dos lados de la raiz, como en listaArbol [5,3,7,1,9], que queda con solo 3 niveles. En los dos casos el resultado si es un arbol binario de busqueda, porque al recorrerlo en InOrden los elementos salen ordenados, pero su forma depende del orden de la lista y no siempre queda balanceado.

7. Actividad 7

De acuerdo con el ejemplo de la funcion foldl o foldr, ¿el arbol resultante es un BST balanceado?

R: Es un BST pero no esta balanceado, con ninguno de los dos. Con la lista [8,6,1,4,12,7,15,9,3], foldr inserta empezando por el final de la lista, asi que la raiz es 3, del lado izquierdo solo queda el 1 y todo lo demas se va a la derecha, y el arbol queda con 5 niveles. foldl inserta empezando por el principio, asi que la raiz es 8, del lado izquierdo queda 6, 1, 4, 3 (4 niveles) y del derecho solo 12, 9, 15 (2 niveles), y la diferencia es mayor a 1. Los dos son de busqueda porque su InOrden da [1,3,4,6,7,8,9,12,15], pero esBalanceado da False en los dos.

De manera conceptual, ¿cual seria la idea para que foldr o foldl nos ayude a insertar BST balanceados?

R: La forma del arbol depende del orden en que se insertan los elementos, asi que la idea es acomodar la lista antes de insertar. Primero se ordena, luego se pone primero el elemento de en medio para que quede como raiz, y despues los de en medio de cada mitad, y asi con cada pedazo. Con foldl la lista se usa de izquierda a derecha, entonces el de en medio va al principio, con foldr se usa desde el final, entonces la misma lista se tendria que voltear. Asi cada raiz tiene mas o menos la misma cantidad de elementos de cada lado.

¿Cuales son las ventajas que tienen las funciones foldl sobre foldr?

R: foldl va guardando el resultado en un acumulador y su ultimo paso es llamarse con el resto de la lista, o sea que tiene recursion de cola y no deja operaciones pendientes por cada elemento. Ademas recorre la lista en el mismo orden en que esta escrita, por eso en el ejemplo el primer elemento queda como raiz, igual que en mi listaArbol. Para listas grandes que si terminan conviene foldl', que va calculando el acumulador en cada paso para no juntar cuentas sin hacer.

¿Cuales son las ventajas que tienen las funciones foldr sobre foldl?

R: foldr puede trabajar con listas infinitas y puede dejar de recorrer la lista cuando ya no necesita el resto, porque Haskell solo calcula lo que hace falta. Tambien respeta el orden de los elementos cuando se arma una lista nueva, por eso es la forma natural de hacer funciones como map. En cambio foldl siempre tiene que llegar al final de la lista antes de dar un resultado.


8. Captura del git log

![Captura del git log](git-log.png)


Fuentes de consulta / Referencias:

Cruz Gonzalez, I. J. (2026). lab-discretas: arbolesHaskell_6 [Repositorio de GitHub]. GitHub. Recuperado el 5 de diciembre de 2026, de https://github.com/1rv1nn/lab-discretas/tree/main/arbolesHaskell_6

Haskell Wiki. (s.f.). Foldr Foldl Foldl'. Recuperado el 5 de diciembre de 2026, de https://wiki.haskell.org/Foldr_Foldl_Foldl%27

Johnny. (2018, 16 de septiembre). Creating data structure diagrams with Mermaid. Recuperado el 5 de diciembre de 2026, de https://jojozhuang.github.io/tutorial/creating-data-structure-diagrams-with-mermaid/
