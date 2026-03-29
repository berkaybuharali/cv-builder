# CSS Reference

Accent color throughout: `#1B4F72` (deep navy)
Font: IBM Plex Sans (fallback: Inter, sans-serif)

---

## `styles/cv-onepage.css` — Sidebar layout, 1 A4 page

```css
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Regular.ttf'); font-weight: 400; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Medium.ttf'); font-weight: 500; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-SemiBold.ttf'); font-weight: 600; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Bold.ttf'); font-weight: 700; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Italic.ttf'); font-weight: 400; font-style: italic; }

@page { size: A4; margin: 6mm 8mm 6mm 8mm; }
* { margin: 0; padding: 0; box-sizing: border-box; }

body { font-family: 'IBM Plex Sans', sans-serif; font-size: 8.5pt; line-height: 1.3; color: #222; }

header#title-block-header { display: none; }

h1 { font-size: 20pt; font-weight: 700; color: #1B4F72; margin: 0 0 2pt 0; line-height: 1.1; }
h1 + p { margin-bottom: 2pt; }
h1 + p strong { font-size: 11pt; color: #1B4F72; font-weight: 500; }
h1 + p + p { font-size: 7.5pt; color: #555; padding-bottom: 6pt; border-bottom: 1.5pt solid #1B4F72; margin-bottom: 8pt; }

/* Sidebar */
.sidebar { float: left; width: 27%; padding-right: 10pt; font-size: 8pt; line-height: 1.25; }
.main { margin-left: 28%; }

.sidebar h2 { font-size: 7pt; font-weight: 700; letter-spacing: 1.2px; text-transform: uppercase;
  color: #1B4F72; border-bottom: 0.5pt solid #1B4F72; padding-bottom: 2pt; margin-top: 6pt; margin-bottom: 2pt; }
.sidebar h2:first-child { margin-top: 0; }
.sidebar strong { display: block; font-size: 6.5pt; text-transform: uppercase; letter-spacing: 0.6px;
  color: #1B4F72; font-weight: 600; margin-top: 3pt; margin-bottom: 0.5pt; }
.sidebar p { font-size: 8pt; line-height: 1.25; color: #333; margin-bottom: 1pt; }
.sidebar ul { list-style: none; padding: 0; margin: 0 0 1pt 0; }
.sidebar li { font-size: 8pt; line-height: 1.25; margin-bottom: 1pt; color: #333; }

/* Competency matrix — stacked in sidebar */
.sidebar .matrix-row { margin-bottom: 3pt; }
.sidebar .matrix-label { display: inline-block; font-size: 6pt; font-weight: 700; letter-spacing: 1px;
  text-transform: uppercase; color: #fff; background: #1B4F72;
  padding: 1pt 5pt; border-radius: 2pt; margin-bottom: 1pt; }
.sidebar .matrix-label p { margin: 0; color: #fff; font-size: 6pt; }
.sidebar .matrix-items { font-size: 7.5pt; color: #333; line-height: 1.25; }
.sidebar .matrix-items p { margin: 0; font-size: 7.5pt; }

/* Main column */
.main h2 { font-size: 7.5pt; font-weight: 700; letter-spacing: 1.2px; text-transform: uppercase;
  color: #1B4F72; border-bottom: 0.5pt solid #1B4F72; padding-bottom: 2pt; margin-top: 5pt; margin-bottom: 3pt; }
.main h2:first-child { margin-top: 0; }
.main > p { margin-bottom: 3pt; font-size: 8.5pt; line-height: 1.35; }
.main > ul { margin: 1pt 0 2pt 0; padding-left: 10pt; }
.main > ul > li { font-size: 8pt; line-height: 1.25; margin-bottom: 0.5pt; }
.main h3 { font-size: 8pt; font-weight: 600; color: #222; margin-top: 3pt; margin-bottom: 0.5pt; }
.main h3 + p em, .main h3 + p { font-size: 8pt; color: #555; font-style: italic; }
.main em { font-size: 8pt; }
.main ul { margin: 0.5pt 0 1pt 0; padding-left: 10pt; }
.main li { margin-bottom: 0pt; font-size: 8pt; line-height: 1.25; }
.main p strong { font-size: 7.5pt; color: #1B4F72; display: inline; text-transform: none; letter-spacing: normal; }

/* Why This Role box */
.why-this-role { background: #F0F5F8; border-left: 2pt solid #1B4F72;
  padding: 3pt 5pt; margin: 3pt 0; font-size: 8pt; line-height: 1.3; }
.why-this-role p { font-size: 8pt; margin: 0; }
.why-this-role strong { display: block; font-size: 7pt; text-transform: uppercase;
  letter-spacing: 1px; margin-bottom: 2pt; color: #1B4F72; }

/* Perplexity box */
.perplexity-box { background: #F4F6F7; border: 0.5pt solid #1B4F72;
  border-radius: 3pt; padding: 4pt 6pt; margin-top: 4pt; }
.perplexity-box > p:first-child { font-size: 6.5pt; font-weight: 600; letter-spacing: 0.8px;
  text-transform: uppercase; color: #1B4F72; font-style: normal; margin-bottom: 3pt; }

blockquote { margin: 0; padding: 0; border: none; font-style: italic; font-size: 8pt; line-height: 1.3; color: #333; }
blockquote p { margin: 0; font-style: italic; font-size: 8pt; }

a { color: #1B4F72; text-decoration: none; }
```

---

## `styles/cv-twopage.css` — Single column, 2 A4 pages

```css
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Regular.ttf') format('truetype'); font-weight: 400; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Medium.ttf') format('truetype'); font-weight: 500; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-SemiBold.ttf') format('truetype'); font-weight: 600; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Bold.ttf') format('truetype'); font-weight: 700; }
@font-face { font-family: 'IBM Plex Sans'; src: url('fonts/IBMPlexSans-Italic.ttf') format('truetype'); font-weight: 400; font-style: italic; }

@page { size: A4; margin: 9mm 13mm 9mm 13mm; }
* { margin: 0; padding: 0; box-sizing: border-box; }

body { font-family: 'IBM Plex Sans', sans-serif; font-size: 9.5pt; line-height: 1.32; color: #222; }

header#title-block-header { display: none; }

h1 { font-size: 20pt; font-weight: 700; color: #1B4F72; margin: 0 0 1pt 0; line-height: 1.1; }
h1 + p strong { font-size: 11pt; color: #1B4F72; font-weight: 500; }
h1 + p { margin-bottom: 1pt; }
h1 + p + p { font-size: 8.5pt; color: #555; margin-bottom: 2pt; padding-bottom: 6pt; border-bottom: 1.5pt solid #1B4F72; }

h2 { font-size: 8.5pt; font-weight: 700; letter-spacing: 1.5px; text-transform: uppercase;
  color: #1B4F72; border-bottom: 0.5pt solid #1B4F72; padding-bottom: 3pt; margin-top: 8pt; margin-bottom: 3pt; }
h3 { font-size: 9.5pt; font-weight: 600; color: #222; margin-top: 6pt; margin-bottom: 2pt; break-after: avoid; }

ul { margin: 2pt 0 3pt 0; padding-left: 14pt; }
li { margin-bottom: 1.5pt; line-height: 1.35; }

h3 + p em, h3 + p { font-size: 9pt; color: #555; }
em { font-size: 9.5pt; }
p strong { color: #1B4F72; }

/* Competency matrix — flex row */
.competency-matrix { margin: 2pt 0; }
.matrix-row { display: flex; align-items: baseline; margin-bottom: 2pt;
  padding: 2pt 0; border-bottom: 0.5pt solid #E8E8E8; }
.matrix-row:last-child { border-bottom: none; }
.matrix-label { font-size: 7.5pt; font-weight: 700; letter-spacing: 1.2px; text-transform: uppercase;
  color: #fff; background: #1B4F72; padding: 1.5pt 6pt; border-radius: 2pt;
  min-width: 70pt; text-align: center; margin-right: 8pt; flex-shrink: 0; }
.matrix-label p { margin: 0; color: #fff; }
.matrix-items { font-size: 9.5pt; color: #333; line-height: 1.4; flex: 1; }
.matrix-items p { margin: 0; }

/* Why This Role box */
.why-this-role { background: #F0F5F8; border-left: 2.5pt solid #1B4F72;
  padding: 4pt 7pt; margin: 3pt 0 4pt 0; font-size: 9.5pt; line-height: 1.35; }
.why-this-role p { font-size: 9.5pt; margin: 0; }
.why-this-role strong { display: block; font-size: 7.5pt; text-transform: uppercase;
  letter-spacing: 1.2px; margin-bottom: 2pt; color: #1B4F72; }

blockquote { background: #F4F6F7; border: 0.5pt solid #1B4F72; border-radius: 4pt;
  padding: 7pt 10pt; font-style: italic; font-size: 9.5pt; line-height: 1.35; margin: 5pt 0; }
blockquote p { margin: 0; }

.page-break-before { break-before: page; }

a { color: #1B4F72; text-decoration: none; }
```

---

## Page-fit troubleshooting

**Over by a page:** Reduce `margin-top` on h2/h3 and `margin-bottom` on li before touching font size.
**Under (too much space):** Increase `margin-top` on h2/h3 and `line-height` on body/li.
**Hard floors:** 8.5pt for 1-pager, 9pt for 2-pager.
