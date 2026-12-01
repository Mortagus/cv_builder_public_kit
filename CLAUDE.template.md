# CV project

<!-- Template from cv-kit. Copy as CLAUDE.md (Claude Code) or AGENTS.md (Codex).
     You do not need to fill it in by hand: on the first run, the agent asks the
     questions and fills the "Profile" section itself. -->

## Goal

Build the user's CV from a fact base. Content is separated from layout: `base/` holds
the facts (Markdown), each file in `rendercv/*.yaml` is one CV variant (usually one per
job posting), rendered to PDF with RenderCV.

## Profile

<!-- Filled by the agent on the first run. -->
- Name: [NOT SET]
- Language for the conversation: [NOT SET]
- Default CV language: [NOT SET]
- Region / job market: [NOT SET]
- Target job(s): [NOT SET]
- Photo and personal details (birth date, nationality, marital status): [NOT SET]
- Agent tools available: [NOT SET] (can it read PDFs, browse the web?)

## First run

If the Profile section still contains `[NOT SET]`:

1. Run `./scripts/verifier_dependances.sh`. If a required dependency is missing,
   install it with the command given in `DEPENDANCES.md`, after the user confirms.
   Never install anything that is not listed there, never use `sudo` (ask the user to
   run such a command) or `pip install --user`.
2. Check that rendering works: `cd rendercv && rendercv render exemple_cv.yaml`, then
   look at the generated PNG. The first render needs internet access (Typst downloads
   the icon package once).
3. Ask the Profile questions (all at once, short) and fill the Profile section.
4. Ask what the user already has (old CV, LinkedIn export, diplomas, job postings) and
   suggest putting the files in `docs/` (proofs, old CV) and `offres/` (job postings).
5. Propose the next step of the workflow below.

## Workflow

Each step has a ready-made prompt in `prompts/`. When the user asks for a step (or just
"help me with my CV"), read the matching prompt file and follow it.

| Step | What | Prompt |
|---|---|---|
| 1 | Fill `base/` from existing documents (old CV, LinkedIn) | `prompts/01_extraire_ancien_cv.md` |
| 2 | Complete `base/` by interviewing the user (see "Interviewing" below) | none, follow the rules below |
| 3 | User sets the skill levels in `base/competences/matrice.md` | none: propose, never decide |
| 4 | (Optional) Evaluate a positioning against the market | `prompts/03_se_situer_sur_le_marche.md` |
| 5 | Build a CV variant for a job posting, render it, check it | `prompts/02_adapter_a_une_offre.md` |
| 6 | (Optional) Critique with `/hiring-panel`, then check its output against `base/` | end of `prompts/02_adapter_a_une_offre.md` |

Without a real job posting, build a general variant in step 5, but say that a variant
tailored to a posting will be stronger.

## Interviewing the user

- Ask 3 to 5 questions at a time, grouped by file, most important first: dates and
  official titles, what the user did personally (not the team), context (team size,
  client, constraints), results.
- Accept "I don't know" and keep `[ADD: ...]`. Suggest where to find the answer
  (contract, payslip, official career history, old emails).
- Write the answers into the files as you go, then show what changed.
- Skills: ask how the user used each technology, then propose a level with the
  reasoning; the user decides. Exposure years are not mastery years.

## Rules

- **Never invent** employers, titles, dates, numbers, results or skills. Use only what
  is in `base/`. If something is missing, write `[ADD: ...]` and ask. Label any
  assumption "assumed".
- Every line of a CV must be traceable to a file in `base/`. When you build or improve
  a CV (including `/hiring-panel` output), check each claim against `base/` and flag
  anything that is not there.
- `base/competences/matrice.md` is the honest reference for skill levels. Do not raise
  a level or a number of years to fit a job posting; report the gap instead.
- Training projects and AI-assisted projects: present them as such. Do not use them as
  proof of hands-on mastery unless the matrix says so.
- Personal details (birth date, marital status, nationality, photo, driving licence):
  follow the Profile section; default OFF.
- **National register number** or any ID number: never copy it into any file, never
  send a document containing it to an online service. Warn the user before a commit
  that includes such a document (`docs/` is git-ignored for that reason).
- Ask before: installing something (see `DEPENDANCES.md`), deleting files, `git push`,
  or anything that leaves the machine. If the project is versioned, the repository
  must be private.
- ATS-friendly CV: real text, one reading column, standard section titles, explicit
  dates.

## RenderCV notes

- Render: `cd rendercv && rendercv render <file>.yaml`. Output in
  `rendercv/rendercv_output/` (PDF, one PNG per page, Markdown, HTML).
- **After each render, look at the PNG pages** to check layout: page count, empty space,
  a section stranded at the top of a page, overflowing header.
- Start a variant by copying `rendercv/exemple_cv.yaml`. Its first line points to the
  RenderCV 2.8 JSON schema: use it to check field names. Entry types: `company/position`
  (experience), `institution/area/degree` (education), `label/details` (skills, one
  line each), plain strings (summary). Dates `YYYY-MM`, `end_date: present`.
  `**bold**` and `*italic*` work in text.
- Theme `bandeau` (`rendercv/bandeau/`) is custom, without `__init__.py`: RenderCV
  **ignores `design:` settings** (margins, colors, header). Change the theme files
  instead: colors and margins at the top of `Preamble.j2.typ`, header band height in
  `header-band` (4 cm, increase it if contact lines are added).
- Phone and links go in `custom_connections` (the built-in `phone` field prints a
  national format). RenderCV refuses `tel:` links: leave `url:` empty.
- `locale: language: french` (or `english`...) translates month names and dates.

## Decisions

<!-- Short log of what the user decided, so the agent does not ask again. Example:
- 2026-12-01: project X left off the CV (training project, too small).
-->

## Open questions

<!-- Facts still missing, decisions to take. -->
