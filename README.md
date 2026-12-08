# Laboratorio de Estructuras Discretas

Repositorio academico de Santiago, estudiante de la Licenciatura en Ciencias de la Computacion de la Facultad de Ciencias.

## Descripcion

El proposito de este repositorio es reunir las practicas del laboratorio de Estructuras Discretas (semestre 2027-I), hechas en Haskell. Cada practica esta en su propia carpeta con su codigo y su README.

## Objetivos

- Aprender a programar en Haskell, un lenguaje funcional.
- Resolver problemas con recursion sobre numeros, listas y arboles.
- Crear mis propios tipos de datos con data.
- Comprobar las funciones con pruebas unitarias usando HUnit.
- Utilizar Git para llevar un historial de los cambios con commits atomicos y semanticos.

## Requisitos

Para descargar y trabajar con el repositorio se necesita:

- Git, para obtener el proyecto y hacer uso de sus versiones.
- GHC (este repositorio se trabajo con la version 9.10.3), para compilar y correr el codigo con `ghci` o `runhaskell`.
- HUnit, para correr las pruebas unitarias de las practicas 5 en adelante. Se instala con `cabal update` y `cabal install HUnit`.
- Un editor de texto para consultar y modificar los archivos.
- Una terminal con Bash para usar los comandos de este README.

## Como obtener una copia

Para obtener la copia del repositorio se debe introducir este codigo en una terminal:

```bash
git clone https://github.com/SantiagoGonzalezGalindo/EstructurasDiscretas.git
cd EstructurasDiscretas
```

## Como probar las practicas

Para cargar una practica en ghci, desde su carpeta:

```bash
ghci Practica5.hs
```

Las practicas 5 y 6 se comprueban con el archivo de pruebas que da el ayudante (`practica5_test.hs` o `practica6_test.hs`). Ese archivo no se sube al repositorio; se pone en la carpeta de la practica y se corre con:

```bash
runhaskell practica5_test.hs
```

## Estructura del repositorio

```
.
├── Practica1/                      # instalacion de Haskell y Git
│   ├── Practica1.md
│   └── README.md
├── Practica2/                      # funciones basicas de Haskell
│   ├── carga-ghci.png
│   ├── Practica2.hs
│   └── README.md
├── Practica3/                      # tipos propios con data y listas por comprension
│   ├── ej-num-int.png
│   ├── EsParBit.hs
│   ├── Practica3.hs
│   └── README.md
├── Practica4/                      # recursion con Natural, Entero y Matrioska
│   ├── Auxiliar.hs
│   ├── entero.hs
│   ├── mati.hs
│   ├── natural.hs
│   └── README.md
├── Practica5/                      # listas por recursion
│   ├── Auxiliar.hs
│   ├── git-log.png
│   ├── Practica5.hs
│   └── README.md
├── Practica6/                      # arboles binarios
│   ├── Auxiliar.hs
│   ├── git-log.png
│   ├── Practica6.hs
│   └── README.md
├── LICENSE
└── README.md
```

## Carpetas y su proposito

- `Practica1/` Instalacion de Haskell y Git, la cuenta de GitHub y una investigacion sobre Haskell.
- `Practica2/` Funciones cortas para aprender lo basico de Haskell: tipos, operaciones, if-then-else y tuplas.
- `Practica3/` Tipos propios con data, listas por comprension y el modulo EsParBit.
- `Practica4/` Recursion con tipos hechos con data: Natural, Entero y Matrioska.
- `Practica5/` Funciones recursivas sobre listas, con sus pruebas unitarias.
- `Practica6/` Funciones recursivas sobre arboles binarios, con diagramas en Mermaid y sus pruebas unitarias.
- `Auxiliar.hs` En las practicas que lo tienen, guarda las funciones auxiliares y los tipos que necesitan.
- `git-log.png` Captura del git log que se pide como evidencia de la practica.

## Autor

- Santiago Gonzalez Galindo — [@SantiagoGonzalezGalindo](https://github.com/SantiagoGonzalezGalindo)
- Licenciatura en Ciencias de la Computacion
- Facultad de Ciencias — Universidad Nacional Autonoma de Mexico

## Curso

- Profesor: Rafael Reyes Sanchez
- Ayudante de teoria: Luis Adrian Garcia Acosta
- Ayudante de laboratorio: Irvin Javier Cruz Gonzalez

## Licencia

Este repositorio usa la licencia MIT. Los detalles estan en el archivo `LICENSE`.



Repositorio con fines academicos.
