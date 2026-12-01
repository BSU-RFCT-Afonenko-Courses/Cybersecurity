#import "../common/components.typ": header-field, points-label

#let print-layout(body) = {
  set page(
    paper: "a4",
    margin: (x: 12mm, top: 11mm, bottom: 13mm),
    footer: context align(right, text(size: 9pt, fill: luma(95))[
      #counter(page).display() / #counter(page).final().first()
    ]),
  )
  set text(font: "Times New Roman", size: 11pt, lang: "ru")
  set par(leading: 0.42em, spacing: 4pt)
  set block(spacing: 4pt)
  body
}

#let grid-table(columns, ..cells) = table(
  columns: columns,
  inset: (x: 4pt, y: 3pt),
  align: horizon,
  stroke: 0.45pt + luma(155),
  ..cells,
)

#let score-grid(scores, first: 1) = {
  text(size: 10pt, weight: "bold")[Для проверяющего]
  v(2pt)
  grid-table(
    (23mm, ..scores.map(_ => 1fr), 18mm, 21mm),
    align: (column, _) => if column == 0 { left + horizon } else { center + horizon },
    table.header(
      [*Задание*], ..scores.enumerate(start: first).map(((number, _)) => [*#number*]),
      [*Итого*], [*Оценка*],
    ),
    [Максимум], ..scores.map(score => [#score]), [#scores.sum()], table.cell(rowspan: 2)[],
    [Получено], ..scores.map(_ => []), [],
  )
}

#let full-header(variant, title, scores) = {
  grid(
    columns: (1fr, auto),
    align: (left, right),
    text(size: 14pt, weight: "bold")[Основы кибербезопасности],
    text(size: 12pt, weight: "bold")[Вариант #variant],
  )
  v(2pt)
  text(size: 12pt, weight: "bold")[Контрольная работа «#title»]
  v(4pt)
  grid(
    columns: (auto, 1fr, 43mm, 36mm),
    column-gutter: 8pt,
    [Курс: *3*],
    header-field([ФИО:]),
    header-field([Группа:]),
    header-field([Дата:]),
  )
  v(4pt)
  score-grid(scores)
}

#let sheet-header(variant, number: 2) = {
  grid(
    columns: (1fr, 45mm, auto),
    column-gutter: 9pt,
    align: horizon,
    header-field([ФИО:]),
    header-field([Группа:]),
    [*Вариант #variant · лист #number*],
  )
  v(4pt)
}

#let exercise(number, title, score) = block(above: 9pt, below: 4pt, grid(
  columns: (1fr, auto),
  column-gutter: 6pt,
  align: horizon,
  text(size: 12pt, weight: "bold")[#number. #title],
  box(inset: (x: 4pt, y: 1.5pt), radius: 2pt, stroke: 0.45pt + luma(175),
    text(size: 10pt)[#points-label(score)]),
))

#let lines(count, height: 7mm) = {
  for _ in range(count) {
    block(height: height, width: 100%, above: 0pt, below: 0pt,
      align(bottom, line(length: 100%, stroke: 0.45pt + luma(150))))
  }
}

#let answer-box(height) = block(
  height: height,
  width: 100%,
  stroke: 0.45pt + luma(165),
)
