# Topology by Example: guide for agents

This is the guide for any AI agent (or person) working in this repository. It holds what every session must know;
the detail is in the reference documents listed at the end, under `docs/agents/`. **After this file, read
[`notes/ROADMAP.md`](notes/ROADMAP.md)**: the state of the project and every outstanding plan. Tool-specific
additions live in their own files (`CLAUDE.md` for Claude Code, which imports this one).

## Aim

A formalized, modernized and expanded version of Steen & Seebach's
*Counterexamples in Topology*, for eventual online publication. The goal is a
"complete theory" of topology over a set of binary properties: for every
partial true/false assignment to those properties, either an example space
realising it or a proof that none exists. Later, the same for cardinal
invariants (each invariant a gives the property "a is countable"; each pair
a, b gives the properties a<b, a=b, a>b).

The real product is two bodies of knowledge: studies of individual spaces (which properties hold, with proofs) and
theorems relating properties (each with the set-theoretic axioms it needs). The space × property grid is an index
derived from them (`docs/agents/design.md`).

## Hard rules

- **References.** The policy below; never put the local file names of the reference copies in a tracked file.
- **Sources are claims with provenance, not facts.** The book and π-Base contain errors; Lean verification is the
  arbiter. A source layer under `data/sources/` records only its own source, mistakes included, and is **never
  patched from another source** or "corrected"; suspected errors go in the layer's README errata, and differences
  between our content and a source are pinned with a note in `data/crosswalks/content--sources/differences.yaml`.
- **Results are proved in Lean before they are listed.** The published site shows only Lean-verified results;
  nothing is marked `proved` without a complete proof, and derived values are never stored (`docs/agents/content.md`).
- **Never edit generated files or imported layers by hand**: `data/sources/*/charts/*.csv` (change
  `transcription/adjudications.csv` and run `tools/assemble_charts.py`), the π-Base snapshot
  (`tools/import_pibase.py`), the pinned book–π-Base disagreements (`compare_pibase --write-disagreements`),
  `lean/TopologyByExample/Crosswalk/MathlibCheck.lean`, `Generated/ContentCheck.lean` and `Generated/SliceCheck.lean`
  (regenerate them with `tools/gen_mathlib_crosswalk_check.py` and `tools/gen_content_check.py`). The
  open-problem award link check `lean/TopologyByExample/OpenProblems/Solutions/LinkCheck/` is generated, never
  committed (gitignored) and never hand-edited: run `uv run tools/gen_open_problem_solution_check.py` before
  `lake build` after any change to a solution record; CI's Lean job generates it the same way.
- **Lean.** Mathlib is pinned (`lean/lake-manifest.json`, `docs/agents/lean.md`). Never build Mathlib from source:
  always `lake exe cache get`. Never run `lake update` or change the pin unless the owner asks. `lake build` must
  pass with no errors and no warnings (`lake build --wfail`; an incremental build replays stored warnings, so it is
  the normal check; when a clean build is still needed, see `docs/agents/lean.md`), and `lake lint` must pass.
  Lean follows Mathlib's style and aims at Mathlib-inclusion standard.
- **Partial space profiles are welcome.** Adding a space does not require settling every property.
  Missing facts remain currently unknown, without creating an open problem merely to fill a cell.
  Prioritize the 28 study properties for study candidates; prove extra properties only when useful.
  Publish only verified claims, and distinguish missing knowledge from researched open questions.
- **Prose.** Reader-facing prose (the bodies of `content/`) is mathematical exposition for a mathematician, written
  to [`content/STYLE.md`](content/STYLE.md): no project-internal framing (slices, base spaces, rows,
  "asserted"/"derived"), no inline citations (they go in each record's `references`, shown at the bottom of the
  page), no reference from the informal mathematics to the Lean formalisations (the site links each item to its
  Lean; the front page may say that the project is formalised in Lean), definitions stated straight with no
  disclaimers, all in our own words. Use mathematical terms such as "slice", "base space", "instance" and "derived set"
  freely in their mathematical senses. Prose is
  written or polished in one pass and its mathematical content checked in a separate, independent pass by the
  strongest model available; a prose rewrite never touches front matter, and never overwrites the owner's own
  edits to a page.
- **Never claim that an open question, or a result, is new.** An open problem of our own carries an honest
  `literature_search` sentence; a folklore result written up here is presented plainly, cited only where a
  reference was actually checked.
- **Upstream contributions** (Mathlib, π-Base) are made by the owner only, never by an agent, and none is planned
  (rules under "AI authorship"). Do not present results as awaiting submission or compile upstream candidate lists;
  note a gap in the repository and leave it.
- **Contributions.** Contributions are welcome — bug fixes, tooling improvements, spaces, properties,
  theorems, prose, and open-problem resolutions (see `data/open-problems/solutions/README.md` for
  self-contained solution submissions) — under licences compatible with `LICENSING.md` (Apache-2.0
  for code, CC BY 4.0 for prose, Apache-2.0 or CC BY 4.0 for structured data) with honest AI
  disclosure where applicable. Design changes so that any addition (a space, a property, a theorem,
  a settled open problem) is a self-contained, checkable change.
- **Never commit** anything under `work/` or `references/` (both gitignored), secrets, or the local file names of
  the reference copies.

## References policy

- `references/` holds the owner's copies of the books and papers in the table of
  [`docs/agents/references.md`](docs/agents/references.md)
  (*Counterexamples in Topology*, Engelking, the *Encyclopedia of General Topology*, the
  *Handbook of Set-Theoretic Topology*, Willard and Mysior's paper).
- **Only the second edition of *Counterexamples in Topology* is used**: the Dover
  reprint of the 1978 Springer edition (source id `steen-seebach-2e`). An earlier extraction of
  the 1970 first edition, from a much poorer scan, was deliberately removed as superseded; do not
  recreate it (the first-edition scan is not used). Consult the references as much as needed
  and cite them where appropriate (bibliography: `data/sources/index.yaml`).
- **Never copy them verbatim into our output.** Definitions, descriptions and
  proofs are written in our own words. Bare facts (names, numbering, page
  numbers, which space has which property) are fine to record.
- `references/` and `work/` stay out of git.

## AI authorship

This project is primarily AI-authored, working under the direction of David R. MacIver, who reviews it and is
responsible for it. The initial work through grid-completion batch 3 was written by Claude (Anthropic's AI model);
Codex (OpenAI's AI model) began contributing on 2026-11-30. The project does not hide that it is AI-authored: it follows Mathlib's
conventions for disclosure and is transparent wherever a convention is unclear.

- **Lean file headers** follow Mathlib's observed practice. `Authors:` and `Copyright` name the responsible
  human contributor only — **not** any AI system or its vendor — and must accurately credit whoever actually
  directed the work:
  - For sessions directed by the repository owner: `Copyright (c) 2026 David R. MacIver. All rights reserved.`
    and `Authors: David R. MacIver`, with the module docstring ending: `"This file was written by <system>
    (<vendor>'s AI model) working under the direction of David R. MacIver, who reviews it and is responsible
    for it."`
  - For external contributors (including open-problem solution PRs): use **the contributor's own name** in
    `Copyright (c) 2026 <Contributor Name>. All rights reserved.` and `Authors: <Contributor Name>` (never
    attribute external work to `David R. MacIver`), and end the module docstring with an honest AI disclosure
    naming the AI system and the human who directed it (e.g., `"This file was written by <system> (<vendor>'s
    AI model) working under the direction of <Contributor Name>."` — do not claim review that has not
    happened).
  Do not add any AI system or its vendor to `Authors:` or `Copyright`, and do not "fix" existing headers to
  include one. Existing files keep their disclosure; a file substantially rewritten by another system names
  both. Library-root import files (`lean/TopologyByExample.lean`), like `Mathlib.lean`, have no header. The
  generators write the owner's header into the generated Lean files, whose docstrings say instead that the
  generator was written by Claude under his direction. A file adapted from someone else's code keeps the
  original copyright and authors in its header as well (the Sorgenfrey files, adapted from Mathlib; see
  `LICENSING.md`). Notes and briefs under `notes/` end with the same kind of disclosure paragraph. The Lean
  stub from `tools/new_space.py` defaults to the owner's header. Check the human author and
  replace the disclosure placeholder with the appropriate credit before integration.
- **Upstream contributions** are submitted by the owner, never by an agent. None is planned at
  present (the owner wants to talk to the Lean community first); the rules below say how one
  would be made.
  - **Mathlib:** the PR description must say which AI tools were used and how. Add the
    `LLM-generated` label (by commenting `LLM-generated`) if the PR contains substantial
    generated code. The submitter must understand every line and be able to justify every
    design decision without AI. GitHub and Zulip comments must be written by the human, not by
    an LLM. Mathlib's reviewers close low-quality LLM PRs without comment, so discuss on Zulip
    first.
  - **pi-Base:** unedited AI output is closed without review. A human who understands the
    change must vouch for it (see `data/sources/pi-base/README.md`).
- **Open-problems leaderboard credit (`data/open-problems/solutions/<PROBLEM-ID>.yaml`)**: whenever work in
  this repository (external contributor PRs, or in-house monographs/constructions/theorems) resolves an open
  problem listed in `notes/open-problems-survey/catalogue.json`, add a per-problem YAML file
  `data/open-problems/solutions/<PROBLEM-ID>.yaml` (see `data/open-problems/solutions/README.md`), pinning
  its award in `points` (never edit an existing award; `tools/check_solution_points.py` guards this). A problem
  is resolved only by a ZFC proof or refutation of `P` or by independence; showing one direction consistent
  (`ConsistentWithZFC`, or `H → P` with a certificate for `H`) is a half award (half the rating, rounded down)
  that leaves it open, whatever completes it pays the current rating minus what was paid, and an equivalence
  `P ↔ Q` with another open problem closes the lower-rated one; one file may hold several awards (`awards:`).
  Owner-issued bonuses live in `data/open-problems/bonuses/`. Regenerate the link check with
  `tools/gen_open_problem_solution_check.py`; its `--orphans` report lists unawarded problems that a
  solution theorem seems to settle, for the owner to credit. Put the Lean
  proof under `lean/TopologyByExample/OpenProblems/Solutions/` — do **not** edit `lean/TopologyByExample.lean`
  or `lean/TopologyByExample/OpenProblems/Solutions.lean`, as `lean/lakefile.toml` builds all modules under
  `OpenProblems/Solutions/` automatically via `globs`, keeping concurrent PRs conflict-free. The main library and its generated checks must never import
  `OpenProblems` (the generated award link check lives inside it, under `OpenProblems/Solutions/LinkCheck/`). Move reusable mathematics into its subject module and let the solution apply it to the
  catalogue statement. Credit the human
  operator (`David R. MacIver` / `github: DRMacIver` for owner-directed sessions, or the external contributor's
  own name/handle), disclose `agent` and `model` — where `model` lists only the AI model name(s) with version
  when known, separated by ` / ` in alphabetical order, with no harness name, effort setting, or role
  parentheticals (e.g. `"Claude Fable 5.2 / Claude Opus"`; put detailed role attribution in `notes`, or omit
  `model` and set `agent: "Human only"` for unassisted human proofs) — point `lean_declaration` at the Lean
  theorem proving `P` or `¬ P` (plus `forcing_declaration` for non-ZFC consistency/independence proofs), and use
  `resolution: literature_resolution` when formalizing a known published proof rather than a new discovery.
  For owner-directed work, apply this going forward only; do not retroactively backfill earlier in-house
  monograph work.
- **Follow-up problems for faithful-as-printed statements missing an intended hypothesis**: distinguish
  formalization bugs (where our Lean statement departs from the source or introduces a vacuity, which should
  be fixed rather than credited) from statements that faithfully match the printed source yet turn out to have
  a trivial/boring answer because an apparently intended hypothesis was never stated in the source. In the
  latter case, keep the original statement unchanged and let verified resolutions of the printed statement keep
  full leaderboard points; when we notice that adding the probably-intended hypothesis makes the question
  genuinely interesting (after checking it is not also trivially refuted or already settled in the literature),
  add one or more new catalogue entries with `"follow_up_to": "<ORIGINAL-ID>"` and fresh Lean `Prop`
  declarations rather than overwriting the original problem (when the intended hypothesis is unclear and
  several distinct variants are clearly interesting, adding a couple of linked follow-up problems is welcome).
- Git commits made by an agent carry a `Co-Authored-By` trailer naming that agent, as its tool prescribes.

## Repository map

```
AGENTS.md, CLAUDE.md       this guide; Claude Code's additions
docs/agents/               the detailed reference documents (index below)
notes/ROADMAP.md           state and outstanding plans; notes/ holds research notes and batch records
data/sources/              source layers: the book (steen-seebach-2e), the π-Base snapshot, bibliography
data/crosswalks/           book ↔ π-Base, book ↔ Mathlib, pinned differences of content/ from the sources
content/                   the canonical layer: properties, spaces, families, operators, theorems,
                           axioms, slices (studies), open problems (schema: content/README.md)
staging/                   spaces and families being prepared, outside content/ (tools/new_space.py)
lean/                      the Lean library TopologyByExample on pinned Mathlib (lean/README.md);
                           lean/TopologyByExample/Wip/ is the holding directory for work in progress
src/topology_by_example/   Python package: loaders, validation, deduction, content, slices, site, tools
tools/                     standalone scripts (uv run tools/<script>.py)
tests/                     pytest: synthetic fixtures and data-integrity checks
.github/workflows/         CI: checks.yml (tests, checks, Lean build and lint), pages.yml (the site)
references/, work/         gitignored: reference copies; scratch work and agents' notebooks
```

## Commands

```sh
uv sync
uv run pytest                                          # unit tests + data-integrity tests, in parallel (-n 0: serial, or one test)
uv run pytest -m 'not integration'                      # broad synthetic development checks
uv run python -m topology_by_example.check             # validate steen-seebach-2e (the default)
uv run python -m topology_by_example.check --source pi-base   # validate the pi-Base snapshot + deduction
uv run python -m topology_by_example.compare_pibase [--format text|csv|json] [-o FILE]
uv run python -m topology_by_example.compare_pibase --write-disagreements   # re-pin after reviewing changes
uv run tools/import_pibase.py [--check --import-date D]   # (re)import pi-Base from work/pi-base/data
uv run python -m topology_by_example.check --source steen-seebach-2e --strict --fill-in
uv run python -m topology_by_example.export [--source ID] [--format csv|json] [-o FILE]
uv run python -m topology_by_example.compare A B [--format text|csv|json] [-o FILE]   # any two chart layers
uv run tools/assemble_charts.py --source ID [--check]  # rebuild (or verify) charts/*.csv
uv run python -m topology_by_example.content check     # validate content/, grid, slices, source differences
uv run python -m topology_by_example.content decide --slice s1 --row 101101   # or by literals, one per property:
uv run python -m topology_by_example.content decide --slice s1 --row first-countable,~second-countable,separable,lindelof,~metrizable,t2
uv run python -m topology_by_example.content table --slice s1 [--format json] # every row with its result
uv run python -m topology_by_example.content status --slice s1                # status roll-up (JSON)
uv run python -m topology_by_example.content grid [--format json]             # every space x property cell
uv run python -m topology_by_example.content space sorgenfrey-plane           # a derived row with derivations
uv run tools/gen_content_check.py [--check]            # regenerate (verify) the Lean checks of content/ and the slices
uv run tools/gen_mathlib_crosswalk_check.py [--check]  # regenerate (verify) the Lean check of the Mathlib crosswalk
uv run python -m topology_by_example.enumerate --preset S1 -o work/enumerate/S1.txt   # exploratory
uv run python -m topology_by_example.frontier --max-size 6 -o work/frontier/frontier-size6.txt   # minimal unresolved combinations
uv run python -m topology_by_example.remaining --pibase S000063 [--book N] [--assume p,~q] [--format json]   # what remains for a space
uv run python -m topology_by_example.remaining <space-id>      # the same for a space in content/ or staged
uv run python -m topology_by_example.remaining --all           # progress report over every space and source space
uv run python -m topology_by_example.remaining --gaps [--properties p,P000022]   # π-Base theorems that would pay
uv run tools/lean_index.py build | search | digest | resolve | harvest   # Lean signature index, dialect lookup & theorem harvester
uv run tools/theory_pipeline.py update --audit         # recheck harvested rules, replay proofs and compare with cold SAT
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/textbook_import.py audit | scaffold | check | list   # Tier-2 raw textbook imports under lean/Textbooks/
uv run tools/neighborhood.py nearest | what-if | cross-join       # space neighbors, impact oracle & literature/Lean cross-join
uv run tools/sharpness.py [--property P] [--search] [--sources]   # theorem sharpness & redundant-hypothesis miner
uv run tools/mine_conjectures.py transfers | implications [--try-refute]   # operator-transfer & implication conjecture miner
uv run tools/expand_open_problems.py mine | admit      # mine & admit triaged open-problem batches into FrontierMined/Admissions.lean + catalogue.json
uv run tools/pick_problem.py [--bias uniform|flagship|accessible|frontier|zfc|short] [--format text|json|prompt]   # pick random open problem(s)
uv run tools/gen_open_problem_solution_check.py [--orphans]   # generate the award link check (gitignored; then lake build); report unawarded proofs
uv run tools/check_solution_points.py --base <ref>     # awards and bonuses pinned correctly against a base (CI on PRs)
uv run tools/gen_field_guides.py --out work/field-guides          # compact conceptual cheat-sheets (operator matrix, taxonomy, atlas, gaps)
uv run tools/new_space.py <id> --name "…" --pibase S…          # scaffold staging/spaces/<id>/ (+ Lean stub in Wip/)
uv run tools/new_space.py <id> --check | --promote             # check a staged space; move it into content/
uv run tools/new_space.py <id> --family F --hypothesis c --witness X=ℕ --example "the natural numbers"   # a member
uv run tools/new_space.py <id> --new-family --name "…"         # scaffold a new family in staging/families/<id>/
uv run python tests/big_fixture.py OUT_DIR                     # synthetic 230 x 44 x 600 tree (with families), for timings
uv run python -m topology_by_example.site build [--out DIR] [--strict] [--jobs N]   # the static site (default _site/); Lean-verified results only
uv run python -m topology_by_example.site build --drafts --out _site_drafts   # local review build, with unformalised material
uv run python -m topology_by_example.site serve [--build] [--port N]   # preview at http://127.0.0.1:8000/_site/index.html
(cd lean && lake exe cache get && lake build)          # build the Lean library (never Mathlib from source)
(cd lean && lake lint)                                 # environment linters (docBlame, simpNF, ...)
```

Continuous integration runs full `uv run pytest` (including content validation, generated-file
freshness and strict/draft site builds), `lake build --wfail` and `lake lint`; on a pull request the Lean
job builds and lints only when Lean inputs change, waiting for main's cached build of the base commit
(`docs/agents/lean.md`). Pages builds its
deployment artifact with `site build --strict` (`.github/workflows/`). The test suite is described
in `docs/agents/tools.md`. The textbook Lake package (`lean/Textbooks`) is built by a separate
path-filtered workflow, `.github/workflows/textbooks.yml`, which is not a required check.

## Working method

For the unified programme, the owner requested on 2026-12-01 one coordinating goal session
with substantial parallel subagent parcels, replacing three independent sessions. Follow
[`plans/unified-completion.md`](plans/unified-completion.md): one owner per shared result,
one integration queue, and one full validation pass per integrated batch. On 2026-12-02
he made study completion the top priority, organized around mechanical automation and
measured gains per agent effort. The plan's current milestones supersede the historical
book-first priority and standing literature lanes. Start with the resumable study-update
workflow; dispatch substantial mathematical parcels from its ranked obligations. Use
focused briefs and compact machine-generated deltas instead of repeated full-history
reviews or manual row-by-row bookkeeping. Workers use
targeted checks; they do not independently run full builds, lint, pytest or inventory searches.
The plan's validation matrix selects checks by changed inputs. Default full pytest includes
content validation, generated-file freshness and strict/draft site builds; do not rerun
equivalent standalone checks on the same inputs. Preserve Lean caches during development
and reuse recorded clean-build/lint evidence when all Lean inputs are unchanged. Plan-only
edits need no executable checks. Record relevant input fingerprints and results.
Keep writing and independent checking separate. Delegation remains optional for unrelated work.
The method that has worked for batches is a coordinating session that plans and verifies. In order: a **research
note** and **parcel briefs** (`notes/<phase>/<batch>/`); **parallel workers** that write only under `staging/` and
`lean/TopologyByExample/Wip/` and never run state-changing git commands; the coordinator **commits each returned
parcel** with explicit paths; **one serial integration**; a **prose pass**; an **independent check of the
mathematics of the prose** (each definition against the Lean type, each result against its declaration, every
sentence of a description backed by a value or a result on the page or a linked page); a **finishing pass** with an
incremental `lake build --wfail`, `lake lint` and every applicable check; then **land it through a pull request, continue work and monitor CI asynchronously**.

Lessons: briefs mark each claim as verified or expected, and workers check expected claims before building on
them; descriptions say only what is proved or linked (no non-homeomorphism or "unlike X" claim without a result);
each parcel runs the real generator on a scratch copy before handing back; long-running workers keep a notebook
under `work/` so they can be resumed, and deliver results in stages; when workers run in parallel no worker
commits. Briefs for hard problems expect success and leave the rigour to the separate check. Details, the
worker's conditions and the hand-back format: [`docs/agents/working-method.md`](docs/agents/working-method.md).

## Git

- `main` is protected by a repository ruleset: no one pushes to it directly, admins included. Work lands by
  pushing a branch, opening a pull request (`gh pr create`) and merging it with `gh pr merge --auto`
  (using `--merge` to preserve commit ancestry for stacked PRs, or `--squash` / `--rebase`),
  which merges once the two Checks jobs ("Python (tests, content, generated Lean up to date)" and
  "Lean (lake build --wfail, lake lint)") pass.
- Commit each coherent unit of work to the working branch as it lands (a checkpoint), without asking, unless the
  session's instructions say otherwise. Commit with explicit paths, or check `git diff --cached --stat` first,
  so that nothing another agent staged is swept in.
- Open a pull request for `main` at verified checkpoints: `lake build --wfail` and `lake lint`
  (a clean build only in the cases of `docs/agents/lean.md`), `content check`, the full `pytest`, and the site build all pass, with nothing half-integrated.
  Default full pytest supplies the equivalent local content/generator/site gates; previously
  successful Lean checks can be reused for identical Lean inputs as described above.
- **CI never blocks further goal work after local verification.** After opening the pull request with
  auto-merge, release the
  integration freeze and continue the next ready parcel. Check Checks/Pages at natural
  checkpoints (handbacks, later pushes, final handoff), without a blocking watch or idle polling
  loop. Investigate failures and pause only work that depends on the failed result; unrelated
  work continues. Record the commit/run links and last observed status honestly, including
  pending at handoff. Batch plan-only follow-ups into the next substantial pull request rather than
  triggering fresh full CI for each instruction edit.
- Never force-push `main`. Do not create other repositories or contact upstream projects.
- Never commit anything under `work/` or `references/`.

## Licensing

See `LICENSING.md`. Code (`lean/`, `src/`, `tests/`, `tools/`) is Apache-2.0; prose (including the bodies of `content/`) is
CC BY 4.0; our own data (including `content/` front matter) is Apache-2.0 or CC BY 4.0 at the user's option.

- New Lean files get Mathlib's Apache-2.0 header: `Copyright (c) 2026 <Contributor Name>. All rights reserved.` /
  `Released under Apache 2.0 license as described in the file LICENSE.` / `Authors: <Contributor Name>` (human
  only, crediting the actual contributor — `David R. MacIver` for owner-directed sessions, or the external
  contributor's own name; the AI disclosure goes in the module docstring, see "AI authorship"). New Python files
  need no header.
- Anything derived from pi-Base content (values, names, proof references) stays CC BY 4.0 with attribution per
  `data/sources/pi-base/NOTICE.md`.
- Code copied or adapted from other projects must be listed in `LICENSING.md` (source, licence, changes made).
- Never reproduce the books' text; bare facts only.

## Reference documents

Read the ones your task touches. Most hold, unabridged, sections that used to be in `CLAUDE.md`;
`working-method.md` and the conventions at the end of `design.md` were added when the guide was split.

| File | Read it when |
|---|---|
| [`notes/ROADMAP.md`](notes/ROADMAP.md) | always, after this file: current state, the next batch, follow-ups, later plans, the owner's open decisions |
| [`docs/agents/design.md`](docs/agents/design.md) | before proposing a change of direction or design: the owner's decisions and conventions |
| [`docs/agents/state.md`](docs/agents/state.md) | to know what each study, phase and batch built (counts, spaces, Lean files) |
| [`docs/agents/working-method.md`](docs/agents/working-method.md) | before running or joining a batch of work: pipeline, worker conditions, lessons |
| [`docs/agents/content.md`](docs/agents/content.md) | before editing `content/` (with `content/README.md` and `content/STYLE.md`) |
| [`docs/agents/data.md`](docs/agents/data.md) | before touching `data/`: source layers, crosswalks, chart transcription, schemas |
| [`docs/agents/references.md`](docs/agents/references.md) | before consulting or citing a reference copy: ids, page offsets, bundling conventions |
| [`docs/agents/lean.md`](docs/agents/lean.md) | before writing Lean (with `lean/README.md`): build rules, slice framework, `Wip/` |
| [`docs/agents/site.md`](docs/agents/site.md) | before changing the site generator, templates or assets |
| [`docs/agents/tools.md`](docs/agents/tools.md) | before using or changing `tools/`, `enumerate`, `frontier`, `remaining`, or the tests |
| [`docs/knowledge-tooling.md`](docs/knowledge-tooling.md) | before searching Lean signatures, resolving dialects, mining sharpness/conjectures, or generating field guides |
| [`docs/theory-pipeline.md`](docs/theory-pipeline.md) | before running automatic discovery, reviewing its reports or reconstructing proofs |
| [`docs/textbook-imports.md`](docs/textbook-imports.md) | before importing, auditing, or bridging a Tier-2 raw textbook under `lean/Textbooks/` |
