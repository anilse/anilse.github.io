// Anıl Sezgin — CV
// Data loaded from data.json — single source of truth
// Compiled with: typst compile cv.typ Anil_Sezgin_CV.pdf
//           or:  typst compile cv.typ Anil_Sezgin_CV_Photo.pdf --input photo=true

#let data = json("data.json")
#let with-photo = sys.inputs.at("photo", default: "false") == "true"

#set page(margin: (x: 1.2cm, top: 0.9cm, bottom: 0.55cm))
#set text(font: ("Segoe UI", "Carlito", "Liberation Sans", "DejaVu Sans"), size: 8.2pt, fill: rgb("#444444"))
#set par(justify: false, leading: 0.45em)

// Colors
#let accent = rgb("#1b365d")
#let accent-light = rgb("#e8eef6")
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
    fill: accent-light,
    radius: 3pt,
    inset: (x: 5pt, y: 2.5pt),
    text(size: 7.5pt, weight: "medium", fill: accent, body)
  )
}

#let tags(list-items) = {
  set par(justify: false, leading: 0.65em)
  for (i, item) in list-items.enumerate() {
    if i > 0 { h(2.5pt, weak: true) }
    tag(item)
  }
}

#let divider() = {
  v(2pt)
  line(length: 100%, stroke: 0.4pt + rgb("#dddddd"))
  v(2pt)
}

#let items(..args) = {
  set text(size: 7.7pt, fill: rgb("#3a3a3a"))
  set par(justify: false, leading: 0.48em)
  v(2pt)
  list(
    indent: 6pt, body-indent: 4.5pt, spacing: 3.2pt,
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
      image("cv_photo_clean.jpg", width: 60pt, height: 60pt),
    ),
    align(horizon, header-content(false)),
  )
} else {
  header-content(true)
}
#v(3pt)
#line(length: 100%, stroke: 0.5pt + rgb("#cccccc"))
#v(1.5pt)

// ── LEFT + RIGHT COLUMNS ──
#let left-col = [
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

#let right-col = [
  #section("Education")
  #for (i, edu) in data.education.enumerate() {
    if i > 0 { divider() }
    entry(edu.degree, edu.school, edu.start + " — " + edu.end, "")
    v(2pt)
  }

  #section("Areas of Expertise")
  #tags(data.skills.expertise)

  #section("Programming")
  #tags(data.skills.programming)

  #section("Tools & Platforms")
  #tags(data.skills.tools)

  #section("Languages")
  #tags(data.skills.languages.map(lang => lang.name + " — " + lang.level))

  #section("Honors")
  #for honor in data.honors {
    entry(honor.title, honor.subtitle, honor.year, "")
    v(2pt)
  }

  #section("Projects")
  #let groups = data.projectGroups
  #for (i, group) in groups.enumerate() {
    if i > 0 { v(2pt) }
    let items = data.projects.filter(p => p.group == group)
    let names = items.map(p => p.name).join(" / ")
    text(weight: "bold", size: 7.8pt)[#names]
    linebreak()
    text(size: 7pt, fill: light-gray)[#group]
    v(2pt)
  }

  #if "aospContributions" in data and data.aospContributions.len() > 0 [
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

#grid(
  columns: (1fr, 35%),
  column-gutter: 14pt,
  left-col,
  right-col,
)
