# cv-builder

An agent skill for building tailored, ATS-friendly CVs as 1-page or 2-page PDFs.

Covers the full workflow: ingest source materials → extract structured profile → analyze job description → generate Markdown CV → export PDF via Pandoc + WeasyPrint.

---

## Install

```bash
npx skills add berkaybuharali/cv-builder
```

Or install globally (available in all projects):

```bash
npx skills add -g berkaybuharali/cv-builder
```

---

## Dependencies

**Pandoc** — install from [pandoc.org/installing](https://pandoc.org/installing.html)

| Platform | Command |
|---|---|
| macOS | `brew install pandoc` |
| Linux (Debian/Ubuntu) | `sudo apt install pandoc` |
| Windows | `winget install --id JohnMacFarlane.Pandoc` |

**WeasyPrint** — `pip install weasyprint` (works on macOS, Linux, Windows)

> WeasyPrint may require additional system libraries on some platforms. See the [WeasyPrint installation guide](https://doc.courtbouillon.org/weasyprint/stable/first_steps.html) if you run into issues.

**Font:** Download [IBM Plex Sans](https://fonts.google.com/specimen/IBM+Plex+Sans) and place the `.ttf` files in `styles/fonts/` within your project:

```
styles/fonts/
  IBMPlexSans-Regular.ttf
  IBMPlexSans-Medium.ttf
  IBMPlexSans-SemiBold.ttf
  IBMPlexSans-Bold.ttf
  IBMPlexSans-Italic.ttf
```

---

## Usage

Invoke the skill in your agent (e.g. `/cv-builder` in Claude Code, or however your agent handles skill invocation).

The agent will scaffold the project structure, ask for your source materials, and guide you through:

1. Extracting a structured profile from your existing CV, LinkedIn export, and notes
2. Analyzing the target job description
3. Generating a tailored CV in Markdown
4. **Waiting for your approval** before building the PDF
5. Exporting a 1-pager, 2-pager, or both

---

## Project Structure

The skill scaffolds this layout in your working directory:

```
sources/
  cv_or_resume.*        # your existing CV (PDF, DOCX, or text)
  linkedin_profile.pdf  # LinkedIn export
  notes.md              # freeform notes — takes priority over all other sources
  job_description.md    # target job description (swap per application)
data/
  profile.json          # canonical structured profile (generated)
  jd_analysis.json      # per-application JD analysis (generated)
styles/
  cv-onepage.css        # sidebar layout for 1-pager
  cv-twopage.css        # single-column layout for 2-pager
  fonts/                # IBM Plex Sans .ttf files
scripts/
  build_onepager.sh
  build_twopager.sh
```

---

## Format

Opinionated defaults — all overridable:

- **Design:** IBM Plex Sans, navy `#1B4F72` accent, clean single or sidebar column
- **Sections:** Value Proposition → Why This Role → Experience → Competency Matrix (Expert / Proficient / Familiar) → Education → Certifications → Languages
- **Why This Role** is the only section that changes per application (≤400 chars)
- **Competency Matrix** uses styled EXPERT / PROFICIENT / FAMILIAR labels
- 1-pager uses a sidebar layout; 2-pager uses full-width single column

---

## Supported Agents

Works with any agent that supports the [Agent Skills](https://agentskills.io) standard, including Claude Code, Cursor, Cline, GitHub Copilot, and Windsurf.

---

## License

MIT
