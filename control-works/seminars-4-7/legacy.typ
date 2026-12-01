#import "../common/components.typ": fields, listed-fields, question, ruled, task
#import "../common/styles.typ": item-spacing
#import "format.typ": score-grid, sheet-header

#let legacy-section(variant, previous, first: 10) = {
  // Тела выпущенных вариантов подключаются из их исходников, без служебной шапки и поля дополнительных записей.
  let source = if previous == 5 {
    read("../para-4/variant-5.typ")
  } else {
    read("../para-4/variant-6.typ")
  }
  let rows = source.split("\n")
  let prefix = "#let scores = "
  let score-line = rows.find(line => line.starts-with(prefix))
  let start = rows.position(line => line.starts-with("#header("))
  let end = rows.position(line => line == "#response-notes()")
  assert(score-line != none and start != none and end != none and start < end,
    message: "Не найдены границы печатных заданий предыдущего варианта.")
  let scores = eval(score-line.slice(prefix.len()))
  let scope = (scores: scores, task: task, question: question, fields: fields,
    listed-fields: listed-fields, ruled: ruled, item-spacing: item-spacing)

  let body = rows.slice(start + 1, end).join("\n").replace(
    regex("(?m)^#task\\[Задание ([0-9]+)"),
    heading => "#task[Задание " + str(first - 1 + int(heading.captures.first())),
  )
  sheet-header(variant, number: 3)
  score-grid(scores.map(parts => parts.sum()), first: first)
  eval(body, mode: "markup", scope: scope)
}
