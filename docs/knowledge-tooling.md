# Knowledge, Serendipity & Theorem-Mining Tooling

These tools sit above canonical `content/`, the Lean library (`lean/TopologyByExample/`
and Tier-2 bulk textbook imports under `lean/Textbooks/`), and the literature index
(`notes/literature-index/`) so agents and mathematicians do not have to hold the whole
library in context.

All commands are read-only with respect to `content/` and `lean/` (except explicit
`textbook_import.py scaffold`), never compile Mathlib, and support `--format json`.

## 1. Lean signature & concept-dialect index (`tools/lean_index.py`)

Indexes declarations across `canonical`, `wip`, and `textbook` tiers without requiring a
Lean build (stripping proof bodies; cached incrementally in `work/lean-index.json`):

```sh
uv run tools/lean_index.py build
uv run tools/lean_index.py resolve P000030
uv run tools/lean_index.py search --concludes paracompact --assumes regular
uv run tools/lean_index.py digest TopologyByExample.Theorems.Paracompactness
uv run tools/lean_index.py harvest --tier textbook --tier canonical
```

- `resolve`: translates any canonical ID, Mathlib class, π-Base UID, Steen & Seebach
  property, or bridged textbook name across all dialects, printing bundling warnings.
- `search`: queries by `--concludes`, `--assumes`, `--mentions`, `--name`, `--text`,
  `--kind`, `--tier`, `--book`, `--module`, with automatic dialect expansion.
- `digest`: emits a compact interface-only API card (docstrings + exact signatures,
  zero proof bodies).
- `harvest`: extracts Lean-proved implications over canonical/bridged properties and
  uses SAT to surface **novel** implications not yet entailed by `content/theorems/`.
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
