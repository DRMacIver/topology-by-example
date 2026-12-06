# Transcription conventions (Halbeisen)

For the transcribe, proofread and decoration stages. Paths are relative to `work/halbeisen/` (`HB/`).

**Modes** (chosen per chapter by `scripts/hb_worklist.py transcribe`, see `hb_common.transcribe_mode`):
`light` (chapters 1, 2, 8, 13, 15–19, only classified): transcription only; `full` (the rest up to 14): transcription,
then a proofread that also does the decoration check; `forcing` (chapters 20–29): transcription, proofread, and a
separate decoration pass. A light page that turns out to hold an in-scope item is upgraded by rerunning the
work-list for its pages with `--mode full` (or `forcing`).

## Inputs and output

- Inputs for PDF page `NNN`: the page image `pages/hires/pNNN.png` (300 dpi; **the authority**; read only this
  one image, or `pages/pNNN.png` if it does not exist) and the PDF text layer `pages/pNNN.txt` (use it for the
  prose, never trust it for mathematics). Read the rules, the image and the text in one turn.
- Output: `transcription/pNNN.md`, one file per PDF page (`NNN` = PDF page index; the printed page number for the
  header line is given in the prompt; do not open `pages/page-map.tsv`).
- These files are private working notes for the owner's formalization; they replace the page image, so they must
  be complete and exact. They are never committed.

## Format

- First line: `<!-- pdf page NNN, printed page MM -->`. Drop running heads, printed page numbers and the
  copyright footer of chapter title pages.
- Plain Markdown; all mathematics in LaTeX (`$…$` inline, `$$…$$` display). Rejoin hyphenated line breaks; do not
  otherwise reflow meaning. A sentence cut off at the page end stays cut off.
- Result headers (small capitals in the book) on their own line, in bold, exactly as printed:
  `**Theorem 4.0 (Ramsey's Theorem).**`, `**Proposition 4.1.**`, `**Corollary 4.2 (Finite Ramsey Theorem).**`,
  `**Lemma 14.2 (Δ-System Lemma).**`, `**Fact 9.1.**`, and the unnumbered small-capital headers
  `**Definition of 𝔡.**`, `**Definition.**`, `**Ramsey's Theorem.**` (an unnumbered restatement). Proof starts: `*Proof.*`. The end-of-proof mark ⊣ becomes
  `⊣` on its own at the end of the proof's last line. "Claim n." inside proofs: `*Claim n.*`.
- Small-capital names in running text (Ramsey's Theorem 4.0, Related Result 0) are written in normal case:
  `Ramsey's Theorem 4.0`, `Related Result 0`, `Chapter 6 | Related Result 45`.
- Section headings (unnumbered in this book) as `## <heading>`. The chapter title page: `# Chapter N: <title>`.
  Chapter epigraphs: wrap in `<!-- epigraph -->` … `<!-- /epigraph -->` (keep the text).
- The end-of-chapter parts: `## Notes`, `## Related Results`, `## References`. In the Notes, each run-in heading
  (bold italic) starts a paragraph as `***…***`. Each Related Result starts on its own line as
  `**RR n.** *<title>.*` (the book prints the global number and an italic title; an asterisk after the title marks
  an open problem and is kept: `**RR 7.** *Wieferich primes\*.*`).
- Displayed definitions of axioms or principles (e.g. "MA(κ). If …") stay as an indented block starting with the
  bold name: `**MA(κ).** …`.
- Bold → `**…**` (terms being defined are **bold** in the book); italics → `*…*`. Run-in paragraph headings
  (bold italic, e.g. a heading that starts a paragraph about finite colourings) → `***…***` at the start of the
  paragraph.
- Figures/diagrams: `[figure: <one-line description>]`. Illegible: `[?illegible: best guess]`.
- **Markers** (each on its own line at the end, in this order): `<!-- transcribed -->` (transcriber),
  `<!-- proofread -->` (proofreader), `<!-- decorations checked -->` (proofreader in full mode, decoration checker in
  forcing mode). A page is done for light mode with the first, for full and forcing with the last.
- **"Uncertain" reports** (proofread and decoration passes) list only symbols or words the agent could not read
  with confidence, each with its line and the readings it hesitates between. Not: typeface, a sentence cut off at
  the page end, marker placement, which image was opened, approximate counts, or things checked and found right.
  Appending a marker is not a "correction".

## Mathematics: the text layer loses these; take them from the image

Keep the book's notation exactly; two different notations must never collapse into one.

| Book | LaTeX | Text-layer symptom |
|---|---|---|
| `[S]^n`, `[ω]^ω`, `[S]^{<ω}`, `[a,b]^ω`, `[s,x]^ω` | `[S]^n`, `[\omega]^\omega`, `[S]^{<\omega}` | exponent on the baseline: `[H]2`, `[ω]ω` |
| prefix superscript `^ω ω`, `^ω 2`, `^A B` (set of functions) | `{}^{\omega}\omega`, `{}^{\omega}2`, `{}^{A}B` | `ω ω`, `ω 2` — easily confused with ω·ω or `ω^ω` (the ordinal power) |
| ordinal/cardinal power `ω^ω`, `2^κ`, `ω_ω`, `ω_{ω+5}`, towers `ω^{ω^{ω}}` | `\omega^\omega`, `2^\kappa`, `\omega_\omega` | flattened: `ωω` |
| almost inclusion `⊆*`, `<*`, `≤*`, `≮*`, `=*` | `\subseteq^*`, `<^*`, `\leq^*` | `⊆∗`, star may drift |
| forcing relation `⊩`, satisfaction `⊨` | `\Vdash`, `\models` | **missing entirely** (`p  φ`, `L  GCH`) |
| names with tildes / dots / checks: `ẋ`, `x̃`, `ǧ`, `Ġ` | `\dot{x}`, `\tilde{x}`, `\check{g}`, `\dot{G}` | the accent detaches onto its own line |
| equivalence class `[x]˜`, `[x]_∼` | `[x]_{\sim}` | `[x]˜` |
| bars: `π̄`, `s̄`, `s̄⁺`, closure `\overline{A}` | `\bar{\pi}`, `\bar{s}`, `\bar{s}^{+}` | bar lost |
| `≠`, `∉`, `⊈`, `⋠` | `\neq`, `\notin`, `\nsubseteq` | `6=`, `∈/`, `6⊆` |
| angle brackets `⟨x, y⟩`, `⟨ω⟩^ω`, `⟨H⟩^n` | `\langle x, y\rangle` | `hx, yi`, `hωiω` |
| partition symbols `(ω)^ω`, `((ω))`, `(ω)^{(n)}`, `⊑`, `≼`, `≺`, `⊓`, `⊔` | `(\omega)^\omega`, `(\!(\omega)\!)`, `\sqsubseteq`, `\preccurlyeq`, `\prec`, `\sqcap`, `\sqcup` | `S 4 Y` for `S ≼ Y` |
| big operators with limits `⋃_{n∈ω}`, `⋂`, `∑_{a∈F}`, `∏` | `\bigcup_{n\in\omega}` | operator and limits split across lines |
| sub/superscripts on names: `π^F`, `M_1^F`, `H_a^{S'}`, `S_{i}^{*}`, `x_s`, `F^+`, `x^c` | as printed | exponents dropped or misplaced |
| `Fn(I, J)`, `fin(S)`, `seq(A)`, `seq^{1-1}(A)`, `dom`, `ran`, `cf`, `add`, `cov`, `Min`, `Dom` | `\operatorname{fin}(S)`, … | fine in text, keep as operator names |
| Fraktur cardinals `𝔪, 𝔫` (Ch. 5, 8), `𝔠`, characteristics `𝔭, 𝔟, 𝔡, 𝔥, …` | `\mathfrak{m}`, `\mathfrak{c}`, `\mathfrak{p}` | rendered as plain letters `m`, `c`, `p` |
| script letters `𝓐, 𝓓, 𝓔, 𝓕, 𝓗, 𝓤` | `\mathscr{A}` | plain letters |
| blackboard / bold: `ℝ`, `ℚ`, `ℤ`, `ℙ` (posets), `𝐏` | `\mathbb{R}`, `\mathbb{P}` | plain letters |
| `ω̇ = ω \ {0}` (dotted omega), `ẋ` | `\dot{\omega}` | dot lost |

Cardinal characteristics are printed in Fraktur in the book (`𝔭 𝔱 𝔥 𝔰 𝔯 𝔞 𝔲 𝔦 𝔟 𝔡`, `par`, `hom`): use
`\mathfrak{p}` etc. so that `p` (a condition) and `𝔭` (the cardinal) stay distinct.

## Decoration check (in the proofread in full mode; a third stage in forcing mode)

The decoration checker looks at the image again for every item of the table above that occurs on the page —
especially `⊩`/`⊨`, dots/tildes/checks on names, bars, stars on `⊆*`/`<*`, Fraktur vs plain letters, prefix
superscripts `{}^{\omega}\omega` vs powers `\omega^\omega`, and exponents of `[·]^n` — and fixes the file. It
changes nothing else. When done, it appends the line `<!-- decorations checked -->` as the file's last line.
The proofreader appends `<!-- proofread -->` likewise (before the decoration marker); in full mode it does the
decoration check itself and appends both markers.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
