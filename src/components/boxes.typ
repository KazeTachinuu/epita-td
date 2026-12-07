// BOXES - Semantic content boxes
//
// Provides styled boxes for different content types.
// All boxes support customization via optional parameters.
//
// CUSTOMIZATION OPTIONS (all boxes support these):
// - title:     Override the box title
// - icon:      Override the icon (set to `none` to hide)
// - color:     Override the box color
// - breakable: Allow page breaks inside the box
//

#import "../colors.typ": colors, box-colors
#import "../config.typ": icons, preset-for, question-format, format-question-num

// QUESTION COUNTER

/// Counter for auto-numbered questions.
/// Use `reset-questions()` to reset or set to a specific value.
#let question-counter = counter("question")

/// Reset the question counter to a specific value.
/// The next `#question` will be numbered `value + 1`.
///
/// ```example
/// #reset-questions(0)
/// #question[This will be Question 1]
///
/// #reset-questions(9)
/// #question[This will be Question 10]
/// ```
///
/// - value (int): The value to set the counter to.
#let reset-questions(value) = {
  question-counter.update(value)
}

// CORE BOX BUILDER

/// Internal function to create styled boxes.
/// All public box functions use this as their base.
///
/// - color (color): The accent color for the box.
/// - title (content, none): Title shown in the header bar.
/// - icon (content, none): Icon shown before the title.
/// - breakable (bool): Whether the box can break across pages.
/// - body (content): The box content.
/// -> content
#let styled-box(
  color: colors.question,
  title: none,
  icon: none,
  breakable: false,
  body,
) = {
  let scheme = box-colors(color)

  block(
    width: 100%,
    above: 0.6em,
    below: 0.6em,
    breakable: breakable,
    stroke: (paint: scheme.border, thickness: 0.8pt),
    radius: 3pt,
    clip: true,
    grid(
      columns: (100%,),
      rows: auto,
      gutter: 0pt,
      // Title bar
      if title != none {
        block(
          width: 100%,
          fill: scheme.title-bg,
          inset: (x: 10pt, y: 6pt),
          below: 0pt,
          {
            set text(weight: "bold", size: 0.95em)
            if icon != none { [#icon ] }
            title
          }
        )
      },
      // Content
      block(
        width: 100%,
        fill: scheme.bg,
        inset: 10pt,
        above: 0pt,
        body
      )
    )
  )
}

// QUESTION BOXES

/// Auto-numbered question box.
/// Each call increments the question counter.
///
/// ```example
/// #question[What is Typst?]
/// #question[How does it compare to LaTeX?]
/// ```
///
/// - title (auto, content): Override the title. Use `auto` for numbered title.
/// - icon (auto, content, none): Override the icon. Use `none` to hide.
/// - color (color): Override the box color.
/// - format (str): Question number format string with `{num}` placeholder.
/// - breakable (bool): Allow page breaks inside the box.
/// - body (content): The question content.
/// -> content
#let question(
  title: auto,
  icon: auto,
  color: colors.question,
  format: question-format,
  breakable: false,
  body,
) = {
  question-counter.step()
  context {
    let num = question-counter.get().first()
    let actual-title = if title == auto {
      format-question-num(num, format: format)
    } else { title }
    let actual-icon = if icon == auto { icons.question } else { icon }

    styled-box(
      color: color,
      title: actual-title,
      icon: actual-icon,
      breakable: breakable,
      body
    )
  }
}

/// Question box with explicit number.
/// Does not affect the auto-numbering counter.
///
/// ```example
/// #question-num(42)[The answer to everything]
/// #question-num(1, format: "Ex. {num}")[Exercise format]
/// ```
///
/// - num (int): The question number to display.
/// - title (auto, content): Override entire title (ignores `num` if set).
/// - icon (auto, content, none): Override the icon.
/// - color (color): Override the box color.
/// - format (str): Question number format string.
/// - breakable (bool): Allow page breaks inside the box.
/// - body (content): The question content.
/// -> content
#let question-num(
  num,
  title: auto,
  icon: auto,
  color: colors.question,
  format: question-format,
  breakable: false,
  body,
) = {
  let actual-title = if title == auto {
    format-question-num(num, format: format)
  } else { title }
  let actual-icon = if icon == auto { icons.question } else { icon }

  styled-box(
    color: color,
    title: actual-title,
    icon: actual-icon,
    breakable: breakable,
    body
  )
}

// PRESET BOXES

/// Build a titled box whose default title and icon come from `config.typ`.
/// The default title follows the document language.
/// Every preset accepts `title`, `icon`, `color` and `breakable` overrides.
///
/// - kind (str): Key into the `titles` and `icons` dictionaries.
/// - default-color (color): Accent color used when `color` is not given.
/// -> function
#let preset-box(kind, default-color) = (
  title: auto,
  icon: auto,
  color: default-color,
  breakable: false,
  body,
) => context styled-box(
  color: color,
  title: if title == auto { preset-for(text.lang).titles.at(kind) } else { title },
  icon: if icon == auto { icons.at(kind) } else { icon },
  breakable: breakable,
  body,
)

/// Response/answer box.
#let response = preset-box("response", colors.response)

/// Terminal/command box for shell commands or code snippets.
#let cmd = preset-box("command", colors.command)

/// Important/warning notice the reader must not miss.
#let important = preset-box("important", colors.warning)

/// Tip/hint box.
#let tip = preset-box("tip", colors.response)

/// Neutral supplementary information.
#let info = preset-box("info", colors.metadata)

/// Prerequisites/requirements box.
#let requirement = preset-box("requirement", colors.requirement)

/// Result/output box.
#let result = preset-box("result", colors.response)

/// Scope/boundaries box.
#let scope = preset-box("scope", colors.scope)

/// Example/demonstration box.
#let example = preset-box("example", colors.timeline)

// UNTITLED AND CUSTOM BOXES

/// Fully custom box: pass any `title`, `icon` and `color`.
///
/// ```example
/// #custom-box(title: "Note", icon: sym.note, color: colors.metadata)[
///   A custom note box.
/// ]
/// ```
#let custom-box = styled-box

/// Simple colored box without header.
#let colorbox = styled-box

/// Response box without title bar, for brief answers.
#let response-inline = styled-box.with(color: colors.response)

// FRENCH ALIASES

/// Alias for `question`.
#let que = question

/// Alias for `response`.
#let res = response

/// Alias for `response` (French spelling).
#let reponse = response

/// Alias for `cmd`.
#let commande = cmd

/// Alias for `tip`.
#let astuce = tip

/// Alias for `requirement`.
#let prerequis = requirement

/// Alias for `result`.
#let resultat = result

/// Alias for `scope`.
#let perimetre = scope

/// Alias for `example`.
#let exemple = example
