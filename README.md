# Traductor Español → Inglés en Prolog

Analizador sintáctico y traductor de oraciones del español al inglés mediante **gramáticas de cláusulas definidas (DCG)** en Prolog, desarrollado como práctica (PECL2) de la asignatura de [Conocimiento y Razonamiento Automatizado](https://www.uah.es/es/estudios/estudios-oficiales/grados/asignatura/Conocimiento-y-Razonamiento-Automatizado-780025/) del Grado en Ingeniería Informática de la Universidad de Alcalá (UAH).

El sistema toma una oración en español, la analiza sintácticamente construyendo su árbol de derivación, y genera la traducción al inglés a partir de esa estructura. Incluye una interfaz en Python y una herramienta que renderiza los árboles sintácticos a PDF mediante LaTeX.

## Qué hace

- **Análisis sintáctico** de oraciones en español usando DCG (determinantes, nombres, verbos, adjetivos, preposiciones, adverbios, conjunciones, etc.).
- **Traducción** al inglés guiada por la estructura sintáctica y un diccionario bilingüe.
- **Generación del árbol sintáctico** y su exportación a imagen/PDF/LaTeX.
- **Métricas** sobre las oraciones analizadas (conteo de categorías gramaticales, longitud de frases, etc.).

## Estructura

```
traductor-prolog/
├── src/
│   ├── gramatica.pl        # Gramática DCG y análisis sintáctico (punto de entrada)
│   ├── traductor.pl        # Reglas de traducción español → inglés
│   ├── descomponer.pl      # Descomposición/normalización de oraciones
│   ├── diccionario_esp.pl  # Diccionario español
│   ├── diccionario_eng.pl  # Diccionario inglés
│   ├── draw.pl             # Construcción del árbol sintáctico
│   ├── menu.py             # Interfaz en Python (pyswip)
│   ├── analizador.py       # CLI: analiza una frase y exporta -pdf / -img / -latex
│   └── Prolog2LaTeX.py     # Conversión del árbol a LaTeX/PDF
└── docs/
    ├── Enunciado_PECL2_CRA.pdf
    └── Memoria.pdf
```

## Cómo ejecutarlo

**Solo Prolog** (análisis y traducción): requiere [SWI-Prolog](https://www.swi-prolog.org/).

```bash
cd src
swipl gramatica.pl
```

```prolog
?- analizar([the, economist, is, a, trusted, source], X).
```

**Con la interfaz Python**: además de SWI-Prolog hacen falta las dependencias de Python y, para exportar a PDF, una instalación de LaTeX (`pdflatex`) y `poppler` (para `pdf2image`).

```bash
pip install -r requirements.txt
python src/menu.py
# o, por línea de comandos:
python src/analizador.py -pdf "the economist is a trusted source"
```

## Autores

Trabajo realizado en grupo:

- Romeo Bernal Alcelay
- Jakub Szydlowski
- Sergio Sas
- Guillermo González Martínez

## Licencia

Publicado bajo licencia [MIT](LICENSE).
