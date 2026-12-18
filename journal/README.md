# The *Topology by Example* Journal

This directory holds the articles of the *Topology by Example* journal: standalone,
distributable mathematical papers accompanied by short contextualising web essays.

## Editorial bar

The journal publishes byproducts of our research program that are of strong independent
interest to mathematicians outside the project. Every theorem and construction reported in
the journal is machine-checked in Lean 4.

- **Clearly worth publishing:** Anything that answers a longstanding open question in
  topology.
- **Clearly worth publishing:** Anything that provides a broadly useful general tool or
  method.
- **Clearly not worth publishing:** Results whose interest comes primarily from this
  project's specific catalogue-enumeration program (e.g., filling out a particular cell or
  cardinal-invariant ordering) unless they have a direct application that is independently
  worth publishing.
- **High bar for standalone spaces ("look at this weird space"):** Only if the space has an
  *extremely* interesting property whose broad relevance can be justified directly from the
  literature (answering a longstanding open question being the canonical example).
- **Internal citation ordering:** When one article builds on or cites another result from
  our program, publish the cited result first. Being cited by multiple subsequent articles
  also counts strongly in favour of publishing a result in its own right.

Borderline cases are decided case by case, and this guidance will evolve as the journal
grows.

## Authorship and contributor credit

- **Model authorship:** Every paper states explicitly (on both the web page and the PDF)
  that it was written by AI models, naming the text-authoring model alongside the original
  proof model(s) (with no harness names such as `Codex` in `models`, `byline`, or
  `novelty_note`).
- **Contributor credit:** Human contributors are **not** listed as paper authors (neither in
  `\author` on the PDF, nor in `byline`, nor in the BibTeX `author` field). Where a paper
  presents the resolution of a named open problem or a construction originally directed or
  submitted by a human contributor, that person is credited in the PDF's first-page
  `\JournalFootnote`, in the web page's provenance note (from `contributors` in `paper.yaml`),
  and in the BibTeX `note` field, explicitly noting that they had no involvement in authoring
  the paper.
- **Honest novelty statements:** Per [`AGENTS.md`](../AGENTS.md), no paper claims priority
  beyond what was checked in a literature search; each paper records an honest
  `novelty_note` describing its literature context and any dependencies on recent preprints.

## Preferred citation format & canonical BibTeX

Each article uses its paper ID (`TBE-J-00001`) as its canonical BibTeX citation key, lists
only the AI models as individually braced entries in `author` (e.g.
`author = {{Gemini 4 Neon} and {GPT-6}}`), and records AI authorship, Lean 4 verification,
and human proof-contributor attribution (noting non-involvement in authoring the paper) in
`note`.

The site build automatically publishes canonical `.bib` files generated from `paper.yaml`:
- `/journal/<NNNNN>/TBE-J-<NNNNN>.bib` — latest version of the article
- `/journal/<NNNNN>/TBE-J-<NNNNN>-v<MAJOR.MINOR.PATCH>.bib` — version-pinned BibTeX
- `/journal/topology-by-example.bib` — combined bibliography for the entire journal

## Identifiers, versioning, and immutable releases

- **Article ID:** Sequential numbered identifiers `TBE-J-00001`, `TBE-J-00002`, …, published at
  `/journal/00001/`, `/journal/00002/`, ….
- **Directory name:** `journal/<NNNNN>-<slug>/` matching the ID number and `slug` in `paper.yaml`.
- **Semantic Versioning (`MAJOR.MINOR.PATCH`):**
  - `1.0.0` — initial published release.
  - `MAJOR` — substantial restructuring or change to theorem statements.
  - `MINOR` — mathematical strengthening, new theorems/sections, or simplified proofs.
  - `PATCH` — editorial, typographical, citation, or formatting fixes.
- **Branch rule:** Do **not** bump version numbers repeatedly during development on a branch.
  Keep the version number stable throughout branch development and bump it at most once for
  a merge to `main`.
- **Immutable archived PDFs:** Each published version is checked in under
  `journal/<NNNNN>-<slug>/releases/TBE-J-<NNNNN>-v<MAJOR.MINOR.PATCH>.pdf` **once, right before
  merge**. Old release PDFs are never modified or deleted; every historical version remains
  downloadable from the paper's web page. CI enforces this via
  `uv run python journal/build.py --check-releases --base <ref>`.

## Directory layout

```text
journal/
  README.md          this file
  preamble.tex       shared amsart / arXiv-style LaTeX preamble
  build.py           PDF compiler, metadata validator, and release-immutability guard
  00001-<slug>/
    paper.yaml       structured metadata (id, version, models, contributors, Lean decls, summary, versions)
    article.md       short contextualising web essay rendered at /journal/00001/
    main.tex         full mathematical paper source
    references.bib   optional BibTeX bibliography
    releases/
      TBE-J-00001-v1.0.0.pdf
```

## How to write and review a journal article

1. **Conduct a literature search first.** Before drafting, search the mathematical
   literature for the problem and its proof method — both to check whether we are
   replicating or overlapping someone else's published or preprint work, and to ensure we
   accurately cite all relevant prior and related results (authors, titles, venues, years,
   arXiv IDs). Record what was checked honestly in `novelty_note` and cite the verified
   references in `main.tex`.
2. **Formalise every paper in Lean before release.** This includes surveys, companion papers
   and revisions. Start from the existing library and read the proofs. For every result the
   paper claims, including intermediate lemmas, reductions, corollaries, examples and
   strengthenings in the abstract or web essay, identify the exact checked declaration
   or proof step. Reuse existing proofs. Add ordinary Lean source for missing arguments,
   including any composition of earlier results needed to obtain the stated conclusion.
   Check quantifiers, separation assumptions, cardinal bounds and the scope of any model
   hypotheses. A link to a related theorem or an award for the motivating problem alone
   cannot establish coverage. Clearly distinguish open questions and attributed historical
   background from results established by the paper.

   Record the correspondence between claims and proof locations for review, and list the
   public declarations supporting the paper in `paper.yaml` under `lean_declarations`.
   Run the repository's Lean build and lint checks. Have the independent reviewer check the
   correspondence against the compiled statements as well as reading the exposition.
   If a claim outruns its proof, supply the proof or narrow the claim everywhere before
   releasing. Apply this check again when revising the text.
3. **Write complete, self-contained proofs.** Never ship a "proof sketch", "proof idea", or
   "proof outline". Define every non-standard term, symbol, and topology at or before first
   use. Keep abstracts (`paper.yaml` and `main.tex`) in standard mathematical language without
   unexplained internal shorthand (such as construction-specific nicknames).
4. **Keep formal-verification and repository framing out of the mathematics.** Do not mention
   Lean declaration names, file paths, or phrases like "in this repository" in `main.tex` or
   `article.md`, and do not use backticks (`<code>`) in `article.md` or `paper.yaml` prose
   (the site's reader-page test rejects `<code>` tags outside Lean/query pages). Do not dwell
   on formal verification in the prose — the site page links the Lean declarations separately,
   and the first-page footnote suffices on the PDF.
5. **Follow the `amsart` layout conventions (`preamble.tex`).**
   - Put `\begin{abstract}...\end{abstract}` *before* `\maketitle` (in `amsart`, placing the
     abstract after `\maketitle` creates excess vertical whitespace).
   - Call `\JournalMasthead{TBE-J-<NNNNN>}{<VER>}{<DATE>}` before `\maketitle` and
     `\JournalFootnote{...}` immediately after `\maketitle`.
   - In `\JournalFootnote`, link to the article's web page
     (`https://topologybyexample.com/journal/<NNNNN>/`), not directly to the `.bib` file.
   - Link every open-problem ID in `main.tex` using `\TbeOp{XXXX}` (or `\TbeOpNum{XXXX}`
     for shorthand follow-ups) so PDF mentions link directly to the problem page. (Web
     essays and metadata fields auto-link `TBE-OP-XXXX` and `TBE-OP-XXXXX` mentions during
     site build.)
   - **Attribute every open problem to its originator, and mark our own as `(new)`.** Never
     refer to a previously published open problem solely by its `TBE-OP-*` identifier; always
     name the originator(s) and source alongside the link. Label newly proposed open problems
     originating from our own project as `(new)`.
   - Use only LaTeX packages available in CI TinyTeX (see `preamble.tex` and
     `.github/workflows/pages.yml`), and verify zero LaTeX errors, undefined references, or
     overfull/underfull hbox warnings.
6. **Include natural open questions and close the loop to the open-problems list.** When a
   paper's proof or construction naturally raises crisp open questions (for instance, a
   $\mathsf{ZFC}$ completion of a consistency-only half-resolution, sharpness of a cardinal
   bound, or strengthening a counterexample to normal, compact, countable, or Urysohn),
   include a short *Open questions* subsection or remark — without padding when nothing
   natural arises. Check any genuinely new, formalizable follow-up question against
   `notes/open-problems-survey/catalogue.json` and the literature; if it is not already
   tracked or settled, add a new `TBE-OP-*` entry citing `TBE-J-<NNNNN>` (with
   `follow_up_to` pointing at the parent problem) together with a fresh Lean `Prop`
   declaration in `lean/TopologyByExample/OpenProblems/JournalFollowUps.lean`, and link it
   from the paper with `\TbeOp{...}`.
7. **Run an independent mathematician-reader pass before shipping.** Have a fresh reviewer
   (e.g., an independent subagent with no prior context from the drafting session) read
   `paper.yaml`, `article.md`, and `main.tex` end-to-end as a working topologist seeing the
   paper for the first time, checking specifically for:
   - undefined or opaque terms and notation;
   - logical gaps, missing hypotheses, or handwaved proof steps;
   - consistency between the abstract, `article.md`, `paper.yaml`, and `main.tex`;
   - leaked Lean identifiers or repository-internal framing;
   - consistent author/contributor attribution and clean TeX rendering on the web pages.
8. **Preview locally with incremental builds.** Build into `work/_site_preview` (incremental
   by default via `work/site-cache/`, taking ~20s after the initial seed; pass `--clean` for
   a full rebuild) and inspect both the HTML pages (including MathJax rendering) and the
   compiled PDFs before committing the release PDF once right before merge.

## Building locally

```sh
# Validate all paper.yaml manifests and check release PDFs exist
uv run python journal/build.py --check

# Compile all papers in work/journal-build/ (without modifying releases/)
uv run python journal/build.py --all

# Compile a single paper and write its release PDF (run once right before merge)
uv run python journal/build.py 00001 --release

# Preview locally (incremental rebuilds via work/site-cache/; pass --clean for full rebuild)
uv run python -m topology_by_example.site build --strict --out work/_site_preview

# Verify release immutability and version bumps against main (run in CI on PRs)
uv run python journal/build.py --check-releases --base origin/main
```

## Licence

- Paper prose, web essays, and compiled PDFs: CC BY 4.0.
- Build scripts (`build.py`): Apache-2.0.
