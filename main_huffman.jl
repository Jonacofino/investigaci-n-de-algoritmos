# ============================================================
#  main.jl — Casos de prueba del Algoritmo de Huffman
#  Joanthan Cofiño - 251252
#  CC2016 – Algoritmos y Estructura de Datos
#  Universidad del Valle de Guatemala – Semestre I 2026
# ============================================================

include("huffman.jl")
using Printf

# Función auxiliar para ejecutar y validar cada caso
function ejecutar_caso(nombre::String, texto::String)
    println("=" ^ 55)
    println("  $nombre")
    println("=" ^ 55)

    if isempty(texto)
        println("  [Entrada vacía — no hay nada que codificar]")
        println()
        return
    end

    println("  Texto original: \"$texto\"")
    println("  Longitud: $(length(texto)) caracteres\n")

    # Pipeline completo
    raiz      = construir_arbol(texto)
    tabla     = generar_codigos(raiz)
    codificado = codificar(texto, tabla)
    decodificado = decodificar(codificado, raiz)

    reporte(texto, tabla, codificado)

    println()
    println("  Codificado:   $codificado")
    println("  Decodificado: \"$decodificado\"")

    # Verificación de integridad (el texto debe ser idéntico)
    ok = decodificado == texto
    println("  Verificación: $(ok ? "✓ CORRECTO" : "✗ ERROR — no coincide")")
    println()
end


# ══════════════════════════════════════════════════════════
#  CASO 1 — Texto con frecuencias muy desiguales
#  (máximo ahorro esperado)
# ══════════════════════════════════════════════════════════
ejecutar_caso(
    "Caso 1 · Frecuencias desiguales",
    "abracadabra"
)


# ══════════════════════════════════════════════════════════
#  CASO 2 — Texto largo (simulando contenido real)
# ══════════════════════════════════════════════════════════
ejecutar_caso(
    "Caso 2 · Texto con lenguaje natural",
    "esta es una frase de prueba para el algoritmo de huffman"
)


# ══════════════════════════════════════════════════════════
#  CASO 3 — Todos los caracteres con frecuencia igual
#  (mínimo ahorro esperado — árbol balanceado)
# ══════════════════════════════════════════════════════════
ejecutar_caso(
    "Caso 3 · Frecuencias iguales (peor caso de compresión)",
    "abcd"
)


# ══════════════════════════════════════════════════════════
#  CASOS BORDE
# ══════════════════════════════════════════════════════════
println("═" ^ 55)
println("  CASOS BORDE")
println("═" ^ 55)
println()

# Borde 1: texto vacío
ejecutar_caso("Borde 1 · Texto vacío", "")

# Borde 2: un solo carácter repetido
ejecutar_caso("Borde 2 · Un solo símbolo", "aaaaaaa")

# Borde 3: un solo carácter (sin repetición)
ejecutar_caso("Borde 3 · Un único carácter", "x")
