# Knowledge, Serendipity & Theorem-Mining Tooling

These tools sit above canonical `content/`, the Lean library (`lean/TopologyByExample/`
and Tier-2 bulk textbook imports under `lean/Textbooks/`), and the literature index
(`notes/literature-index/`) so agents and mathematicians do not have to hold the whole
library in context.

All commands are read-only with respect to `content/` and `lean/` (except explicit
`textbook_import.py scaffold`), never compile Mathlib, and support `--format json`.

For automatic rechecking, search and proof generation use the
[theorem pipeline](theory-pipeline.md) after building Lean. It writes JSON,
a SQLite snapshot and replayable Lean files under `work/theory/`.

## 1. Lean signature & concept-dialect index (`tools/lean_index.py`)

Indexes declarations across `canonical`, `wip`, and `textbook` tiers without requiring a
Lean build (stripping proof bodies; cached incrementally in `work/lean-index.json`):

```sh
uv run tools/lean_index.py build
uv run tools/lean_index.py resolve P000030
uv run tools/lean_index.py search --concludes paracompact --assumes regular
uv run tools/lean_index.py digest TopologyByExample.Theorems.Paracompactness
uv run tools/lean_index.py harvest --tier textbook --tier canonical
uv run tools/lean_index.py harvest --operators
```

- `resolve`: translates any canonical ID, Mathlib class, π-Base UID, Steen & Seebach
  property, or bridged textbook name across all dialects, printing bundling warnings.
- `search`: queries by `--concludes`, `--assumes`, `--mentions`, `--name`, `--text`,
  `--kind`, `--tier`, `--book`, `--module`, with automatic dialect expansion.
- `digest`: emits a compact interface-only API card (docstrings + exact signatures,
  zero proof bodies).
- `harvest`: extracts Lean-proved implications over canonical/bridged properties and
  uses SAT to surface **novel** implications that the bounds do not yet use. Private lemmas
  are included (`--public-only` skips them), and hypotheses that state an axiom of
  `content/axioms/` are shown in brackets.
- `harvest --operators`: the same for theorems about an operator of `content/operators/`
  applied to arbitrary spaces. Run both after merging new solutions: a theorem listed here
  narrows the bounds only once it has an `implication` or `transfer` page.
- When compiled `.olean` files are available, `tools/lean_env_export.lean` exports
  kernel-exact elaborated types directly via `lake env lean --run`.

## 2. Two-tier textbook imports (`tools/textbook_import.py`)

See [textbook-imports.md](textbook-imports.md) for the full workflow:

```sh
uv run tools/textbook_import.py audit /path/to/raw-engelking
uv run tools/textbook_import.py scaffold engelking --name "Engelking, General Topology" --from-dir /path/to/raw-engelking
uv run tools/textbook_import.py check lean/Textbooks/Engelking/manifest.yaml
uv run tools/textbook_import.py list
```

## 3. Mathematical neighborhood, what-if oracle & cross-join (`tools/neighborhood.py`)

```sh
uv run tools/neighborhood.py nearest --space sorgenfrey-plane --limit 10
uv run tools/neighborhood.py nearest --profile 'connected,~path-connected,normal'
uv run tools/neighborhood.py what-if --implication 'completely-regular, pseudocompact, countably-paracompact => countably-compact'
uv run tools/neighborhood.py what-if --transfer 'product: arg1=countable, arg2=countable => result=countable'
uv run tools/neighborhood.py cross-join --query 'normal,connected,~path-connected,~metrizable'
```

- `nearest`: finds closest spaces by Hamming distance and inverse-frequency rarity score.
- `what-if`: checks consistency against canonical spaces, SAT redundancy (with minimal
  core), and exact impact (newly deduced unknown cells / base-space reach).
- `cross-join`: intersects a target combination against nearest spaces, the 2,828-entry
  literature index, and the Lean declaration index in one shot.

## 4. Automated sharpness & hypothesis-necessity miner (`tools/sharpness.py`)

For every multi-hypothesis implication theorem, checks whether each hypothesis is
strictly necessary:

```sh
uv run tools/sharpness.py
uv run tools/sharpness.py --property paracompact --search --sources
uv run tools/sharpness.py --implication 'normal, separable => lindelof'
```

Classifies each `(theorem, dropped_hypothesis)` as `sharp` (with simplest canonical
witness or construction recipe), `redundant` (SAT proves the strictly sharper theorem
already follows), `sharp_via_source` (π-Base witness), or `candidate_sharpening`.

## 5. Operator transfer & implication conjecture miner (`tools/mine_conjectures.py`)

```sh
uv run tools/mine_conjectures.py transfers --operator product --same-property-only
uv run tools/mine_conjectures.py implications --group further-compactness --try-refute --sources
uv run tools/mine_conjectures.py implications --study s1 --max-premises 2 --try-refute
```

- `transfers`: uses a Role-SAT encoding of all canonical implications and existing
  transfer clauses plus recorded/probed operator instances to mine novel candidate
  preservation, creation, and reflection rules.
- `implications`: mines minimal unrefuted, unentailed implications over a study,
  property group, or custom property list; `--try-refute` runs bounded construction
  search to automatically refute false conjectures with Lean-exportable counterexamples.

## 6. Living conceptual field guides (`tools/gen_field_guides.py`)

```sh
uv run tools/gen_field_guides.py --out work/field-guides
```

Generates four compact Markdown cheat-sheets (`operator-matrix.md`, `space-taxonomy.md`,
`property-atlas.md`, `gaps-and-serendipity.md`) for fast session orientation.

## 7. Open-problem candidate batch mining & triaged admission (`tools/expand_open_problems.py`)

Combines all mining sources into a pre-filtered candidate batch for LLM/mathematician
triage, then validates and admits hard survivors into `FrontierMined/Admissions.lean` and
`notes/open-problems-survey/catalogue.json`:

```sh
uv run tools/expand_open_problems.py mine --format prompt -o work/triage-prompt.md
uv run tools/expand_open_problems.py mine --source problems --source frontier --source sharpness --cross-join --format json -o work/candidates.json
uv run tools/expand_open_problems.py admit work/decisions.json --dry-run
uv run tools/expand_open_problems.py admit work/decisions.json
```

- `mine`: pulls from unformalized `content/problems/` cells, mature sparse-study
  minimal frontiers, `tools/sharpness.py` candidate sharpenings, ambient-aware
  `tools/mine_conjectures.py implications`, and operator `transfers`; deduplicates
  against `catalogue.json` and the modules in `FrontierMined/`
  (including SAT equivalence), runs
  bounded `ConstructionSearch` + fast depth-1 unary/`sum` refutations + π-Base checks,
  flags partial-profile near-miss spaces already in `content/spaces/`, and synthesizes
  draft Lean 4 `Prop` declarations.
- Easy candidates knocked out during triage go directly into `content/` + `lean/`
  (where the canonical theory absorbs them so they never resurface, without needing a
  separate rejection ledger).
- `admit`: validates triaged `"admit"` entries (tier/score band, domain, logical type,
  no duplicate Lean names), inserts missing `public import`s, appends wrapped Lean 4
  `Prop` definitions to `FrontierMined/Admissions.lean`, allocates sequential `TBE-OP-XXXX` IDs,
  and updates `catalogue.json` + summary counters.

Mining proposes drafts. Review the statement before admission and use `admit --dry-run`
to preview the batch. Once admitted, edit the definitions directly. No check compares
them against their drafts. `frontier_closure.py admit` allocates fresh files for each batch.

The catalogue records each statement's defining module, file and line. Moving a group of statements
into a new file under `FrontierMined/` preserves their namespace. Publicly import
the file from `OpenProblems.lean` and update the locations in the catalogue.
