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
- **A request to prove something always requires a Lean proof.** This includes constructing a
  model, proving impossibility and resolving a question or a row. Include a compiled proof of
  the full requested statement in the goal and its completion criteria from the outset.
  An informal argument is an intermediate step. Keep working until Lean checks the proof
  without holes or extra assumptions, and verify any requested coverage against those proofs.
- **Results are proved in Lean before they are listed.** The published site shows only Lean-verified results;
  nothing is marked `proved` without a complete proof. A stored value may also be derivable when it carries its own
  checked proof (`docs/agents/content.md`).
- **Every journal paper must be formalised.** Follow the claim-by-claim verification and independent
  review in [journal/README.md](journal/README.md) before publication or revision, including surveys.
  Reuse the compiled library and formalise any missing steps or stronger claims before release.
- **Never edit generated files or imported layers by hand**: `data/sources/*/charts/*.csv` (change
  `transcription/adjudications.csv` and run `tools/assemble_charts.py`), the π-Base snapshot
  (`tools/import_pibase.py`), the pinned book–π-Base disagreements (`compare_pibase --write-disagreements`).
- **Generate Lean only for one-time authoring.** Reviewed open-problem statements and starter
  modules become ordinary editable source. Never regenerate Lean for builds, freshness checks,
  certificates, temporary verifiers or lint wrappers. [Check original claims](docs/verification.md)
  against the compiled library and compute derived profiles and study coverage externally.
- **Lean.** Mathlib is vendored (`lean/vendor/README.md`, `docs/agents/lean.md`). Never build Mathlib from source:
  always `lake exe cache get`. Never run `lake update` or change the pin unless the owner asks. `lake build` must
  pass with no errors and no warnings (`lake build --wfail`; an incremental build replays stored warnings, so it is
  the normal check; when a clean build is still needed, see `docs/agents/lean.md`), and so must the environment
  linters. **Never lint the whole library locally, in one run or in pieces: it crashes the machine.** `lake lint`
  refuses it. Lint only the modules you changed; CI covers the rest (`docs/agents/lean.md`).
  Lean follows Mathlib's style and aims at Mathlib-inclusion standard. For main-theory Lean and when integrating
  results from `OpenProblems/Resolved/` into the main library (not for standalone open-problem submissions), follow
  the cold/warm build structuring rules in `docs/agents/lean.md` ("Cold-build architecture, main-theory structure,
  and integrating open problems") to keep cold CI under 10 minutes and warm builds under 1 minute.
- **Model-sensitive topology.** See [the migration guide](lean/Foundations/MIGRATION.md)
  before changing a forcing property. The standalone package builds with Lean alone.
  Keep comparisons with Mathlib in the main package and preserve the catalogue meanings.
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
- **Never merge a pull request**, your own included, unless the owner explicitly asks (details under "Git").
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

This project is primarily AI-authored, working under the direction of David R. MacIver, who directs and
maintains the repository and is responsible for it. The initial work through grid-completion batch 3 was written by Claude (Anthropic's AI model);
Codex (OpenAI's AI model) began contributing on 2026-11-30. The project does not hide that it is AI-authored: it follows Mathlib's
conventions for disclosure and is transparent wherever a convention is unclear.

- **Lean file headers** follow Mathlib's observed practice. `Authors:` and `Copyright` name the responsible
  human contributor only — **not** any AI system or its vendor — and must accurately credit whoever actually
  directed the work:
  - For sessions directed by the repository owner: `Copyright (c) 2026 David R. MacIver. All rights reserved.`
    and `Authors: David R. MacIver`, with the module docstring ending: `"This file was written by <system>
    (<vendor>'s AI model) working under the direction of David R. MacIver."` (Do not claim line-by-line
    human review unless it actually happened.)
  - For external contributors (including open-problem solution PRs): use **the contributor's own name** in
    `Copyright (c) 2026 <Contributor Name>. All rights reserved.` and `Authors: <Contributor Name>` (never
    attribute external work to `David R. MacIver`), and end the module docstring with an honest AI disclosure
    naming the AI system and the human who directed it (e.g., `"This file was written by <system> (<vendor>'s
    AI model) working under the direction of <Contributor Name>."` — do not claim review that has not
    happened).
  Do not add any AI system or its vendor to `Authors:` or `Copyright`, and do not "fix" existing headers to
  include one. Existing files keep their disclosure; a file substantially rewritten by another system names
  both. Library-root import files (`lean/TopologyByExample.lean`), like `Mathlib.lean`, have no header.
  Check the human author on new-space stubs and replace the disclosure placeholder before integration.
  A file adapted from someone else's code keeps the
  original copyright and authors in its header as well (the Sorgenfrey files, adapted from Mathlib; see
  `LICENSING.md`). Notes and briefs under `notes/` end with the same kind of disclosure paragraph.
- **Upstream contributions** (owner only, none planned: see "Hard rules"; the owner wants to talk to the Lean
  community first). If one is ever made:
  - **Mathlib:** the PR description must say which AI tools were used and how. Add the
    `LLM-generated` label (by commenting `LLM-generated`) if the PR contains substantial
    generated code. The submitter must understand every line and be able to justify every
    design decision without AI. GitHub and Zulip comments must be written by the human, not by
    an LLM. Mathlib's reviewers close low-quality LLM PRs without comment, so discuss on Zulip
    first.
  - **pi-Base:** unedited AI output is closed without review. A human who understands the
    change must vouch for it (see `data/sources/pi-base/README.md`).
- **Leaderboard credit (`data/open-problems/solutions/<PROBLEM-ID>.yaml` and `data/row-awards/<ID>.yaml`)**:
  points come from two stacking tracks: (1) **combinatorial bounds** (3,000 points per effective bit closed
  across all tracked properties, measured via `tools/scoring.py diff` against `data/bounds-history/snapshots.yaml`
  and pinned in `data/row-awards/<ID>.yaml`; see `data/row-awards/README.md`), and (2) **open-problem bounties**,
  pinned per problem in `notes/open-problems-survey/catalogue.json` (decoupled from importance/difficulty tags).
  Whenever work in this repository (external contributor PRs, or in-house monographs/constructions/theorems)
  resolves an open problem listed in `notes/open-problems-survey/catalogue.json`, add a per-problem YAML file
  `data/open-problems/solutions/<PROBLEM-ID>.yaml` (see `data/open-problems/solutions/README.md`), pinning
  its award in `points` (never edit an existing award, bonus, or row award; `tools/check_solution_points.py`
  and `tools/scoring.py check` guard this in CI). A problem
  is resolved only by a ZFC proof or refutation of `P` or by independence; showing one direction consistent
  (`ConsistentWithZFC`, or `H → P` with a certificate for `H`) is a half award (half the bounty, rounded down)
  that leaves it open, whatever completes it pays the current bounty minus what was paid, and an equivalence
  `P ↔ Q` with another open problem closes the lower-bounty one; one file may hold several awards (`awards:`).
  A model question (catalogue `model_question: consistent_not` or `consistent`, e.g. "does A imply Q?" stated
  as `A → Q`, answered by a certified countermodel) is closed in full by its named side alone; the opposite
  side and equivalences are rejected. Owner-issued bonuses live in `data/open-problems/bonuses/`.
  Run `uv run tools/check_awards.py` after building. Its `--orphans` report lists unawarded problems that a
  solution theorem seems to settle, for the owner to credit. Put the Lean
  proof in a new module under `lean/TopologyByExample/OpenProblems/Resolved/` — do **not** edit `lean/TopologyByExample.lean`
  or `lean/TopologyByExample/OpenProblems/Solutions.lean`, as `lean/lakefile.toml` builds all modules under
  `OpenProblems/` automatically via `globs`, keeping concurrent PRs conflict-free. The main
  library must never import `OpenProblems`. Move reusable mathematics into its subject module and let the solution apply it to the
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
- **Credit the problem as asked.** Apply the published rules to the catalogue's Lean statement.
  Verified resolutions and half-resolutions earn their usual points even if our formulation differs
  from the source or the proof uses a false premise. An ordinary half award counts regardless of
  which side the source wanted. Respect explicit model-question flags and the usual waiver rules.
  Explain in the award notes what the proof establishes and what remains unanswered.
  If we asked the wrong question, preserve the submitted target and its credit, explain the
  mismatch in `status_notes`, and add the corrected question as a separately rated catalogue entry
  with a fresh Lean `Prop` and `"follow_up_to": "<ORIGINAL-ID>"`. If the intended question is
  exactly the unpaid half, make that target explicit on the existing entry. When the printed
  question itself omits an intended hypothesis, check the literature and whether the stronger
  variant is already settled before adding a follow-up. Several variants may be appropriate.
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
journal/                   the Topology by Example journal: numbered papers, LaTeX sources,
                           contextualising web articles, and immutable release PDFs (journal/README.md)
monographs/                the monograph series (monographs/README.md)
staging/                   spaces and families being prepared, outside content/ (tools/new_space.py)
lean/                      the Lean library TopologyByExample on pinned Mathlib (lean/README.md);
                           lean/TopologyByExample/Wip/ is the holding directory for work in progress
src/topology_by_example/   Python package: loaders, validation, deduction, content, slices, site, tools
rust/                      Rust workspace (tbe-rows, tbe-rows-py): bitset row query engine & SAT projection
tools/                     standalone scripts (uv run tools/<script>.py)
tests/                     pytest: synthetic fixtures and data-integrity checks
.github/workflows/         CI: checks.yml (tests, checks, Lean build and lint), pages.yml (the site),
                           bounds-snapshot.yml (automated exact-#SAT snapshots pushed to main),
                           lean-release.yml (prebuilt subsystem Lean cache releases)
references/, work/         gitignored: reference copies; scratch work and agents' notebooks
```

## Commands

The everyday ones; the full list is in [`docs/agents/commands.md`](docs/agents/commands.md).

**Before counting profiles, estimating the effect of a property or theorem, or investigating a gap,
read [Model counting and resolving gaps](notes/model-counting.md).** Use `topology_by_example.rows`
for study statuses and the bounds counter for global projections. A SAT model alone supplies no space.

```sh
uv sync
uv run pytest                                          # unit tests + data-integrity tests, in parallel (-n 0: serial, or one test)
uv run pytest --no-test-cache                          # ... including the tests that passed with the same inputs before
uv run pytest -m 'not integration'                     # broad synthetic development checks
uv run python -m topology_by_example.content check     # validate content/, grid, slices, source differences
uv run python -m topology_by_example.rows summary      # fast Rust-backed unresolved-row counts (with independence) across studies; see docs/rows-query-engine.md
uv run python -m topology_by_example.rows marginals|pairs|group-by|splits|gaps|implications|pockets|check|axioms|neighbors|witness-targets|generators|discover|near-misses|eval|project <study>  # slice, query & discover unresolved rows
uv run python -m topology_by_example.remaining <space-id>      # what remains for a space (--all: progress report)
uv run python -m topology_by_example.catalogue          # check claims against the compiled library
uv run python -m topology_by_example.study_replay       # compare SAT projections and replay recipes
uv run tools/check_awards.py [--orphans]              # check awards, or list possible omissions
uv run tools/new_space.py <id> --name "…" --pibase S…          # scaffold a staged space; then --check, --promote
uv run python -m topology_by_example.site build [--out DIR] [--strict]   # the static site; Lean-verified results only
uv run tools/scoring.py check                          # validate bounds snapshots, bounties, and row awards
uv run tools/check_solution_points.py --base <ref>     # awards, bonuses, and row awards pinned correctly against a base (CI on PRs)
(cd lean && lake exe cache get && lake build --wfail)  # build the Lean library (never Mathlib from source)
uv run tools/lean_cache.py seed                        # new worktree or cloud VM: clone closest checkout or fetch GitHub Release cache
uv run tools/lean_cache.py build [lake args]           # lake build --wfail sharing built modules between worktrees
(cd lean && lake lint -- --no-build <Module> ...)      # environment linters, on changed modules only (full lints are blocked)
```

Continuous integration runs full `uv run pytest` (including content validation, study replay and strict/draft site builds), `lake build --wfail` and the environment linters; on a pull request the Lean
job builds and lints only when Lean inputs change, restoring the newest matching cached build on main
(`docs/agents/lean.md`). Pages builds its
deployment artifact with `site build --strict` (`.github/workflows/`). The test suite is described
in `docs/agents/tools.md`. The textbook Lake package (`lean/Textbooks`) is built by a separate
path-filtered workflow, `.github/workflows/textbooks.yml`, which is not a required check.

## Working method

Study completion is the top priority (owner, 2026-12-02), organised around mechanical automation and measured
gain per agent effort. One coordinating session plans, integrates and verifies, with substantial parcels running
in parallel under it. [`plans/unified-completion.md`](plans/unified-completion.md) is the plan: one owner per
shared result, one integration queue, one full validation pass per integrated batch; its current milestones
supersede the earlier book-first priority. Start with the resumable study-update workflow
([`docs/study-update.md`](docs/study-update.md)) and dispatch mathematical parcels from its ranked obligations.
Delegation is optional for unrelated work.

- **Mathematics first, informally; then formalise.** Settle a result as a written informal proof, then turn it
  into Lean. In the owner's experience formalising a clear informal proof is work that even a small model does
  well, so the effort and the strong model go to finding the proof and to the independent check.
- **Briefs** are focused and use compact machine-generated deltas, not repeated full-history reviews or manual
  row-by-row bookkeeping. They mark each claim as verified or expected, and workers check expected claims before
  building on them. Briefs for hard problems expect success and leave the rigour to the separate check.
- **Workers** write only under `staging/` and `lean/TopologyByExample/Wip/`, never run state-changing git
  commands, and use targeted checks: no full builds, lint, pytest or inventory searches of their own. Each parcel
  checks the original claims against the compiled library before handing back. Long-running workers keep a notebook under
  `work/` so they can be resumed, and deliver results in stages. The coordinator commits each returned parcel
  with explicit paths.
- **Validation** is chosen by changed inputs (the plan's validation matrix). Full pytest already includes content
  validation, study replay and the strict and draft site builds, so do not rerun equivalent
  standalone checks on the same inputs. Preserve Lean caches, and reuse recorded clean-build and lint evidence
  when all Lean inputs are unchanged. Plan-only edits need no executable checks. Record the relevant input
  fingerprints and results.
- **Writing and checking stay separate.** After the prose pass, an independent pass checks its mathematics: each
  definition against the Lean type, each result against its declaration, every sentence of a description backed
  by a value or a result on the page or a linked page. Descriptions say only what is proved or linked (no
  non-homeomorphism or "unlike X" claim without a result).
- **A batch** runs in order: research note and parcel briefs (`notes/<phase>/<batch>/`), parallel workers, one
  serial integration, the prose pass and its independent check, a finishing pass (incremental
  `lake build --wfail`, `lake lint` on the changed modules, every applicable check), then a pull request, with work continuing while CI
  runs.

Details, the worker's conditions and the hand-back format: [`docs/agents/working-method.md`](docs/agents/working-method.md).

## Git

- **Never merge a pull request unless the owner explicitly asks you to**, including one you opened yourself.
  Green Checks, a finished task, or being asked to open, fix or watch a pull request is not a request to merge
  it. Get it ready, report its link and status, and leave it open. Never get round this by pushing the work to
  `main` directly. A request to merge covers only the pull requests it names. A request to run the
  [merge playbook](docs/agents/merge-open-prs.md) covers the batches that playbook describes.
- **Before opening or updating a pull request, read [`docs/agents/pull-requests.md`](docs/agents/pull-requests.md).**
  In short: keep it a draft while you still mean to change it, and mark it ready yourself as soon as the work is
  finished and checked locally. Do not wait for green CI: small failures are fixed in the merge batch, which must
  itself be green. Your task is not finished while the pull request is still a draft. After that push only fixes,
  and put further work in a new pull request.
- Work normally lands on `main` via a branch and pull request. When the owner has asked for a
  merge, wait for the Checks jobs
  ("Python (tests, content, generated Lean up to date)" and "Lean (lake build --wfail, lake lint)") to go
  green and then merge manually (`gh pr merge <PR> --merge` to preserve commit ancestry for stacked PRs,
  or `--squash` / `--rebase`). Because the repository ruleset / branch protection on `main` is disabled (so
  automated workflows such as `.github/workflows/bounds-snapshot.yml` and explicitly requested direct fixes
  can push to `main`), **do not** use `gh pr merge --auto` — without branch protection it merges immediately
  instead of waiting for CI.
- Commit each coherent unit of work to the working branch as it lands (a checkpoint), without asking, unless the
  session's instructions say otherwise. Commit with explicit paths, or check `git diff --cached --stat` first,
  so that nothing another agent staged is swept in.
- Open a pull request for `main` at verified checkpoints: `lake build --wfail` and `lake lint` on the changed modules
  (a clean build only in the cases of `docs/agents/lean.md`), `content check`, the full `pytest`, and the site build all pass, with nothing half-integrated.
- **CI never blocks further goal work after local verification.** After opening the pull request, release the
  integration freeze and continue the next ready parcel. Check Checks/Pages at natural
  checkpoints (handbacks, later pushes, final handoff) without a blocking watch or idle polling
  loop. Mark the pull request ready when the work is finished, without waiting for Checks, and leave it open unless the owner asked you to merge it. Investigate failures and pause only work that depends on the failed result; unrelated
  work continues. Record the commit/run links and last observed status honestly, including
  pending at handoff. Batch plan-only follow-ups into the next substantial pull request rather than
  triggering fresh full CI for each instruction edit.
- **Versioning (monographs and journal papers).** Never bump a monograph's or journal paper's version
  number repeatedly during development on a branch. Keep the version number stable throughout branch
  development and bump it at most once for a merge to `main`. For journal papers, do not commit built
  release PDFs (`journal/<dir>/releases/<ID>-v<VER>.pdf`) mid-development; build and commit the release
  PDF once right before merge. Existing release PDFs on `main` are immutable and must never be modified
  or deleted (`journal/build.py --check-releases --base <ref>` guards this in CI).
- Never force-push `main`. Do not create other repositories or contact upstream projects.
- Never commit anything under `work/` or `references/`.

## Licensing

See `LICENSING.md`. Code (`lean/`, `src/`, `tests/`, `tools/`) is Apache-2.0; prose (including the bodies of `content/`) is
CC BY 4.0; our own data (including `content/` front matter) is Apache-2.0 or CC BY 4.0 at the user's option.

- New Lean files get Mathlib's Apache-2.0 header naming the human contributor, with the AI disclosure in the
  module docstring (exact form under "AI authorship"). New Python files need no header.
- Anything derived from pi-Base content (values, names, proof references) stays CC BY 4.0 with attribution per
  `data/sources/pi-base/NOTICE.md`.
- Code copied or adapted from other projects must be listed in `LICENSING.md` (source, licence, changes made).
- Never reproduce the books' text; bare facts only.

## Reference documents

Read the ones your task touches.

| File | Read it when |
|---|---|
| [`notes/ROADMAP.md`](notes/ROADMAP.md) | always, after this file: current state, the next batch, follow-ups, later plans, the owner's open decisions |
| [`notes/model-counting.md`](notes/model-counting.md) | choosing a counting method, upper and lower bounds, property queries, gap resolution, conditional evidence and scoring |
| [`docs/agents/design.md`](docs/agents/design.md) | before proposing a change of direction or design: the owner's decisions and conventions |
| [`docs/agents/state.md`](docs/agents/state.md) | to know what each study, phase and batch built (counts, spaces, Lean files) |
| [`docs/agents/working-method.md`](docs/agents/working-method.md) | before running or joining a batch of work: pipeline, worker conditions, lessons |
| [`docs/agents/pull-requests.md`](docs/agents/pull-requests.md) | before opening a pull request or pushing to one: from draft to ready, checks that catch batch failures, what the description says |
| [`docs/agents/merge-open-prs.md`](docs/agents/merge-open-prs.md) | when reviewing, fixing, adjudicating priority for, and unifying open pull requests onto `main` |
| [`docs/agents/content.md`](docs/agents/content.md) | before editing `content/` (with `content/README.md` and `content/STYLE.md`) |
| [`docs/agents/data.md`](docs/agents/data.md) | before touching `data/`: source layers, crosswalks, chart transcription, schemas |
| [`docs/agents/references.md`](docs/agents/references.md) | before consulting or citing a reference copy: ids, page offsets, bundling conventions |
| [`docs/agents/lean.md`](docs/agents/lean.md) | before writing or refactoring Lean (with `lean/README.md`): build rules, cold/warm CI architecture, main-theory structuring, integrating open problems, slice framework, `Wip/` |
| [`docs/agents/site.md`](docs/agents/site.md) | before changing the site generator, templates or assets |
| [`docs/agents/commands.md`](docs/agents/commands.md) | to find the exact invocation of a tool: the full command list |
| [`docs/agents/tools.md`](docs/agents/tools.md) | before using or changing `tools/`, `enumerate`, `frontier`, `remaining`, or the tests |
| [`docs/knowledge-tooling.md`](docs/knowledge-tooling.md) | before searching Lean signatures, resolving dialects, mining sharpness/conjectures, or generating field guides |
| [`docs/theory-pipeline.md`](docs/theory-pipeline.md) | before running automatic discovery, reviewing its reports or reconstructing proofs |
| [`docs/textbook-imports.md`](docs/textbook-imports.md) | before importing, auditing, or bridging a Tier-2 raw textbook under `lean/Textbooks/` |
