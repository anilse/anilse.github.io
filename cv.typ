// Anıl Sezgin — CV
// Data loaded from data.json — single source of truth
// Compiled with: typst compile cv.typ Anil_Sezgin_CV.pdf
//           or:  typst compile cv.typ Anil_Sezgin_CV_Photo.pdf --input photo=true

#let data = json("data.json")
#let with-photo = sys.inputs.at("photo", default: "false") == "true"

#set page(margin: (x: 1.2cm, top: 0.85cm, bottom: 0.4cm))
#set text(font: ("Segoe UI", "Carlito", "Liberation Sans", "DejaVu Sans"), size: 8.2pt, fill: rgb("#444444"))
#set par(justify: true, leading: 0.35em)

// Colors
#let accent = rgb("#1a5c2a")
#let light-gray = rgb("#888888")

// Helpers
#let section(title) = {
  v(3pt)
  text(9.8pt, weight: "bold", fill: accent, upper(title))
  v(-5pt)
  line(length: 100%, stroke: 1.2pt + accent)
  v(1.5pt)
}

#let entry(title, subtitle, date, location) = {
  grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    row-gutter: 3pt,
    text(weight: "bold", size: 8.8pt, title),
    align(right, text(size: 7.8pt, fill: light-gray, date)),
    text(fill: accent, size: 8.2pt, weight: "medium", subtitle),
    align(right, text(size: 7.8pt, fill: light-gray, location)),
  )
}

#let tag(body) = {
  box(
    fill: rgb("#e8f0e8"),
    radius: 3pt,
    inset: (x: 5pt, y: 2.5pt),
    text(size: 7.5pt, weight: "medium", fill: accent, body)
  )
}

#let divider() = {
  v(0.5pt)
  line(length: 100%, stroke: 0.4pt + rgb("#dddddd"))
  v(0.5pt)
}

#let items(..args) = {
  list(
    indent: 6pt, body-indent: 4pt, spacing: 2.3pt,
    marker: text(fill: accent, size: 7pt, "›"),
    ..args,
  )
}

// ── HEADER ──
#let header-content(centered) = {
  let al = if centered { center } else { left }
  align(al)[
    #text(22pt, weight: "bold", fill: rgb("#1a1a1a"))[#data.nameUpper]
    #v(-5pt)
    #text(10pt, fill: accent, weight: "medium")[#data.title]
    #v(1pt)
    #text(8pt, fill: light-gray)[
      #link("mailto:" + data.contact.email)[#data.contact.email] #if data.contact.phone != "" { [#h(4pt)·#h(4pt) #data.contact.phone] } #h(4pt)·#h(4pt) #link(data.siteUrl)[anilsezgin.dev] #h(4pt)·#h(4pt) #link(data.contact.linkedin)[linkedin.com/in/#data.contact.linkedinHandle] #h(4pt)·#h(4pt) #data.contact.location
    ]
  ]
}

#if with-photo {
  grid(
    columns: (auto, 1fr),
    column-gutter: 14pt,
    align(horizon,
      image("cv_photo_clean.jpg", width: 66pt, height: 66pt),
    ),
    align(horizon, header-content(true)),
  )
} else {
  header-content(true)
}
#v(3pt)
#line(length: 100%, stroke: 0.5pt + rgb("#cccccc"))
#v(1.5pt)

// ── LEFT + RIGHT COLUMNS ──
#let right-col-width = 35%
#let gutter = 12pt

// Place the right column
#place(right, dx: 0pt, dy: 0pt,
  block(width: right-col-width)[
    #section("Education")
    #for (i, edu) in data.education.enumerate() {
      if i > 0 { divider() }
      entry(edu.degree, edu.school, edu.start + " — " + edu.end, "")
      v(2pt)
    }

    #section("Areas of Expertise")
    #for (i, skill) in data.skills.expertise.enumerate() {
      if i > 0 { h(2pt) }
      tag(skill)
    }

    #section("Programming")
    #for (i, lang) in data.skills.programming.enumerate() {
      if i > 0 { h(2pt) }
      tag(lang)
    }

    #section("Tools & Platforms")
    #for (i, tool) in data.skills.tools.enumerate() {
      if i > 0 { h(2pt) }
      tag(tool)
    }

    #section("Languages")
    #for (i, lang) in data.skills.languages.enumerate() {
      if i > 0 { h(2pt) }
      tag(lang.name + " — " + lang.level)
    }

    #section("Honors")
    #for honor in data.honors {
      grid(
        columns: (1fr, auto),
        column-gutter: 8pt,
        row-gutter: 4pt,
        text(weight: "bold", size: 9pt, honor.title),
        align(right, text(size: 8pt, fill: light-gray, honor.year)),
        text(fill: accent, size: 8.5pt, weight: "medium", honor.subtitle),
      )
      v(2pt)
    }

    #section("Projects")
    #let groups = data.projectGroups
    #for (i, group) in groups.enumerate() {
      if i > 0 { v(2pt) }
      let items = data.projects.filter(p => p.group == group)
      let names = items.map(p => p.name).join(" / ")
      text(weight: "bold", size: 8pt)[#names]
      linebreak()
      text(size: 7pt, fill: light-gray)[#group]
      v(2pt)
    }

    #if "aospContributions" in data and data.aospContributions.len() > 0 [
      #set par(justify: false)
      #section("Merged in AOSP")
      #for (i, c) in data.aospContributions.enumerate() {
        if i > 0 { v(2pt) }
        link(c.url)[#text(weight: "medium", size: 7.5pt)[#c.title]]
        linebreak()
        text(size: 6.8pt, fill: light-gray)[#c.repo · CL #c.cl]
        v(1.5pt)
      }
    ]
  ]
)

// Left column
#block(width: 100% - right-col-width - gutter)[
  #section("Summary")
  #data.summary

  #section("Experience")

  #for (i, exp) in data.experience.enumerate() {
    if i > 0 { divider() }
    let date = if exp.end == exp.start { exp.start } else { exp.start + " — " + exp.end }
    entry(exp.role, exp.company + " — " + exp.department, date, exp.location)
    if "roles" in exp {
      v(3pt)
      for r in exp.roles {
        text(size: 7pt, fill: rgb("#555555"))[▸ #r.title #h(4pt) #text(fill: rgb("#888888"))[#r.period]]
        linebreak()
      }
      v(2pt)
    }
    items(..exp.items.map(item => [#item]))
  }
]
