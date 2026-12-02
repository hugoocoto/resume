#import "@preview/basic-resume:0.2.9": *

// Photo toggle: `typst c --input photo=false resume.typ` builds the photo-free
// version (preferred for US applications). Defaults to showing the photo.
#let show-photo = sys.inputs.at("photo", default: "true") != "false"

// Put your personal information here, replacing mine
#let name = "Hugo Coto Flórez"
#let location = "Spain"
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

#let summary = [
  Final-year Computer Science Engineering student at USC focused on compilers,
  systems programming, and HPC. Researching runtime resizing of malleable MPI
  applications for my TFG; author of open-source C tools and libraries and
  HackUDC 2026 winner.
]

#let availability = [
  *Available* for internships from June 2027 and full-time roles after
  graduation · EU citizen
]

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

== Education

#edu(
  institution: "University of Santiago de Compostela",
  dates: dates-helper(start-date: "2023", end-date: "Jul 2027 (Expected)"),
  degree: "Computer Science Engineering",
)
- Core Coursework: Compilers, Operating Systems, Networks, Data Structures,
  Software Development, Mathematics.

== Experience

#work(
  title: "Academic Researcher",
  company: "University of Santiago de Compostela (USC)",
  dates: dates-helper(start-date: "Sep 2026", end-date: "Present"),
)
- Undergraduate thesis (TFG): extended a malleable-MPI library so runtime
  resize decisions are driven by user-defined, dynamically loaded plugins
  (dlopen) instead of a fixed built-in policy.
- Wrote malpp, a flex/bison preprocessor that makes a loop malleable from a
  single annotation comment.
- Built the experimental harness and instrumentation to benchmark and compare
  resize decision strategies.
- Analyzing how hardware performance counters can improve the accuracy and
  context awareness of resize decisions.

== Projects

#project(
  name: "Lu: Compiled language (archived)",
  url: "github.com/hugoocoto/lang",
)
- Compiler in C for a railway-oriented pipeline language: re2c lexer, lemon
  parser, symbol table and types; emits textual LLVM IR compiled to native
  code with clang. Now designing luc2, an HPC-oriented successor written from
  scratch in C.

#project(
  name: "yaci: Calculator Interpreter",
  url: "github.com/hugoocoto/yaci",
)
- Interpreter built with flex and bison: GNU readline REPL, variables, lists,
  type casts, and scripts, plus FFI to C shared libraries via libffi.

#project(
  name: "vicel: Visual Cell Editor",
  url: "github.com/hugoocoto/vicel",
)
- TUI spreadsheet editor in C built with a custom ANSI/termios renderer,
  formula parser/evaluator, vim-style keybindings, mouse support, and Lua
  configuration with zero external UI dependencies.

#project(
  name: "pm: Package Manager",
  url: "github.com/hugoocoto/pm",
)
- Package manager in C driven by a Lua config; downloads, builds, and installs
  packages in parallel with POSIX threads.

#project(
  name: "wiimote.h and virt.h",
  url: "github.com/hugoocoto/wiimote.h",
)
- wiimote.h reads Wii Remotes over Bluetooth L2CAP (BlueZ); virt.h emulates a
  keyboard and mouse via kernel uinput. Combined into a slide controller for
  up to 15 remotes.

#project(
  name: "Single-header C libraries",
  url: "github.com/hugoocoto",
)
- conf.h (Lua-to-C config parsing), flag.h (argparse-style CLI parser), bt.h
  (red-black tree) and timeslice.h (interval timing).

== Preprints

#work(
  title: "Rolling Min Tree: Fixed-Size Heap Top-K Selection at Billion-Element Scale",
  company: [H. Coto Flórez, D. Sanchez Miguez · #link("https://github.com/hugoocoto/RMinT/releases/tag/latest")[GitHub release]],
  dates: "Nov 2026",
)
- $O(N log K)$ worst case, $O(N + K log K log(N slash K))$ average on random
  input, $O(K)$ memory.
- Up to 259x faster than a full qsort at $10^9$ elements on FinisTerrae III
  (CESGA).

#work(
  title: "Conf.h: The JQuery of Lua",
  company: [H. Coto · #link("https://github.com/hugoocoto/conf.h-paper/releases/tag/paper.pdf")[GitHub release]],
  dates: "Jul 2026",
)
- Design rationale of conf.h, benchmarked against raw Lua C API code.

== Skills
- Languages (proficient): C, Python, Bash, Lua, Typst.
- Languages (familiar): Rust, Zig, C++, Java, Scheme.
- Compilers: flex/bison, re2c/lemon, LLVM IR (hand-emitted textual IR), libffi.
- Systems & HPC: Linux, Linux/POSIX API, Wayland, MPI, OpenMP, LibMalleable.
- Tooling: Git, GitHub Actions CI/CD (automated builds, tests, releases, and
  docs across 3+ projects), Make.
- Human Languages: Spanish (native), Galician (native), English (professional,
  Cambridge FCE, B2).

== Honors & Activities

#work(
  title: "1st Place",
  location: "A Coruña, Spain",
  company: "HackUDC 2026",
  dates: "March 2026",
)
- Awarded 1st place among 10 competing teams for a real-time observability
  solution with Grafana dashboards on public Camino de Santiago tourism data.

#work(
  title: "Participant",
  company: "Cátedra USC-Televés de Microelectrónica: Summer School",
  dates: "June 2026",
)
- 25-hour intensive course on microelectronics: device physics, RF front-ends,
  and chip design workflows.

- Mentored 5+ USC classmates in programming and technical coursework.
