# Entrega 5 – Implementación de Algoritmo en Julia
**Jonathan Cofiño - 251252**  
CC2016 – Algoritmos y Estructura de Datos  
Universidad del Valle de Guatemala – Semestre I 2026

---

## ¿Qué hace este programa?

Implementación completa del **Algoritmo de Huffman** para compresión de texto
sin pérdida. El programa incluye:

- Construcción del árbol de Huffman a partir de las frecuencias del texto
- Generación de la tabla de códigos binarios óptima
- Codificación de texto a cadena de bits
- Decodificación de bits de vuelta al texto original
- Verificación de integridad (el texto decodificado debe ser idéntico al original)
- Reporte de ahorro en bits respecto a ASCII (8 bits/carácter)

---

## Archivos

| Archivo | Descripción |
|---|---|
| `huffman.jl` | Módulo principal: árbol, codificación y decodificación |
| `main.jl` | Tres casos de prueba + tres casos borde con verificación |

---

## ¿Cómo correrlo?

1. Tener Julia instalado ([descargar en julialang.org](https://julialang.org/downloads/))
2. Abrir una terminal en la carpeta del proyecto
3. Ejecutar:

```
julia main.jl
```

No se requiere instalar ningún paquete externo. El programa usa únicamente
la biblioteca estándar de Julia.

---

## Casos de prueba incluidos

| # | Entrada | Propósito |
|---|---|---|
| 1 | `"abracadabra"` | Frecuencias muy desiguales → máximo ahorro |
| 2 | `"esta es una frase de prueba para el algoritmo de huffman"` | Texto natural con espacios y letras variadas |
| 3 | `"abcd"` | Frecuencias iguales → árbol balanceado, mínimo ahorro |

## Casos borde incluidos

| # | Entrada | Qué valida |
|---|---|---|
| 4 | `""` (vacío) | No falla con entrada vacía |
| 5 | `"aaaaaaa"` | Un solo símbolo repetido (árbol de un nodo) |
| 6 | `"x"` | Un único carácter sin repetición |

---

## ¿Por qué Huffman en Julia?

Julia permite implementar este algoritmo de forma cercana al pseudocódigo
teórico gracias a su sistema de tipos (`Union{Char, Nothing}`), la
expresividad de las funciones anidadas para el recorrido del árbol, y el
soporte nativo para estructuras mutables. Los bucles y la recursión en Julia
compilan a código nativo, por lo que no hay penalización de rendimiento
respecto a una implementación equivalente en C o C++.
