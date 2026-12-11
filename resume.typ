#import "@preview/basic-resume:0.2.9": *

// Build options (all optional):
//   --input photo=true   show the photo (default: false)
//   --input lang=en      English version (default: es)
// e.g. `typst c --input lang=en resume.typ cv_hugo_coto_eu.pdf`
#let show-photo = sys.inputs.at("photo", default: "false") == "true"
#let lang = sys.inputs.at("lang", default: "es")
#assert(lang in ("en", "es"), message: "lang must be 'en' or 'es'")

// t(english, spanish): pick the text for the selected language.
#let t(en, es) = if lang == "es" { es } else { en }

// Put your personal information here, replacing mine
#let name = "Hugo Coto Flórez"
#let location = t("Spain", "España")
#let email = "hugo.coto@outlook.com"
#let github = "github.com/hugoocoto"
#let linkedin = "www.linkedin.com/in/hugoocoto"
#let personal-site = "hugocoto.com"

#show: resume.with(
  author: name,
  // All the lines below are optional.
  // For example, if you want to to hide your phone number:
  // feel free to comment those lines out and they will not show.
  location: location,
  email: email,
  github: github,
  linkedin: linkedin,
  // phone: phone,
  personal-site: personal-site,
  accent-color: "#1a365d",
  font: "New Computer Modern",
  paper: "a4",
  author-position: left,
  personal-info-position: left,
  font-size: 9pt,
)

// Hyphenation and quotes follow the selected language.
#set text(lang: lang)

#let summary = t(
  [
    Final-year Computer Science Engineering student at USC focused on compilers,
    systems programming, and HPC. Studying how hardware performance counters
    can inform MPI resizing policies; author of open-source C tools and libraries, and
    HackUDC 2026 winner.
  ],
  [
    Estudiante de último curso de Ingeniería Informática (USC) centrado en
    compiladores, programación de sistemas y HPC. Investigo cómo usar contadores
    de rendimiento hardware para guiar el redimensionado de aplicaciones MPI;
    autor de herramientas
    y bibliotecas libres en C y ganador de HackUDC 2026.
  ],
)

#let availability = t(
  [
    // *Available* for full-time roles from September 2027 (graduating July 2027)
    // · EU citizen
    Available for a 3–6 month internship starting February or June 2027.
  ],
  [
    *Disponible* para prácticas curriculares: 225 h entre feb. y jun. 2027
    (convenio ETSE–USC).
  ],
)

#if show-photo {
  grid(
    columns: (auto, 1fr),
    gutter: 1.2em,
    // Sized to the 4-line summary so the photo doesn't make the header taller.
    image("./image.png", height: 20mm), align(horizon)[#summary #linebreak() #availability],
  )
} else {
  [#summary #linebreak() #availability]
}

== #t("Experience", "Experiencia")

#work(
  title: t("Academic Researcher", "Investigador académico"),
  company: t(
    "University of Santiago de Compostela (USC)",
    "Universidad de Santiago de Compostela (USC)",
  ),
  dates: dates-helper(
    start-date: t("Sep 2026", "sept. 2026"),
    end-date: t("Present", "actualidad"),
  ),
)
- #t(
    [Undergraduate thesis (TFG): investigating how hardware performance
      counters can improve runtime resizing policies for malleable MPI
      applications.],
    [TFG: investigo cómo los contadores de rendimiento hardware pueden mejorar
      las políticas de redimensionado en ejecución de aplicaciones MPI maleables.],
  )
- #t(
    [Extended LibMalleable to load user-defined policies via dlopen and built
      the benchmark harness and instrumentation to compare them.],
    [Amplié LibMalleable para cargar políticas de usuario mediante dlopen y
      desarrollé el entorno de pruebas y la instrumentación para compararlas.],
  )
- #t(
    [Wrote malpp, a flex/bison preprocessor that makes a loop malleable from a
      single annotation comment.],
    [Desarrollé malpp, un preprocesador con flex/bison que hace maleable un
      bucle a partir de un único comentario de anotación.],
  )

== #t("Education", "Formación")

#edu(
  institution: t(
    "University of Santiago de Compostela",
    "Universidad de Santiago de Compostela (ETSE)",
  ),
  dates: t("Sep 2023 – Jul 2027 (Expected)", "sept. 2023 – jul. 2027 (prevista)"),
  degree: t("Computer Science Engineering", "Grado en Ingeniería Informática"),
)
- #t(
    [Core Coursework: Compilers, Operating Systems, Networks,
      Data Structures and Algorithms, Parallel Systems.],
    [Asignaturas principales: Compiladores, Sistemas Operativos, Redes,
      Estructuras de Datos y Algoritmos, Sistemas Paralelos.],
  )

== #t("Projects", "Proyectos")

#project(
  name: t("Lu: Compiled Language", "Lu: lenguaje compilado"),
  url: "github.com/hugoocoto/lang",
)
- #t(
    [Built a C compiler with a re2c lexer, Lemon parser, symbol table, and type
      handling. It emits textual LLVM IR for native compilation with Clang
      or JIT execution with lli.],
    [Desarrollé un compilador en C con analizador léxico re2c, analizador
      sintáctico Lemon, tabla de símbolos y gestión de tipos. Genera LLVM IR
      textual para compilar a código nativo con Clang o ejecutar mediante JIT
      con lli.],
  )

#project(
  name: t("yaci: Calculator Interpreter", "yaci: intérprete de calculadora"),
  url: "github.com/hugoocoto/yaci",
)
- #t(
    [Interpreter built with flex and bison: GNU readline REPL, variables, lists,
      type casts, and scripts, plus FFI to C shared libraries via libffi.],
    [Intérprete con flex y bison: REPL con GNU readline, variables, listas,
      conversiones de tipo, scripts y FFI a bibliotecas compartidas de C con
      libffi.],
  )

#project(
  name: t("vicel: Visual Cell Editor", "vicel: editor visual de celdas"),
  url: "github.com/hugoocoto/vicel",
)
- #t(
    [Built a terminal spreadsheet editor from scratch in C, with a custom
      ANSI/termios renderer, formula parsing and evaluation, Vim-style
      keybindings, and mouse support. Its sole dependency is glibc.],
    [Desarrollé desde cero un editor de hojas de cálculo para terminal en C,
      con renderizador ANSI/termios propio, análisis y evaluación de fórmulas,
      atajos de teclado al estilo Vim y control con ratón. Su única dependencia
      es glibc.],
  )

#project(
  name: t("pm: Package Manager", "pm: gestor de paquetes"),
  url: "github.com/hugoocoto/pm",
)
- #t(
    [Package manager in C driven by a Lua config; downloads, builds, and
      installs packages in parallel with POSIX threads.],
    [Gestor de paquetes en C configurado con Lua; descarga, compila e instala
      paquetes en paralelo con hilos POSIX.],
  )

#project(
  name: t("Single-header C libraries", "Bibliotecas header-only en C"),
  url: "github.com/hugoocoto",
)
- #t(
    [conf.h (Lua-to-C config parsing), flag.h (argparse-style CLI parser), bt.h
      (red-black tree) and timeslice.h (interval timing).],
    [conf.h (configuración Lua desde C), flag.h (argumentos de línea de comandos
      estilo argparse), bt.h (árbol rojo-negro) y timeslice.h (medición de
      intervalos).],
  )

== Preprints

#work(
  title: "Rolling Min Tree: Fixed-Size Heap Top-K Selection at Billion-Element Scale",
  company: [H. Coto Flórez, D. Sanchez Miguez · #t("Nov 2026", "nov. 2026") · #link("https://github.com/hugoocoto/RMinT/releases/tag/latest")[#t("GitHub release", "publicación en GitHub")]],
)
- #t(
    [Up to 259x faster than a full qsort at $10^9$ elements on FinisTerrae III
      (CESGA).],
    [Hasta 259 veces más rápido que un qsort completo con $10^9$ elementos en
      FinisTerrae III (CESGA).],
  )
- #t(
    [$O(N log K)$ worst case, $O(N + K log K log(N slash K))$ average on random
      input, $O(K)$ memory.],
    [$O(N log K)$ en el peor caso, $O(N + K log K log(N slash K))$ de media con
      entrada aleatoria, memoria $O(K)$.],
  )

#work(
  title: "Conf.h: The JQuery of Lua",
  company: [H. Coto Flórez · #t("Jul 2026", "jul. 2026") · #link("https://github.com/hugoocoto/conf.h-paper/releases/tag/paper.pdf")[#t("GitHub release", "publicación en GitHub")]],
)
- #t(
    [Design rationale of conf.h, benchmarked against raw Lua C API code.],
    [Justificación del diseño de conf.h, comparado con código que usa
      directamente la API de C de Lua.],
  )

== #t("Skills", "Habilidades")
- #t(
    [Programming Languages: C, Python, Bash, Lua, Typst (proficient);
      C++, Rust, Zig, Java, Scheme (familiar).],
    [Lenguajes de programación: C, Python, Bash, Lua, Typst (dominio);
      C++, Rust, Zig, Java, Scheme (nivel básico).],
  )
- #t(
    [Compilers: flex/bison, re2c/lemon, LLVM IR (hand-emitted textual IR),
      QBE, libffi.],
    [Compiladores: flex/bison, re2c/lemon, LLVM IR (textual, generado a mano),
      QBE, libffi.],
  )
- #t(
    [Systems & HPC: Linux/POSIX API, Wayland, MPI, OpenMP, LibMalleable, Git,
      GitHub Actions CI\/CD, Make.],
    [Sistemas y HPC: API Linux/POSIX, Wayland, MPI, OpenMP, LibMalleable, Git,
      GitHub Actions CI\/CD, Make.],
  )
- #t(
    [Human Languages: Spanish (native), Galician (native), English
      (professional working proficiency).],
    [Idiomas: español (nativo), gallego (nativo), inglés (competencia profesional).],
  )

== #t("Honors", "Premios")

#work(
  title: t("1st Place", "1.er puesto"),
  location: t("A Coruña, Spain", "A Coruña, España"),
  company: "HackUDC 2026",
  dates: t("March 2026", "marzo 2026"),
)
- #t(
    [Awarded 1st place among 10 competing teams for a real-time observability
      solution with Grafana dashboards on public Camino de Santiago tourism
      data.],
    [Primer puesto entre 10 equipos: observabilidad en tiempo real con paneles
      de Grafana sobre datos públicos de turismo del Camino de Santiago.],
  )
