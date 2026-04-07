#let qmdtemplate(
  title: "Statistics Homework",
  author: "Your Name",
  date: datetime.today().display(),
  body
) = {
  // 1. Page & Font Setup
  set page(
    paper: "us-letter",
    margin: (x: 1in, y: 1in),
    numbering: "1 / 1",
  )
  set text(font: "Linux Libertine", size: 11pt)
  
  // 2. Title Block
  align(center)[
    #block(inset: 2em)[
      #text(weight: "bold", size: 1.5em)[#title] \
      #v(0.5em)
      #author \
      #date
    ]
  ]

  // 3. Heading Styling
  show heading: it => {
    set text(blue.darken(20%))
    block(it)
    v(0.5em)
  }

  // 4. Raw Block Styling (For the R Code and Output)
  show raw.where(block: true): it => {
    block(
      width: 100%,
      fill: luma(248),
      inset: 10pt,
      radius: 4pt,
      stroke: 0.5pt + luma(200),
      it
    )
  }

  // 5. Math Styling
  set math.equation(numbering: "(1)")

  body
}