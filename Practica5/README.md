1. Objetivo de la practica

R: La practica sirve para practicar la recursion sobre listas en Haskell. Tales como:
- Recorrer una lista o cadena elemento por elemento, como en hollerBack.
- Construir listas nuevas a partir de un numero, como en decimal_binario, replica y extranio.
- Buscar un elemento por su indice y mover elementos de lugar, como en recuperaElemento y rota.
- Separar el caso base del caso recursivo con pattern matching y guardas.
- Poner las funciones auxiliares en un modulo aparte, en este caso: Auxiliar, e importarlo.
- Comprobar las funciones con pruebas unitarias usando HUnit.

2. Tiempo requerido en realizar la practica completa

R: Termine la practica en aproximadamente 3 horas, repartidas en tres dias.

3. Ejercicio favorito

R: Mi favorito fue rota porque tuve que pensar en el caso negativo. Cuando las veces son positivas se pasa el primer elemento al final con agregaFinal y se repite con una vez menos, pero cuando son negativas hay que hacer lo contrario: pasar el ultimo elemento al principio. Como no se puede usar last ni init, hice ultimo y sinUltimo en Auxiliar.hs, y asi rota (-1) pone el ultimo adelante y se repite sumando 1 a las veces hasta llegar a 0.

4. Comentarios extra

R: En extranio no use div, +, * ni even. Hice mis propias operaciones en Auxiliar.hs: esPar le va restando 2 al numero hasta llegar a 0 o a 1, mitad cuenta cuantas veces le cabe el 2, masUno resta -1 y suma va sumando de uno en uno. Con eso la mitad sale de mitad n y el 3n + 1 sale de masUno (suma n (suma n n)). Tambien use esPar y mitad en decimal_binario, porque el binario de un numero es el binario de su mitad con un 0 o un 1 al final segun si es par o impar.

Como esPar, mitad y suma solo funcionan bien con numeros mayores o iguales a 0, si reciben un negativo marcan error con un mensaje en lugar de quedarse restando para siempre.

5. Actividad 7

¿Que es la recursion de cola (tail recursion)?

R: Una funcion tiene recursion de cola cuando la llamada recursiva es lo ultimo que hace, o sea que el resultado de la llamada es directamente el resultado de la funcion y ya no hay que hacer nada despues. Por ejemplo, recuperaElemento y rota son de cola porque su ultimo paso es llamarse otra vez, pero replica y hollerBack no lo son porque despues de la llamada todavia tienen que poner un elemento adelante con (:).

¿Cual es la relacion entre las funciones de orden superior foldr y foldl con este tipo de recursion?

R: foldl si tiene recursion de cola, porque va guardando el resultado en un acumulador y su ultimo paso es llamarse con el resto de la lista. foldr no la tiene, porque primero tiene que resolver el resto de la lista y despues aplicar la funcion con el primer elemento, por lo que se van quedando operaciones pendientes. Aun asi, en Haskell foldl no siempre gasta menos memoria, porque el acumulador no se calcula hasta el final, para eso esta foldl', que si lo va calculando en cada paso. Por otro lado foldr sirve con listas infinitas, porque puede dejar de recorrer la lista cuando ya no necesita el resto.


6. Captura del git log

![Captura del git log](git-log.png)


Fuentes de consulta / Referencias:

Haskell Wiki. (s.f.). Foldr Foldl Foldl'. Recuperado el 4 de diciembre de 2026, de https://wiki.haskell.org/Foldr_Foldl_Foldl%27

Haskell Wiki. (s.f.). Tail recursion. Recuperado el 4 de diciembre de 2026, de https://wiki.haskell.org/Tail_recursion
