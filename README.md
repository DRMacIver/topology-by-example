# Topology by Example

[![Checks][checks-badge]][checks] [![Pages][pages-badge]][pages]

A formalised, modernised, and expanded successor to Steen & Seebach's *Counterexamples in
Topology*. [Lean 4](https://lean-lang.org) and [Mathlib](https://github.com/leanprover-community/mathlib4)
verify the formal statements and proofs. Python derives the grid and checks study witnesses against
SAT enumeration. The [verification guide](docs/verification.md) explains what each check
establishes — and what it does not.

What began as a formalised counterexample catalogue has grown into a library, toolset, and
research programme spanning **4,407 topological spaces** and **135 parameterised families**,
**398 properties**, **33 cardinal functions**, **17,307 theorems**,
[Lean-backed LaTeX monographs](monographs/), an interactive
browser-based **first-order query engine** (`Find & query`), a **Journal** of standalone
human-readable mathematical papers (`journal/`), a **countable-transitive-model forcing library**
(15 models of ZFC, including Gödel's $L$, Laver, and Baumgartner's $\mathsf{PFA}$ model), a
**cardinal-functions classification library**, a public **open-problems desk** with
**11,693 formalised entries**, and **two experimental Tier-2 bulk textbook
formalisations** (Engelking's *General Topology* Ch. 1–8 and 1,113 of Halbeisen's 1,898 items).

It builds on two earlier works: Steen & Seebach's book, and [π-Base](https://topology.pi-base.org),
the community database of topological spaces, properties and theorems by the pi-Base Community,
Steven Clontz and James Dabbs (CC BY 4.0). π-Base is the model for a table of spaces against
properties filled in by deduction; many of our spaces and properties were chosen from it, its
values are the predictions our proofs confirm or correct, and each of our pages that corresponds
to a π-Base entry links to it. π-Base does not endorse this project.

All 948 theorems in the [pinned π-Base snapshot](data/sources/pi-base/snapshot.yaml)
follow from [Lean-checked catalogue rules](docs/verification.md).
You can [run deductions using just these theorems](docs/agents/tools.md#replaying-π-base-theorems)
and trace each inference to its π-Base ID.

**Read it at the [published site][site].**

Contributions are welcome — including Lean 4 proofs, statement audits, missing literature
citations, and human-readable proofs for the remaining open problems on the
[Open Problems desk](https://topologybyexample.com/problems/). See [Contributing](#contributing) below.

<!--
  Repository-name placeholder. The links below are the only place the repository name appears in
  this file: replace every topology-by-example in this block with the repository's name.
-->
[site]: https://topologybyexample.com/
[checks]: https://github.com/DRMacIver/topology-by-example/actions/workflows/checks.yml
[checks-badge]: https://github.com/DRMacIver/topology-by-example/actions/workflows/checks.yml/badge.svg
[pages]: https://github.com/DRMacIver/topology-by-example/actions/workflows/pages.yml
[pages-badge]: https://github.com/DRMacIver/topology-by-example/actions/workflows/pages.yml/badge.svg

## Aims

The long-term aim is twofold:

1. **Map what is possible and surface new open problems.** Over chosen collections of topological
   properties and cardinal invariants (either over arbitrary spaces or inside focused categories
   such as compact Hausdorff spaces, Polish spaces, or $T_0$ / domain-theoretic spaces), the
   project systematically distinguishes combinations realised by a verified example, combinations
   ruled out by an exclusion theorem, conditional regimes under explicit set-theoretic axioms, and
   genuinely unresolved combinations — generating new, concrete open questions alongside working
   through existing ones from the literature.
2. **Give mathematicians better tools for exploring the landscape.** Through the interactive
   [Find & query](https://topologybyexample.com/find.html) first-order engine, the verified
   implication and example graph, versioned LaTeX monographs, and standalone human-readable papers
   in the [Journal](https://topologybyexample.com/journal/), mathematicians can test conjectures,
   search for counterexamples and obstructions, check axiom dependencies, and discover new research
   directions.

The real product is four interlocking bodies of work:
- **studies of individual spaces and constructions:** which properties hold, with proofs, and
  for a property decided differently by different set-theoretic axioms, which axioms decide it;
- **theorems relating properties and cardinal invariants:** each with the set-theoretic axioms it
  needs, backed by formal forcing models certifying consistency of the underlying axiom sentences;
- **monographs, interactive query tools, and a journal:** versioned, data-backed LaTeX monographs
  paired with interactive web tools (`Find & query`, cardinal-function explorers), and standalone
  human-readable papers in `journal/` writing up flagship open-problem resolutions and novel
  constructions;
- **an open-problems desk:** a kernel-checked catalogue of literature open problems and
  classification-frontier conjectures in pure topology.

The familiar space × property table (true / false / independent / currently unknown) is an index
derived from these, not the end product.

## What is in the repository today

### 1. The *Topology by Example* Monograph Series (`monographs/`)

Self-contained, semantically versioned LaTeX monographs whose tables, diagrams, witness lists,
and bibliographies are generated directly from the verified data and built into PDFs on every
deployment to the site (`monographs/README.md`):

- **Volume 1 — [*Separation, Connectedness, and Covering*](monographs/01-separation-connectedness-covering/):**
  Complete classification of 30 central properties of general topology. 104 exclusion theorems
  reduce the space of profiles to 1,467 realisable combinations — **1,456 realised in ZFC** and
  **11 conditional** under $\mathsf{CH}$ or a normal binary Souslin tree.
- **Volume 2 — [*Compact Hausdorff Spaces*](monographs/02-compact-hausdorff/):** Ambient compact
  Hausdorff classification of 28 cardinal, convergence, hereditary, Banach-space (Corson,
  Eberlein, Rosenthal, Valdivia), Stone-duality ($F$-space, extremally disconnected), and
  structural properties. Unconditional ZFC implications leave 598 candidates: **462 (77.3%)
  formally resolved** (192 ZFC + 270 conditional), closing all 1,568 size-$\le 2$ combinations
  and 10 complete structural layers. All 136 candidates without certified witnesses have conditional
  exclusions. Ordinary models cover 130 of them, including three more via the
  [two-column principle in the Cohen model](content/theorems/cohen-two-columns-extension.md).
  The remaining six use a model constructed from a supercompact cardinal.
  Of the 270 conditional witnesses, 217 have opposing exclusions in certified models.
  The [profile index](notes/compact-hausdorff-study/obstructions.md) links the remaining 53
  conditional witnesses and 136 missing witnesses to bountied open problems.
- **Volume 3 — [*Finite T0 Spaces*](monographs/03-finite-t0-spaces/)** studies order,
  homotopy and the classification of 32 properties.
- **Volume 4 — [*Cardinal Functions of Topological Spaces*](monographs/04-cardinal-functions/)**
  develops fifteen functions, including their finite values without a countable minimum.
  It gives necessary and sufficient conditions for finite profiles and accounts for 2,854
  orders of the Classic Six on infinite Hausdorff spaces. Exactly 304 occur under GCH,
  with 303 unconditional constructions. The [web companion](https://topologybyexample.com/cardinals/)
  compares individual spaces and indexes orders by hypotheses, examples and exclusions.
- **Volume 5 — [*Set-Theoretic Universes for Topology*](monographs/05-set-theoretic-universes-for-topology/)**
  (subsuming and replacing *Set Theory by Example*) treats models of set theory as examples
  and universal topological laws as properties: proves exact translations for thirteen laws and
  reduces them to 101 admissible profiles, classifies both Pareto frontiers for sixteen laws
  (scores 1 and 10 at $2^{\aleph_0}=2^{\aleph_1}=\aleph_2$ without large cardinals), develops
  forcing, proper iterations, and Cichoń's maximum with its 512-model cube, realises all 101
  profiles as the exact spectrum of a single Boolean forcing, settles 1,010 of 1,414 profile–law
  cells with 24 complete 27-law models, and synthesises forcing-driven resolutions across
  compact Hausdorff spaces, topological groups, Moore spaces and Dowker filters, selection
  principles and $C_p(X)$, and $\beta\mathbb{N}\setminus\mathbb{N}$ (see
  `Forcing/Certificates/Basic.lean` for the exact scope of the Lean 4 certificates).
- **Work-in-progress monographs (`monographs/wip/`):**
  - ***[Non-Hausdorff Topology and Domain Theory](monographs/wip/non-hausdorff-domain-theory/)***:
    The [classification of 27 properties](content/slices/non-hausdorff-domain-theory.md)
    of $T_0$ spaces gives 1,969 profiles in ZFC and four independent of ZFC.
    [First-countable locally compact Scott dcpos are sober](content/theorems/first-countable-locally-compact-scott-d-space-implies-sober.md).
    Whether they always admit a convergent strong Choquet strategy is
    [independent](notes/non-hausdorff-domain-study/quasi-polish.md).
    The monograph also covers Hofmann–Mislove, Hofmann–Lawson,
    Xi–Lawson, Erné's ABC, Day–Kelly exponentiability, Nachbin–Hochster patch duality and
    Kleene's fixed-point theorem.
  - ***[Polish Spaces](monographs/wip/polish-spaces/)***: 31 properties under the ambient Polish
    hypothesis, formalising Herrlich's orderability, Brouwer & Alexandroff–Urysohn characterisations,
    Hurewicz–Tumarkin, Whyburn, Ungar/Effros, Milnor's hairy ball, Keller's homogeneity of the
    Hilbert cube, Bing's homogeneity of the pseudo-arc, Rubin–Schori–Walsh, and Pol's compactum.
  - ***[Homeomorphism Groups](monographs/wip/homeomorphism-groups/)***: 23 properties of
    $\mathrm{Homeo}(X)$ for $T_0$ spaces (Arens's compact-open group theorems, Ford's strong
    local homogeneity, CDH orbit and stabiliser obstructions, van Mill’s Boolean group).
  - ***[Weak Separation and Compact Subsets](monographs/wip/weak-separation/)***:
    15 properties of arbitrary spaces (218 ZFC constructions and 31 under diamond, ten excluded
    under PFA together with $\mathfrak t=\mathfrak c$).
  - ***[Compact Connected CW-Complexes](monographs/wip/compact-connected-cw-complexes/)***:
    19 algebraic, dimensional, and symmetry properties under the ambient compact connected
    CW-complex hypothesis.
  - ***[Biconnected Polish Spaces](monographs/wip/biconnected-polish-spaces/)*** and
    ***[Lipham Spaces](monographs/wip/lipham-spaces/)***: focused frontier studies on biconnected
    and countable-dispersion-set questions.
  - ***[Other Properties](monographs/wip/other-properties/)***: 26-property consolidation of the six
    earlier foundational studies.
  - ***[Local Homotopy and Paths](monographs/wip/local-homotopy/)***: complete classification of
    20 properties of arbitrary spaces, with ZFC examples for all 6,384 possible combinations.
  - ***[Homology and Networks](monographs/wip/homology-and-networks/)***: complete classification of
    20 homotopy, homology and countability properties, with ZFC examples for all 9,408 possible
    combinations.
  - ***[Covers and Domains](monographs/wip/covers-and-domains/)***: complete classification of
    20 covering, order and category properties of arbitrary spaces, with ZFC examples for all
    3,336 possible combinations.
  - ***[Sequences and Compact Covers](monographs/wip/sequences-and-k-covers/)***: complete classification of
    20 sequence, covering-game, dimension and cozero-set properties of arbitrary spaces, with ZFC examples
    for all 20,736 possible combinations.

### 2. The *Topology by Example* Journal (`journal/`)

Standalone, human-readable mathematical papers ([browse on the
site](https://topologybyexample.com/journal/)), each paired with a short contextualising web essay,
immutable versioned PDFs, canonical BibTeX, explicit AI and human-contributor attribution, and an
honest literature/novelty note (`journal/README.md`). Flagship open-problem resolutions and novel
constructions are written up here with complete, self-contained mathematical proofs so that results
can be read, checked, and built on without reading raw Lean code.

### 3. The Canonical Catalogue (`content/`) and Interactive Query Engine (`rust/`, `find.html`)

`content/` holds our canonical definitions, space studies, theorems, axioms, operators, and
monograph-backed classifications (schema in [`content/README.md`](content/README.md)):

- The catalogue relates **398 properties** across **149 constructions**. The bounds use
  **273 counted properties**. The others participate in deductions and queries before
  projection onto the counted properties. See the [property and cardinal function guide](notes/property-expansion/research.md)
  for examples and the [pair and triple audit](notes/property-expansion/coverage.md) for coverage.
- The content also records set-theoretic axioms, joint consistency proofs, questions
  about the classifications and pinned differences with Steen & Seebach and π-Base.
- Every theorem and asserted value carries a verification status (`claimed`, `proved`, or `lean`);
  the published site shows **only Lean-verified formal results**. Derived values are never stored;
  the tooling deduces them with full derivations.
- **Find & query (`rust/tbe-query-core/`, `find.html`):** a first-order query engine compiled to
  WebAssembly that runs locally in the browser (and via CLI), allowing mathematicians to test
  existence and universal conjectures, embeddings, cardinal inequalities, compound constructions,
  and axiom extensions against the verified library — and to see immediately when an unresolved
  query bears on open problems.
- **Partial space profiles** are supported: adding a space does not require settling every
  property outside its target study. Unsettled cells appear honestly as "currently unknown" rather
  than being conflated with researched open problems.

### 4. Open Problems Desk & Leaderboard (`lean/TopologyByExample/OpenProblems/`, `data/open-problems/`)

A public, Lean-checked open-problems desk for pure topology ([browse on the
site](https://topologybyexample.com/problems/)):

- The catalogue includes **4,933 literature-sourced problems** (4,852 literature + 81
  literature-and-frontier), **6,289 classification-frontier conjectures**
  generated from this project's own property tables, and **471 classification-study
  questions**, tracked in `notes/open-problems-survey/catalogue.json` and
  `lean/TopologyByExample/OpenProblems/`.
- The [solution records](data/open-problems/solutions/) distinguish partial and full answers. They
  include formalisations of known published results (`literature_resolution`), proofs and disproofs
  of the formalised statements, equivalences, and conditional/consistency certificates. Lean
  verifies the formal statement as written; it does not check novelty or guarantee that a
  statement faithfully matches its printed source, so statement-bug reports and missing-citation
  corrections are always welcome. Flagship resolutions are written up with full human-readable
  proofs in the [Journal](https://topologybyexample.com/journal/).
- Built-in CLI sampler for humans and AI agents:
  ```sh
  uv run tools/pick_problem.py --bias accessible --type zfc --format prompt
  ```
  Each resolved problem lives in its own file under `data/open-problems/solutions/<ID>.yaml` and
  a new module under `lean/TopologyByExample/OpenProblems/Resolved/`, so concurrent PRs never conflict.

### 5. Experimental Tier-2 Textbook Formalisations (`lean/Textbooks/`)

Two isolated Tier-2 bulk AI-generated textbook formalisations compiled with zero `sorry` and zero
extra axioms against the pinned Mathlib snapshot (built in a separate Lake package, outside
Mathlib's standard linter set and not independently statement-audited against the printed texts;
used internally as a searchable lemma pool — see
[`docs/textbook-imports.md`](docs/textbook-imports.md)):

- **Engelking** (`lean/Textbooks/Engelking/`): *General Topology* (revised ed., 1989), Chapters
  1–8 — 88 consolidated modules, ~159,000 lines, 8,636 declarations (0/29 glossary bridges proved).
- **Halbeisen** (`lean/Textbooks/Halbeisen/`): *Combinatorial Set Theory* (3rd ed.) — 68
  consolidated modules, ~96,000 lines, 3,318 declarations (1,113 of the book's 1,898 items in
  scope, unbridged).

Combined with `lean/TopologyByExample/` (~3.16M lines across 1,529 modules) and its imported
proof subpackages (`HilbertSmith/`, `Vaught/`, `OAI/`: ~332k lines across 95 modules, porting
external proofs — including unrefereed 2026 preprints — against our pinned Mathlib), the
repository holds roughly **3.74 million lines of Lean 4**.

## Authorship and verification boundaries

This project is primarily AI-authored. The initial work was written by Claude (Anthropic), with
subsequent contributions by Codex (OpenAI) and Gemini (Google), working under the direction of
David R. MacIver, who directs and maintains the repository and is responsible for it. External
community contributions are credited to their respective authors.

Because of the repository's scale, **no human reviews the full multi-million-line Lean codebase or
all AI-generated exposition line by line**. Formal proofs are verified mechanically by the Lean 4
kernel (`#print axioms`, zero `sorry`), while human review focuses on project design, core
conventions, tooling, and selected highlighted results. Lean verification guarantees logical
validity of the formal statement as written, not that a formalised statement faithfully captures an
informal source or that surrounding expository prose is free of errors. For standalone,
human-readable proofs of flagship results, see the [Journal](https://topologybyexample.com/journal/).
For exact details of what the Lean and Python checks do and do not establish, see
[`docs/verification.md`](docs/verification.md) and
[`lean/TopologyByExample/Forcing/Certificates/Basic.lean`](lean/TopologyByExample/Forcing/Certificates/Basic.lean).

## Layout

```
data/
  sources/                 source layers: Steen & Seebach 2e charts (double-transcribed),
                           pinned pi-Base snapshot (CC BY 4.0), and bibliography (index.yaml)
  crosswalks/              book ↔ pi-Base, book ↔ Mathlib, and pinned content ↔ source differences
  open-problems/solutions/ per-problem YAML credit records for Lean-verified open-problem solutions
  bounds-history/          exact-#SAT combinatorial bounds snapshots over time (updated automatically on main)
  row-awards/              per-PR YAML credit records for narrowing combinatorial bounds
AGENTS.md, docs/agents/    the guide for agents (AI or human) working in the repository
content/                   canonical layer: spaces, families, properties, theorems, operators,
                           axioms, consistency regimes, slices, certificates, and open problems
monographs/                LaTeX sources, generators, and series builder (build.py) for Volumes 1–5
                           and WIP monographs
journal/                   standalone, human-readable mathematical papers (LaTeX + immutable PDFs)
rust/                      Rust/Python/WASM first-order query engine (tbe-query-core, -py, -wasm)
lean/
  TopologyByExample/       canonical Lean 4 library on pinned Mathlib: Spaces/, Theorems/,
                           Operators/, Axioms/, Slices/, Forcing/, Cardinals/, OpenProblems/,
                           StudyCertificates/, Crosswalk/, and Wip/ (see lean/README.md)
  HilbertSmith/, Vaught/,  isolated imported Lean proof subpackages used by OpenProblems/Resolved/
  OAI/                     (p-adic Hilbert–Smith, infinitary Vaught counterexample, fixed points)
  Textbooks/               isolated Tier-2 Lake package: Engelking/ and Halbeisen/ (unbridged, unaudited)
notes/                     maintained roadmap (ROADMAP.md), monograph roadmap, open-problems
                           catalogue, and historical working notes (see notes/README.md)
src/topology_by_example/   Python package: source validation, deduction, crosswalks, canonical
                           content, sparse study certificates, construction search, and static site
tools/                     standalone scripts: pick_problem.py, lean_index.py, textbook_import.py,
                           check_catalogue.lean, check_awards.py, new_space.py, ...
tests/                     pytest suite (synthetic fixtures + data-integrity + site + monograph checks)
.github/workflows/         CI: checks.yml (Python + Lean), pages.yml (monograph PDFs + site),
                           bounds-snapshot.yml (automated bounds snapshots), textbooks.yml (Tier-2 textbook builds)
_site/                     generated static site (gitignored; built by topology_by_example.site)
```

The source layers under `data/sources/` are evidence, never truth: they record bare facts from
Steen & Seebach (2nd ed., 1978, double-transcribed and adjudicated into `charts/`) and the pinned
π-Base snapshot faithfully, mistakes included. Disagreements between our Lean-verified content and
the sources are pinned in `data/crosswalks/content--sources/differences.yaml` and shown on the
site's Errata page.

## The site

The published site at [topologybyexample.com][site] is generated from `content/`, `monographs/`,
`journal/`, `notes/open-problems-survey/`, `data/open-problems/solutions/`, and `lean/` by
`topology_by_example.site`:

- A front page introducing the project, curated highlights, and every monograph in the series
  (numbered volumes, companion works, and WIP drafts).
- **Find & query** (`find.html`) and the **Query language handbook** (`query-guide/`): an
  interactive browser-based first-order engine for testing conjectures, searching spaces and
  constructions, and discovering open-problem impact.
- The **Journal** (`journal/index.html`): standalone human-readable mathematical papers with
  immutable versioned PDFs and canonical BibTeX.
- Pages for every space, family, property, theorem, construction, set-theoretic axiom, and
  monograph — with downloadable PDF editions, interactive "Decide a combination" controls,
  property-strength Hasse diagrams, verified ZFC and conditional examples, conditional refutations,
  and remaining frontiers.
- **Progress** (`problems/bounds.html`, `problems/leaderboard.html`, `problems/index.html`,
  `problems/resolved/index.html`, `problems/faq.html`): live combinatorial bounds over time,
  the open-problems desk with per-problem bounties, per-domain indexes, the **Agent FAQ**,
  and the unified **Leaderboard**.
- The full space × property **Grid**, the **Errata** page tracking source disagreements, an
  **About** page, and a syntax-highlighted **Lean library browser** (`lean/index.html`) linking
  every formal result on the site to its Lean statement and proof.
- **Only Lean-verified results appear in a publishing build** (`--strict`; `--drafts` enables local
  review of unformalised material). Mathematics is typeset by vendored MathJax, so the built site
  is completely self-contained and works offline. Every push to `main` builds all monograph PDFs
  and deploys the site to GitHub Pages.

## Building and checking it locally

The Python tooling and site need [uv](https://docs.astral.sh/uv/) (which installs the Python
version in `.python-version`). The Lean project needs [elan](https://github.com/leanprover/elan);
`lean/lean-toolchain` selects the toolchain, and Mathlib comes from its prebuilt cache (about
7.5 GB under `lean/.lake/`; never build Mathlib from source; see [`lean/README.md`](lean/README.md)).
Building monograph PDFs locally requires TeX Live (see [`monographs/README.md`](monographs/README.md)).
A few tests skip unless [Node.js](https://nodejs.org) is installed, a π-Base clone is at
`work/pi-base/data`, or Mathlib has been fetched into `lean/.lake/`.

The essentials, as continuous integration runs them (`.github/workflows/`):

```sh
uv sync
(cd lean && lake exe cache get && lake build --wfail)   # build before checking records
uv run pytest                                          # unit, data-integrity, monograph & site tests
uv run python -m topology_by_example.content check     # content/, grid, slices, source differences
uv run python -m topology_by_example.catalogue          # check claims against the compiled library
uv run python -m topology_by_example.study_replay       # compare SAT projections and replay recipes
uv run tools/check_awards.py [--orphans]              # check awards, or list possible omissions
uv run python monographs/build.py --all --check        # generated monograph LaTeX/BibTeX up to date
uv run python -m topology_by_example.site build --strict   # the site, as published, into _site/
uv run python -m topology_by_example.site serve            # preview at http://127.0.0.1:8000/_site/index.html
```

Common additional commands:

```sh
uv run python monographs/build.py --all --out-dir work/monographs    # compile all monograph PDFs
uv run python -m topology_by_example.site build --strict --out _site --monographs-dir work/monographs
uv run tools/pick_problem.py --bias accessible --format prompt       # sample a formalized open problem
# After the Lean build, discover and replay consequences (docs/theory-pipeline.md)
uv run tools/theory_pipeline.py update --audit
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/lean_index.py build && uv run tools/lean_index.py search --concludes paracompact
(cd lean/Textbooks && lake build --wfail)                            # build Engelking & Halbeisen
uv run python -m topology_by_example.content decide --slice compact-hausdorff --row ...
uv run python -m topology_by_example.content grid                    # every space × property cell
uv run python -m topology_by_example.compare_pibase                  # book vs pi-Base comparison
uv run python -m topology_by_example.pibase_theory --deduce monotonically-normal dieudonne-complete
```

## Contributing

Contributions are welcome — bug fixes, statement audits, missing literature citations, tooling
improvements, new spaces, properties, theorems, prose improvements, and Lean 4 formalisations
(including resolutions of remaining [open problems](https://topologybyexample.com/problems/); see
the [Agent FAQ](https://topologybyexample.com/problems/faq.html) and
[`data/open-problems/solutions/README.md`](data/open-problems/solutions/README.md)). Open a pull
request against `main` with a clear description of the change and the checks you ran.

- **Licensing.** Contributions must be submitted under a licence compatible with this repository's
  licensing ([`LICENSING.md`](LICENSING.md)): Apache-2.0 for code (`lean/`, `src/`, `tests/`,
  `tools/`), CC BY 4.0 for prose, and Apache-2.0 or CC BY 4.0 for structured data (material
  derived from π-Base remains CC BY 4.0 with attribution). Any adapted third-party code must be
  under a compatible licence and documented in `LICENSING.md`.
- **Verification.** Published mathematical results must be checked in Lean (`lake build --wfail`,
  and `lake lint` on the modules you changed), and the Python suite (`uv run pytest`) must pass. Never copy text verbatim
  from copyrighted reference books.
- **AI-assisted contributions.** AI-assisted pull requests are welcome: put **your own name** in
  `Copyright` and `Authors:` for external contributions, disclose which AI tools/models were used
  in the PR description and in any new Lean file's module docstring, and review your changes before
  submitting (see [`AGENTS.md`](AGENTS.md)).

## Licence

Copyright (c) 2026 David R. MacIver. Different parts of the repository are under different
licences; [LICENSING.md](LICENSING.md) is authoritative and gives the details:

- **Code** (`lean/`, `src/`, `tests/`, `tools/`, except vendored third-party code): Apache-2.0.
- **Prose** (documentation, monographs, working notes, and Markdown bodies in `content/`): CC BY 4.0.
- **Our own data** (the front matter in `content/`, the chart transcriptions and the crosswalks):
  Apache-2.0 or CC BY 4.0, at your option.
- **pi-Base**: the snapshot in `data/sources/pi-base/` and anything derived from pi-Base content
  are CC BY 4.0, attributed to pi-Base ([`data/sources/pi-base/NOTICE.md`](data/sources/pi-base/NOTICE.md)).
  pi-Base does not endorse this project.

The books the project cites are not part of the repository and are not redistributed; facts taken
from them are recorded and cited, and their text is not reproduced. Third-party material
(MathJax, code adapted from Mathlib) is listed in LICENSING.md. Licence texts are in
[`LICENSES/`](LICENSES/).
