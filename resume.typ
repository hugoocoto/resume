#import "@preview/basic-resume:0.2.9": *

// Build options (all optional):
//   --input photo=false  hide the photo (preferred for US applications)
//   --input lang=es      Spanish version (default: en)
// e.g. `typst c --input lang=es resume.typ resume-es.pdf`
#let show-photo = sys.inputs.at("photo", default: "true") != "false"
#let lang = sys.inputs.at("lang", default: "en")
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
    systems programming, and HPC. Researching runtime resizing of malleable MPI
    applications for my TFG; author of open-source C tools and libraries and
    HackUDC 2026 winner.
  ],
  [
    Estudiante de último curso de Ingeniería Informática en la USC, centrado en
    compiladores, programación de sistemas y HPC. Investigo el redimensionamiento
    en tiempo de ejecución de aplicaciones MPI maleables en mi TFG; he publicado
    herramientas y bibliotecas de código abierto en C y gané HackUDC 2026.
  ],
)

#let availability = t(
  [
    *Available* for internships from June 2027 and full-time roles after
    graduation · EU citizen
  ],
  [
    *Disponibilidad* para prácticas desde junio de 2027 y para empleo a tiempo
    completo tras la graduación · Ciudadanía de la UE
  ],
)

#if show-photo {
  grid(
    columns: (1fr, 7fr),
    gutter: 1.5em,
    image("./image.png"),
    align(horizon)[#summary #linebreak() #availability],
  )
} else {
  [#summary #linebreak() #availability]
}

== #t("Education", "Formación")

#edu(
  institution: t(
    "University of Santiago de Compostela",
    "Universidad de Santiago de Compostela",
  ),
  dates: dates-helper(
    start-date: "2023",
    end-date: t("Jul 2027 (Expected)", "jul. 2027 (prevista)"),
  ),
  degree: t("Computer Science Engineering", "Grado en Ingeniería Informática"),
)
- #t(
    [Core Coursework: Compilers, Operating Systems, Networks, Data Structures,
      Software Development, Mathematics.],
    [Asignaturas principales: Compiladores, Sistemas Operativos, Redes,
      Estructuras de Datos, Desarrollo de Software, Matemáticas.],
  )

== #t("Experience", "Experiencia")

#work(
  title: t("Academic Researcher", "Investigación académica"),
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
    [Undergraduate thesis (TFG): extended a malleable-MPI library so runtime
      resize decisions are driven by user-defined, dynamically loaded plugins
      (dlopen) instead of a fixed built-in policy.],
    [Trabajo de Fin de Grado (TFG): amplié una biblioteca de MPI maleable para
      que las decisiones de redimensionamiento en tiempo de ejecución las tomen
      plugins definidos por el usuario y cargados dinámicamente (dlopen), en
      lugar de una política fija integrada.],
  )
- #t(
    [Wrote malpp, a flex/bison preprocessor that makes a loop malleable from a
      single annotation comment.],
    [Desarrollé malpp, un preprocesador con flex/bison que hace maleable un
      bucle a partir de un único comentario de anotación.],
  )
- #t(
    [Built the experimental harness and instrumentation to benchmark and compare
      resize decision strategies.],
    [Construí el entorno experimental y la instrumentación para medir y comparar
      estrategias de decisión de redimensionamiento.],
  )
- #t(
    [Analyzing how hardware performance counters can improve the accuracy and
      context awareness of resize decisions.],
    [Analizo cómo los contadores hardware de rendimiento pueden mejorar la
      precisión y la adaptación al contexto de las decisiones de
      redimensionamiento.],
  )

== #t("Projects", "Proyectos")

#project(
  name: t("Lu: Compiled language (archived)", "Lu: lenguaje compilado (archivado)"),
  url: "github.com/hugoocoto/lang",
)
- #t(
    [Compiler in C for a railway-oriented pipeline language: re2c lexer, lemon
      parser, symbol table and types; emits textual LLVM IR compiled to native
      code with clang. Now designing luc2, an HPC-oriented successor written
      from scratch in C.],
    [Compilador en C para un lenguaje de pipelines de estilo railway: lexer con
      re2c, parser con lemon, tabla de símbolos y tipos; genera LLVM IR textual
      que clang compila a código nativo. Ahora diseño luc2, su sucesor orientado
      a HPC, escrito desde cero en C.],
  )

#project(
  name: t("yaci: Calculator Interpreter", "yaci: intérprete de calculadora"),
  url: "github.com/hugoocoto/yaci",
)
- #t(
    [Interpreter built with flex and bison: GNU readline REPL, variables, lists,
      type casts, and scripts, plus FFI to C shared libraries via libffi.],
    [Intérprete construido con flex y bison: REPL con GNU readline, variables,
      listas, conversiones de tipo y scripts, además de FFI a bibliotecas
      compartidas de C mediante libffi.],
  )

#project(
  name: t("vicel: Visual Cell Editor", "vicel: editor visual de celdas"),
  url: "github.com/hugoocoto/vicel",
)
- #t(
    [TUI spreadsheet editor in C built with a custom ANSI/termios renderer,
      formula parser/evaluator, vim-style keybindings, mouse support, and Lua
      configuration with zero external UI dependencies.],
    [Editor de hojas de cálculo TUI en C con renderizador ANSI/termios propio,
      parser/evaluador de fórmulas, atajos de teclado al estilo vim, soporte de
      ratón y configuración en Lua, sin dependencias externas de interfaz.],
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
  name: t("wiimote.h and virt.h", "wiimote.h y virt.h"),
  url: "github.com/hugoocoto/wiimote.h",
)
- #t(
    [wiimote.h reads Wii Remotes over Bluetooth L2CAP (BlueZ); virt.h emulates a
      keyboard and mouse via kernel uinput. Combined into a slide controller for
      up to 15 remotes.],
    [wiimote.h lee mandos de Wii por Bluetooth L2CAP (BlueZ); virt.h emula
      teclado y ratón mediante uinput del kernel. Combinados en un controlador
      de diapositivas para hasta 15 mandos.],
  )

#project(
  name: t("Single-header C libraries", "Bibliotecas header-only en C"),
  url: "github.com/hugoocoto",
)
- #t(
    [conf.h (Lua-to-C config parsing), flag.h (argparse-style CLI parser), bt.h
      (red-black tree) and timeslice.h (interval timing).],
    [conf.h (lectura de configuración de Lua desde C), flag.h (parser de
      argumentos de línea de comandos al estilo argparse), bt.h (árbol
      rojo-negro) y timeslice.h (medición de intervalos).],
  )

== Preprints

#work(
  title: "Rolling Min Tree: Fixed-Size Heap Top-K Selection at Billion-Element Scale",
  company: [H. Coto Flórez, D. Sanchez Miguez · #link("https://github.com/hugoocoto/RMinT/releases/tag/latest")[#t("GitHub release", "publicación en GitHub")]],
  dates: t("Nov 2026", "nov. 2026"),
)
- #t(
    [$O(N log K)$ worst case, $O(N + K log K log(N slash K))$ average on random
      input, $O(K)$ memory.],
    [$O(N log K)$ en el peor caso, $O(N + K log K log(N slash K))$ de media con
      entrada aleatoria, memoria $O(K)$.],
  )
- #t(
    [Up to 259x faster than a full qsort at $10^9$ elements on FinisTerrae III
      (CESGA).],
    [Hasta 259 veces más rápido que un qsort completo con $10^9$ elementos en
      FinisTerrae III (CESGA).],
  )

#work(
  title: "Conf.h: The JQuery of Lua",
  company: [H. Coto · #link("https://github.com/hugoocoto/conf.h-paper/releases/tag/paper.pdf")[#t("GitHub release", "publicación en GitHub")]],
  dates: t("Jul 2026", "jul. 2026"),
)
- #t(
    [Design rationale of conf.h, benchmarked against raw Lua C API code.],
    [Justificación del diseño de conf.h, comparado en rendimiento con código que
      usa directamente la API de C de Lua.],
  )

== #t("Skills", "Habilidades")
- #t(
    [Languages (proficient): C, Python, Bash, Lua, Typst.],
    [Lenguajes (dominio): C, Python, Bash, Lua, Typst.],
  )
- #t(
    [Languages (familiar): Rust, Zig, C++, Java, Scheme.],
    [Lenguajes (nivel básico): Rust, Zig, C++, Java, Scheme.],
  )
- #t(
    [Compilers: flex/bison, re2c/lemon, LLVM IR (hand-emitted textual IR),
      libffi.],
    [Compiladores: flex/bison, re2c/lemon, LLVM IR (generado a mano en formato
      textual), libffi.],
  )
- #t(
    [Systems & HPC: Linux, Linux/POSIX API, Wayland, MPI, OpenMP, LibMalleable.],
    [Sistemas y HPC: Linux, API de Linux/POSIX, Wayland, MPI, OpenMP,
      LibMalleable.],
  )
- #t(
    [Tooling: Git, GitHub Actions CI/CD (automated builds, tests, releases, and
      docs across 3+ projects), Make.],
    [Herramientas: Git, CI/CD con GitHub Actions (compilación, tests,
      publicaciones y documentación automatizados en más de 3 proyectos), Make.],
  )
- #t(
    [Human Languages: Spanish (native), Galician (native), English
      (professional, Cambridge FCE, B2).],
    [Idiomas: español (nativo), gallego (nativo), inglés (profesional, Cambridge
      FCE, B2).],
  )

== #t("Honors & Activities", "Premios y actividades")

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
    [Primer puesto entre 10 equipos con una solución de observabilidad en tiempo
      real con paneles de Grafana sobre datos públicos de turismo del Camino de
      Santiago.],
  )

#work(
  title: t("Participant", "Participante"),
  company: t(
    "Cátedra USC-Televés de Microelectrónica: Summer School",
    "Cátedra USC-Televés de Microelectrónica: Escuela de Verano",
  ),
  dates: t("June 2026", "junio 2026"),
)
- #t(
    [25-hour intensive course on microelectronics: device physics, RF
      front-ends, and chip design workflows.],
    [Curso intensivo de 25 horas sobre microelectrónica: física de dispositivos,
      front-ends de RF y flujos de diseño de chips.],
  )

- #t(
    [Mentored 5+ USC classmates in programming and technical coursework.],
    [Mentoría a más de 5 compañeros de la USC en programación y asignaturas
      técnicas.],
  )
