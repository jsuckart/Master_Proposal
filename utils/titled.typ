// Blank line before a paragraph, which then starts without indentation.
#let blank-line = { parbreak(); block(height: 0pt, above: 2.7em, below: 0pt, sticky: true) }

// Bold paragraph title without indentation and with a blank line before it.
#let titled(title) = { blank-line; [*#title*] }
