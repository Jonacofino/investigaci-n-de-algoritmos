# ============================================================
#  huffman.jl — Algoritmo de Huffman (compresión sin pérdida)
#  Jonathan Cofiño - 251252
#  CC2016 – Algoritmos y Estructura de Datos
#  Universidad del Valle de Guatemala – Semestre I 2026
# ============================================================


# ------ 1. Estructura del nodo del árbol ------

mutable struct NodoHuffman
    simbolo   :: Union{Char, Nothing}   # Nothing si es nodo interno
    frecuencia:: Int
    izquierdo :: Union{NodoHuffman, Nothing}
    derecho   :: Union{NodoHuffman, Nothing}
end

# Constructor para hoja
hoja(c::Char, f::Int) = NodoHuffman(c, f, nothing, nothing)

# Constructor para nodo interno
interno(f::Int, izq, der) = NodoHuffman(nothing, f, izq, der)

es_hoja(n::NodoHuffman) = isnothing(n.izquierdo) && isnothing(n.derecho)


# ------ 2. Construcción del árbol de Huffman ------

"""
    construir_arbol(texto)

Construye el árbol de Huffman a partir de un texto.
Retorna la raíz del árbol, o `nothing` si el texto está vacío.
"""
function construir_arbol(texto::String)
    isempty(texto) && return nothing

    # Contar frecuencias
    freqs = Dict{Char, Int}()
    for c in texto
        freqs[c] = get(freqs, c, 0) + 1
    end

    # Caso borde: un solo símbolo distinto
    # Se crea un árbol de un solo nodo hoja
    if length(freqs) == 1
        c, f = first(freqs)
        return hoja(c, f)
    end

    # Cola de prioridad: lista ordenada por frecuencia (min-heap manual)
    # Julia no tiene un min-heap en su stdlib, usamos un vector ordenado
    cola = [hoja(c, f) for (c, f) in freqs]
    sort!(cola, by = n -> n.frecuencia)

    while length(cola) > 1
        izq = popfirst!(cola)
        der = popfirst!(cola)
        padre = interno(izq.frecuencia + der.frecuencia, izq, der)

        # Inserción ordenada (mantiene el vector como min-heap)
        idx = searchsortedfirst(cola, padre, by = n -> n.frecuencia)
        insert!(cola, idx, padre)
    end

    return cola[1]
end


# ------ 3. Generación de tabla de códigos ------

"""
    generar_codigos(raiz)

Recorre el árbol y retorna un Dict{Char, String} con el
código binario de cada símbolo.
"""
function generar_codigos(raiz::Union{NodoHuffman, Nothing})
    isnothing(raiz) && return Dict{Char, String}()

    tabla = Dict{Char, String}()

    # Caso borde: árbol de un solo nodo
    if es_hoja(raiz)
        tabla[raiz.simbolo] = "0"
        return tabla
    end

    function recorrer(nodo, prefijo)
        if es_hoja(nodo)
            tabla[nodo.simbolo] = prefijo
            return
        end
        !isnothing(nodo.izquierdo) && recorrer(nodo.izquierdo, prefijo * "0")
        !isnothing(nodo.derecho)  && recorrer(nodo.derecho,  prefijo * "1")
    end

    recorrer(raiz, "")
    return tabla
end


# ------ 4. Codificación ------

"""
    codificar(texto, tabla)

Convierte un texto en su representación binaria usando
la tabla de códigos de Huffman.
"""
function codificar(texto::String, tabla::Dict{Char, String})
    isempty(texto) && return ""
    return join(tabla[c] for c in texto)
end


# ------ 5. Decodificación ------

"""
    decodificar(bits, raiz)

Reconstruye el texto original a partir de la cadena de bits
y el árbol de Huffman.
"""
function decodificar(bits::String, raiz::Union{NodoHuffman, Nothing})
    (isnothing(raiz) || isempty(bits)) && return ""

    resultado = IOBuffer()
    nodo_actual = raiz

    # Caso borde: árbol de un solo símbolo
    if es_hoja(raiz)
        for _ in bits
            write(resultado, raiz.simbolo)
        end
        return String(take!(resultado))
    end

    for bit in bits
        nodo_actual = bit == '0' ? nodo_actual.izquierdo : nodo_actual.derecho
        if es_hoja(nodo_actual)
            write(resultado, nodo_actual.simbolo)
            nodo_actual = raiz
        end
    end

    return String(take!(resultado))
end


# ------ 6. Utilidades de reporte ------

"""
    reporte(texto, tabla, bits_codificados)

Imprime un resumen de la compresión lograda.
"""
function reporte(texto::String, tabla::Dict{Char, String}, bits::String)
    bits_original  = length(texto) * 8
    bits_comprimido = length(bits)
    ahorro = round((1 - bits_comprimido / bits_original) * 100, digits=1)

    println("  Tabla de códigos Huffman:")
    for (c, cod) in sort(collect(tabla), by = x -> length(x[2]))
        @printf("    '%s'  →  %-12s (freq: %d)\n",
                c, cod,
                count(==(c), texto))
    end
    println()
    @printf("  Bits sin comprimir (ASCII 8-bit): %d\n", bits_original)
    @printf("  Bits con Huffman:                 %d\n", bits_comprimido)
    @printf("  Ahorro:                           %.1f%%\n", ahorro)
end
