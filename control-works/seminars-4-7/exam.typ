#import "format.typ": print-layout, full-header, sheet-header
#import "access.typ": access
#import "cryptography.typ": passwords, generators, encryption
#import "data-trust.typ": data-trust
#import "preservation.typ": preservation
#import "legacy.typ": legacy-section

#let scores = (4, 14, 16, 8, 10, 13, 15, 12, 8)

#let exam(variant, number: none, previous: none) = {
  show: print-layout
  let suffix = if previous == none { "" } else { "E" }
  let label = str(if number == none { variant } else { number }) + suffix

  {
    set text(size: 10.5pt)
    set par(leading: 0.30em, spacing: 2.5pt)
    set block(spacing: 2.5pt)
    full-header(label, [Технические меры], scores)
    access(variant)
    passwords(variant)
  }
  pagebreak()

  generators(variant)
  encryption(variant)
  pagebreak()

  sheet-header(label)
  data-trust(variant)
  pagebreak()

  preservation(variant)

  if previous != none {
    pagebreak()
    legacy-section(label, previous, first: scores.len() + 1)
  }
}
