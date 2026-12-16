# Topology by Example

[![Checks][checks-badge]][checks] [![Pages][pages-badge]][pages]

A formalised, modernised and vastly expanded successor to Steen & Seebach's *Counterexamples in
Topology*. [Lean 4](https://lean-lang.org) and [Mathlib](https://github.com/leanprover-community/mathlib4)
verify the original claims. Python derives the grid and checks study witnesses against SAT
enumeration. The [verification guide](docs/verification.md) explains what each check establishes.

What began as a formalised counterexample catalogue has grown into a multi-volume mathematical
library and research programme spanning **731 topological spaces**, **302 properties**, **3,250
theorems**, **13 Lean-backed LaTeX monographs**, a **187,000-line countable-transitive-model
forcing and independence library** (15 models of ZFC, including Gödel's $L$, Laver, and
Baumgartner's $\mathsf{PFA}$ model), a **cardinal-functions classification library**, a public
**6,600-problem formalized open-problems desk** (1,678 recorded solutions), and **two full
formalised textbooks** (Engelking's *General Topology* and Halbeisen's *Combinatorial Set Theory*).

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

Contributions are welcome — including Lean 4 proofs for any of the 4,900+ remaining open problems
on the [Open Problems desk](https://topologybyexample.com/problems/). See
[Contributing](#contributing) below.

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

The long-term aim is a machine-checked "complete theory" of topology over chosen collections of
properties and cardinal invariants: for any combination of properties (either over arbitrary
topological spaces or inside focused categories such as compact Hausdorff spaces, Polish spaces,
or $T_0$ / domain-theoretic spaces), the project provides either a verified example space
realising it, a proof that no such space exists, a conditional resolution under explicit
set-theoretic axioms backed by formal forcing consistency, or an honestly documented open
frontier.

The real product is three interlocking bodies of verified knowledge:
- **studies of individual spaces and constructions:** which properties hold, with proofs, and
  for a property independent of ZFC, exactly which set-theoretic conditions decide it;
- **theorems relating properties and cardinal invariants:** each with the set-theoretic axioms it
  needs, backed by formal forcing models certifying consistency and independence;
- **focused monographs and an open-problems desk:** versioned, data-backed LaTeX volumes paired
  with interactive web companions, and a kernel-checked catalogue of open problems in pure
  topology.

The familiar space × property table (true / false / independent / currently unknown) is an index
derived from these, not the end product.

## What is in the repository today

### 1. The *Topology by Example* Monograph Series (`monographs/`)

Self-contained, semantically versioned LaTeX monographs whose tables, diagrams, witness lists,
and bibliographies are generated directly from the verified data and built into PDFs on every
deployment to the site (`monographs/README.md`):

- **Volume 1 — *Separation, Connectedness, and Covering*** (`01-separation-connectedness-covering`,
  v0.3.3): **Complete** classification of 30 central properties of general topology. 104 exclusion
  theorems reduce the space of profiles to 1,467 realisable combinations — **1,448 realised in
  ZFC** and **19 conditional** under $\mathsf{CH}$ or a normal binary Souslin tree.
- **Volume 2 — *Compact Hausdorff Spaces*** (`02-compact-hausdorff`, v0.17.3): Ambient compact
  Hausdorff classification of 28 cardinal, convergence, hereditary, Banach-space (Corson,
  Eberlein, Rosenthal, Valdivia), Stone-duality ($F$-space, extremally disconnected), and
  structural properties. Unconditional ZFC implications leave 598 candidates: **462 (77.3%)
  formally resolved** (189 ZFC + 273 conditional), closing all 1,568 size-$\le 2$ combinations
  and 10 complete structural layers. All 136 candidates without certified witnesses have conditional
  exclusions, including 9 relative to a supercompact cardinal.
- **Volume 3 — [*Finite T0 Spaces*](monographs/03-finite-t0-spaces/)** studies order,
  homotopy and the classification of 32 properties.
- **Volume 4 — [*Cardinal Functions of Topological Spaces*](monographs/04-cardinal-functions/)**
  develops fifteen functions, including their finite values without a countable minimum.
  It gives necessary and sufficient conditions for finite profiles and accounts for 2,854
  orders of the Classic Six on infinite Hausdorff spaces. Exactly 304 occur under GCH,
  with 303 unconditional constructions. The [web companion](https://topologybyexample.com/cardinals/)
  compares individual spaces and indexes orders by hypotheses, examples and exclusions.
- **Companion Work — *Set Theory by Example*** (`companions/set-theory-by-example`, v0.5.0):
  Develops cardinal characteristics and van Douwen's diagram ($\mathfrak{p}, \mathfrak{t},
  \mathfrak{b}, \mathfrak{d}, \mathfrak{s}, \mathfrak{r}, \mathfrak{a}$), $\Delta$-systems,
  $\diamondsuit$-to-Souslin, $\mathsf{MA}$, Ketonen's $P$-point theorem, Luzin sets, internal
  $H(\theta)$, Axiom A, Laver forcing, countable-support iterated proper forcing with Shelah's
  preservation theorem, and internal ultrapowers with Laver's diamond. Constructs **15 flagship
  countable transitive models of ZFC** (including Gödel's $L$ with $\diamondsuit_{\mathrm{stat}}$,
  the Souslin-preserving $\sigma$-centred NSV model, the Laver model, and Baumgartner's full
  $\mathsf{PFA}$ model from a supercompact cardinal), verifies **257/330 cells** of their
  simultaneous-satisfiability matrix, proves syntactic ZFC independence for **19 core axioms**, and
  certifies **all 16 joint consistency regimes** in `content/consistency.yaml`, including the
  joint PFA and tower-number regime relative to a supercompact cardinal.
- **Work-in-progress monographs (`monographs/wip/`):**
  - ***Non-Hausdorff Topology and Domain Theory*** (`non-hausdorff-domain-theory`, v0.7.1): 23
    properties of $T_0$ spaces (1,426 / 1,510 candidates witnessed in ZFC, 0 unresolved pairs,
    6 complete layers), formalising Hofmann–Mislove, Hofmann–Lawson, Xi–Lawson, Erné's ABC,
    Day–Kelly exponentiability, Nachbin–Hochster patch duality, and Kleene's fixed-point theorem.
  - ***Polish Spaces*** (`polish-spaces`, v0.5.1): 31 properties under the ambient Polish
    hypothesis (2,660 candidates, 262 ZFC witnesses across all 6 dimension strata), formalising
    Herrlich's orderability, Brouwer & Alexandroff–Urysohn characterisations, Hurewicz–Tumarkin,
    Whyburn, Ungar/Effros, Milnor's hairy ball, Keller's homogeneity of the Hilbert cube, Bing's
    homogeneity of the pseudo-arc, Rubin–Schori–Walsh, and Pol's compactum.
  - ***Homeomorphism Groups*** (`homeomorphism-groups`, v0.13.0): 23 properties of
    $\mathrm{Homeo}(X)$ for $T_0$ spaces (Arens's compact-open group theorems, Ford's strong
    local homogeneity, CDH orbit and stabiliser obstructions, van Mill’s Boolean group, 203 ZFC witnesses among 3,257 candidates).
  - ***[Weak Separation and Compact Subsets](monographs/wip/weak-separation/)*** (v0.2.0)
    studies 15 properties of arbitrary spaces. All 420 signed pairs are decided.
    Of 249 candidate profiles, 218 have ZFC constructions. Diamond supplies all 31 others,
    ten of which are excluded under PFA together with $\mathfrak t=\mathfrak c$.
  - ***Compact Connected CW-Complexes*** (`compact-connected-cw-complexes`, v0.1.1): 19 algebraic,
    dimensional, and symmetry properties under the ambient compact connected CW-complex hypothesis
    (1,228 candidates, 16 ZFC witnesses, Hurewicz and Mayer–Vietoris homology obstructions, and
    1-dimensional finite connected graph classification).
  - ***Other Properties*** (`other-properties`, v0.3.1): 26-property consolidation of the six
    earlier foundational studies (3,171 ZFC + 51 conditional out of 5,226 candidates).

### 2. The Canonical Catalogue (`content/`)

`content/` holds our canonical definitions, space studies, theorems, axioms, operators, and
monograph-backed classifications (schema in [`content/README.md`](content/README.md)):

- **731 spaces** (684 individual spaces + 13 parameterised families covering 47 rows), **302
  properties** (68 main, 234 supporting), **3,250 theorems**, **16 constructions/operators**,
  **21 set-theoretic axioms** (with 16 formally certified joint-consistency regimes), **10
  in-depth grid/monograph open questions**, and **86 pinned source differences** against Steen &
  Seebach and π-Base.
- Every theorem and asserted value carries a verification status (`claimed`, `proved`, or `lean`);
  the published site shows **only Lean-verified results**. Derived values are never stored; the
  tooling deduces them with full derivations.
- **Partial space profiles** are supported: adding a space does not require settling every
  property outside its target study. Unsettled cells appear honestly as "currently unknown" rather
  than being conflated with researched open problems.

### 3. Open Problems Desk & Leaderboard (`lean/TopologyByExample/OpenProblems/`, `data/open-problems/`)

A public, Lean-verified open-problems desk for pure topology ([browse on the
site](https://topologybyexample.com/problems/)):

- **6,600 formalized open problems** across 10 domains (set-theoretic topology, continua &
  dimension, $C_p$-theory, $\beta\mathbb{N}$ & ultrafilters, topological groups, cardinal
  invariants, selection principles, general & ordered topology, compacta & homogeneity, and
  automated frontier-mined conjectures) in `notes/open-problems-survey/catalogue.json` and
  `lean/TopologyByExample/OpenProblems/`.
- **1,678 resolutions** recorded in `data/open-problems/solutions/` (420 literature
  formalisations, 778 proofs, 450 disproofs and 30 independence results), aggregated automatically onto the public leaderboard.
- Built-in CLI sampler for humans and AI agents:
  ```sh
  uv run tools/pick_problem.py --bias accessible --type zfc --format prompt
  ```
  Each resolved problem lives in its own file under `data/open-problems/solutions/<ID>.yaml` and
  a new module under `lean/TopologyByExample/OpenProblems/Resolved/`, so concurrent PRs never conflict.

### 4. Formalised Textbook Foundations (`lean/Textbooks/`)

Two complete Tier-2 textbook formalisations compiled with zero `sorry` and zero extra axioms
against the pinned Mathlib snapshot (built in a separate Lake package; see
[`docs/textbook-imports.md`](docs/textbook-imports.md)):

- **Engelking** (`lean/Textbooks/Engelking/`): *General Topology* (revised ed., 1989), Chapters
  1–8 — 87 consolidated modules, ~159,000 lines, 8,636 declarations.
- **Halbeisen** (`lean/Textbooks/Halbeisen/`): *Combinatorial Set Theory* (3rd ed.), all 29
  chapters — 67 consolidated modules, ~96,000 lines, 3,318 declarations.

Combined with `lean/TopologyByExample/` (~2.68M lines across 5,817 modules) and its imported
proof subpackages (`HilbertSmith/`, `Vaught/`, `OAI/`: ~333k lines across 1,266 modules), the
repository holds over **3.26 million lines of Lean 4**.

## Authorship

This project is primarily AI-authored. The initial work was written by Claude (Anthropic), with
subsequent contributions by Codex (OpenAI) and Gemini (Google). All work under the direction of
David R. MacIver, who reviews the work and is responsible for it. External community
contributions are credited to their respective authors.

## Layout

```
data/
  sources/                 source layers: Steen & Seebach 2e charts (double-transcribed),
                           pinned pi-Base snapshot (CC BY 4.0), and bibliography (index.yaml)
  crosswalks/              book ↔ pi-Base, book ↔ Mathlib, and pinned content ↔ source differences
  open-problems/solutions/ per-problem YAML credit records for Lean-verified open-problem solutions
AGENTS.md, docs/agents/    the guide for agents (AI or human) working in the repository
content/                   canonical layer: spaces, families, properties, theorems, operators,
                           axioms, consistency regimes, slices, certificates, and open problems
monographs/                LaTeX sources, generators, and series builder (build.py) for Volumes 1–2,
                           Companion Work (Set Theory by Example), and WIP monographs
lean/
  TopologyByExample/       canonical Lean 4 library on pinned Mathlib: Spaces/, Theorems/,
                           Operators/, Axioms/, Slices/, Forcing/, Cardinals/, OpenProblems/,
                           Generated/, Crosswalk/, and Wip/ (see lean/README.md)
  HilbertSmith/, Vaught/,  isolated imported Lean proof subpackages used by OpenProblems/Resolved/
  OAI/                     (p-adic Hilbert–Smith, infinitary Vaught counterexample, fixed points)
  Textbooks/               isolated Tier-2 Lake package: Engelking/ and Halbeisen/
notes/                     maintained roadmap (ROADMAP.md), monograph roadmap, open-problems
                           catalogue, and historical working notes (see notes/README.md)
src/topology_by_example/   Python package: source validation, deduction, crosswalks, canonical
                           content, sparse study certificates, construction search, and static site
tools/                     standalone scripts: pick_problem.py, lean_index.py, textbook_import.py,
                           check_catalogue.lean, check_awards.py, new_space.py, ...
tests/                     pytest suite (synthetic fixtures + data-integrity + site + monograph checks)
.github/workflows/         CI: checks.yml (Python + Lean), pages.yml (monograph PDFs + site),
                           textbooks.yml (path-filtered Tier-2 textbook builds)
_site/                     generated static site (gitignored; built by topology_by_example.site)
```

The source layers under `data/sources/` are evidence, never truth: they record bare facts from
Steen & Seebach (2nd ed., 1978, double-transcribed and adjudicated into `charts/`) and the pinned
π-Base snapshot faithfully, mistakes included. Disagreements between our Lean-verified content and
the sources are pinned in `data/crosswalks/content--sources/differences.yaml` and shown on the
site's Errata page.

## The site

The published site at [topologybyexample.com][site] is generated from `content/`, `monographs/`,
`notes/open-problems-survey/`, `data/open-problems/solutions/`, and `lean/` by
`topology_by_example.site`:

- A front page introducing the project, live counts, curated highlights, and every monograph in
  the series (numbered volumes, companion works, and WIP drafts).
- Pages for every space, family, property, theorem, construction, set-theoretic axiom, and
  monograph — with downloadable PDF editions, interactive "Decide a combination" controls,
  property-strength Hasse diagrams, verified ZFC and conditional examples, conditional refutations,
  and remaining frontiers.
- The interactive **Open Problems desk**, per-domain indexes, **Agent FAQ**, and live
  **Leaderboard**.
- The full space × property **Grid**, the **Errata** page tracking source disagreements, an
  **About** page, and a syntax-highlighted **Lean library browser** (`lean/index.html`) linking
  every result on the site straight to its formal Lean statement and proof.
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
(cd lean && lake exe cache get && lake build --wfail && lake lint)   # build before checking records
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

Contributions are welcome — bug fixes, tooling improvements, new spaces, properties, theorems,
prose improvements, and Lean 4 formalisations (including resolutions of any of the 6,416
formalized [open problems](https://topologybyexample.com/problems/); see the
[Agent FAQ](https://topologybyexample.com/problems/faq.html) and
[`data/open-problems/solutions/README.md`](data/open-problems/solutions/README.md)). Open a pull
request against `main` with a clear description of the change and the checks you ran.

- **Licensing.** Contributions must be submitted under a licence compatible with this repository's
  licensing ([`LICENSING.md`](LICENSING.md)): Apache-2.0 for code (`lean/`, `src/`, `tests/`,
  `tools/`), CC BY 4.0 for prose, and Apache-2.0 or CC BY 4.0 for structured data (material
  derived from π-Base remains CC BY 4.0 with attribution). Any adapted third-party code must be
  under a compatible licence and documented in `LICENSING.md`.
- **Verification.** Published mathematical results must be checked in Lean (`lake build --wfail`
  and `lake lint`), and the Python suite (`uv run pytest`) must pass. Never copy text verbatim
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
