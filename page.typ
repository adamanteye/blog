#let home = link(
  "../../../",
)[Home]

#let site = "https://blog.adamanteye.cc"
#let source-path = sys.inputs.at("src", default: none)
#let canonical = if source-path == none {
  site + "/"
} else {
  // Strip the leading "src/" (4 chars) and trailing "index.typ" (9 chars).
  site + "/" + source-path.slice(4, source-path.len() - 9)
}

#let source = if source-path == none {
  "https://github.com/adamanteye/blog"
} else {
  "https://github.com/adamanteye/blog/blob/master/" + source-path
}
#let source = link(
  source,
)[Source]

#import "meta.typ": footer
#import "@preview/physica:0.9.8": *
#import "@preview/unify:0.8.1": *
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/panfig:0.1.0": panfig
#import "@preview/finite:0.5.1" as finite: automaton

#let cern-neutral = rgb("7f7f89")
#let cern-primary = rgb("0033a0")
#let cern-secondary = rgb("61c5d3")
#let cern-tertiary = rgb("e15e32")

#let cern-background = rgb("f2f2f3")
#let cern-foreground = rgb("2f2f2f")
#let cern-border = rgb("bebec8")

#let isotope(element, a: none, z: none) = {
  let a-content = if type(a) == int { [#a] } else { a }
  let z-content = if type(z) == int { [#z] } else { z }
  math.attach(math.op(element), tl: a-content, bl: z-content)
}

#let hep = it => {
  show lq.selector(lq.diagram): set text(0.85em)
  show: lq.set-diagram(
    fill: none,
    xaxis: (
      subticks: 4,
      mirror: (ticks: true, tick-labels: false),
    ),
    yaxis: (
      subticks: 4,
      mirror: (ticks: true, tick-labels: false),
    ),
  )
  show: lq.set-grid(stroke: none)
  show: lq.set-spine(stroke: black + 0.8pt)
  show: lq.set-tick(
    stroke: black + 0.8pt,
    inset: 4pt,
    outset: 0pt,
    pad: 0.35em,
    shorten-sub: 45%,
  )
  show: lq.set-legend(
    stroke: none,
    fill: none,
    radius: 0pt,
    pad: 0.3em,
  )
  it
}

#let ka = $alpha$
#let kt = $theta$
#let kT = $Theta$
#let kb = $beta$
#let kd = $delta$
#let kD = $Delta$
#let ke = $epsilon$
#let kE = $Epsilon$
#let kK = $Kappa$
#let kk = $kappa$
#let kg = $gamma$
#let kG = $Gamma$
#let kl = $lambda$
#let kL = $Lambda$
#let ks = $sigma$
#let kS = $Sigma$
#let ko = $omega$
#let kO = $Omega$
#let int = $integral$
#let inft = $infinity$
#let hbar = $planck$
#let ol = it => $overline(it)$
#let istp = isotope
#let chem = it => math.op(it)
#let cps = $compose$
#let ts = tensor
#let mac = it => $macron(it)$

#let etc(start, end, sym) = $sym_start, sym_2, ..., sym_end$

#let mmev = $unit("MeV/c^2", per: "\\/")$
#let pmev = $unit("MeV/c", per: "\\/")$
#let u235 = $isotope("U", a: 235)$
#let canvas(it) = context {
  set align(center)
  if target() == "html" { html.frame(it) } else { it }
}
#let html-image(it) = {
  let fields = it.fields()
  let alt = fields.at("alt")
  html.img(
    src: it.source,
    alt: if alt == none { "" } else { alt },
    loading: "lazy",
    decoding: "async",
  )
}
#let lily-score(source, resolve, alt: "") = context {
  let pages = read(resolve(source + ".pages")).trim().split("\n")
  for svg in pages {
    if target() == "html" {
      figure(link(source, html.img(src: svg, alt: alt, loading: "lazy", decoding: "async")))
    } else {
      figure(panfig(resolve(svg), width: 100%, fit: "contain"))
    }
  }
}
#let giscus = (
  repo: "adamanteye/blog",
  repo-id: "R_kgDONil4tA",
  category: "General",
  category-id: "DIC_kwDONil4tM4DAqQh",
)
#let comments = {
  if giscus.category-id != "" {
    html.elem("section", attrs: (class: "comments"))[
      #html.elem("script", attrs: (
        src: "https://giscus.app/client.js",
        "data-repo": giscus.repo,
        "data-repo-id": giscus.repo-id,
        "data-category": giscus.category,
        "data-category-id": giscus.category-id,
        "data-mapping": "pathname",
        "data-strict": "1",
        "data-reactions-enabled": "1",
        "data-emit-metadata": "0",
        "data-input-position": "top",
        "data-theme": "preferred_color_scheme",
        "data-lang": "en",
        crossorigin: "anonymous",
        async: "",
      ))
    ]
  }
}
#let conf(
  title: none,
  desc: none,
  author: none,
  slide: false,
  doc,
) = context {
  show figure.where(kind: table): set block(breakable: true)
  set bibliography(style: "/styles/aps-with-doi.csl")
  show bibliography: set text(lang: "en")
  show: hep
  set heading(numbering: "1.")
  set math.equation(numbering: "(1)")
  show: lq.set-diagram(width: 6cm, height: 6cm)
  if target() == "html" {
    show image: html-image
    html.html({
      html.head({
        include "meta.typ"
        html.title()[#title]
        html.meta(
          name: "description",
          content: desc,
        )
        html.link(rel: "canonical", href: canonical)
        html.link(rel: "stylesheet", href: "../../../common.css")
      })
      html.body({
        html.header({
          html.h1(class: "header")[#title]
          html.nav([
            #home
            \/
            #source
            \/
            #link(
              "index.pdf",
            )[Print]
            #if slide [
              \/
              #link(
                "main.pdf",
              )[Slide]
            ]

            #desc
          ])
        })
        html.main({
          html.article({
            doc
          })
          comments
        })
        html.footer({
          html.nav([
            #home
            \/
            #source
            \/
            #link(
              "mailto:xuelin@adamanteye.cc",
            )[Email]
            \/
            #link(
              "../../../atom.xml",
            )[Feed]
          ])

          footer
        })
      })
    })
  } else {
    let ink = rgb("#111")
    let muted = rgb("#57575e")
    let accent = rgb("#b91c1c")
    let rule = 0.45pt + rgb("#ccc")
    let code-fill = rgb("#f4f4f4")
    let code-stroke = 0.38pt + rgb("#d7d7d7")

    let serif = ("Libertinus Serif", "AR PL UKai TW MBE")
    let math-font = "TeX Gyre Pagella Math"

    let margin = 28mm
    // Wide tables and terminal output may use half of each side margin.
    let extra = margin / 2

    let date = if source-path != none {
      source-path.match(regex("^src/([0-9]{4}/[0-9]{2}/[0-9]{2})-"))
    }

    set document(title: title)
    set document(author: author) if author != none
    set text(font: serif, size: 10.75pt, fill: ink)
    set page(
      paper: "a4",
      numbering: "1",
      margin: (x: margin, top: 16mm, bottom: 18mm),
      footer: context {
        set text(size: 9pt, fill: muted)
        [Adamanteye’s Blog #h(1fr) #counter(page).display("1")]
      },
    )
    set par(leading: 0.62em, spacing: 0.94em, justify: false)
    show heading: set block(above: 1em, below: 0.65em)
    show math.equation: set text(font: math-font)
    // Measure the whole equation so its number has room on the same line.
    show math.equation.where(block: true): it => layout(size => {
      let width = measure(it).width
      set text(size: size.width / width * 1em) if width > size.width
      it
    })
    show link: set text(fill: accent)
    show link: it => underline(offset: 0.13em, stroke: 0.44pt, it)
    show ref: set text(fill: accent)
    show quote.where(block: true): set block(
      stroke: (left: rule),
      inset: (left: 0.8em),
    )

    set raw(theme: none)
    show raw.where(block: false): it => box(
      fill: code-fill,
      stroke: code-stroke,
      inset: (x: 1.8pt, y: 1.4pt),
      radius: 1.5pt,
      it,
    )
    show raw.where(block: true): it => layout(size => {
      let width = measure(it).width
      let inset = 6pt
      let extend = if width + 2 * inset > size.width { extra } else { 0pt }
      let available = size.width + 2 * (extend - inset)
      // Allow wrapping after reaching the minimum readable code size.
      set text(size: calc.max(0.72, available / width) * 1em) if width > available
      pad(x: -extend, block(
        width: 100%,
        fill: code-fill,
        stroke: code-stroke,
        inset: inset,
        radius: 2pt,
        it,
      ))
    })

    set table(stroke: none)
    show table: it => layout(size => {
      let normal = text(0.9em, it)
      if measure(normal).width > size.width {
        pad(x: -extra, text(0.81em, it))
      } else {
        normal
      }
    })
    set image(width: 90%)
    set grid(column-gutter: 1em, row-gutter: 1em)
    show figure: set block(above: 0.65em, below: 0.7em)
    show figure.caption: set text(size: 0.91em, fill: muted)

    block(width: 100%, below: 1.05em, {
      text(18pt, weight: "bold", title)
      if author != none {
        v(0.65em)
        if type(author) == array { author.join(" ") } else { author }
      }
      v(0.65em)
      [#link(canonical)[Web] / #source]
      if date != none {
        h(1fr)
        text(font: "DejaVu Sans Mono", size: 9.5pt, fill: muted, date.captures.first())
      }
      if desc != none and desc != "" {
        v(0.65em)
        desc
      }
      v(0.8em)
      line(length: 100%, stroke: rule)
    })
    doc
  }
}
