# Parcel S8: fans and their one-point compactifications

Brief for one agent. Size: **medium–large** (three countable spaces and three one-point compactifications;
several medium cells). Depends on: parcel T2 (the one-point compactification's countability transfer) and
parcel T3 (T643 for the metric fan's complete metrizability, T439 for the sequential compactness of two OPC
rows); if T3 reports that it dropped T439 or T643, prove those cells directly (the arguments are below).
**Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/arens-fort-space/` and the
one-point compactification operator and transfers; research §1.3, §4.

## Base rows (Lean in `Wip/Fans.lean`)

| id | π-Base / book | definition | Lean |
|---|---|---|---|
| `metric-fan` | S202 / – | {(0, 0)} ∪ {(1/m, 1/(mn)) : m, n ≥ 1} ⊆ ℝ² | a named subtype of `ℝ × ℝ` (a `def` with its instances; never a long set-builder in the YAML) |
| `sequential-fan` | S131 / – | ω × ω ∪ {∞}, points of ω × ω isolated, neighbourhoods of ∞ omitting finitely many points of each column | `Option (ℕ × ℕ)` with that neighbourhood filter |
| `arens-space` | S156 / – | Arens's S₂: (ω × ω) ∪ ({∞} × ω) ∪ {∞′} (π-Base's definition) | a type with `generateFrom` |

Values (proposed; check with `remaining`):

- `metric-fan`: metrizable (instance); *countable*, *almost discrete* **e**; ¬weakly locally compact **e–m**
  (every neighbourhood of the vertex contains points (1/m, 1/(mn)) converging in ℝ² to (1/m, 0), off the fan).
  Completely metrizable from T643 (or directly: a countable scattered metrizable space; or the explicit
  ultrametric).
- `sequential-fan`: *countable*, *almost discrete*, totally separated **e**; *Fréchet–Urysohn* **m**; ¬first
  countable **e–m** (diagonal argument).
- `arens-space` (not almost discrete): *countable*, scattered, totally separated **e**; paracompact **e–m**
  (regular and Lindelöf; or directly); *¬Fréchet–Urysohn* **m** (∞′ is in the closure of ω × ω but no
  sequence in ω × ω converges to it); *¬sequentially discrete* **e**.

## Constructed rows

| id | construction | π-Base / book | direct cells |
|---|---|---|---|
| `opc-metric-fan` | `one-point-compactification(metric-fan)` | S185 / – | second countable **m** (neighbourhoods of the new point are complements of compact closed subsets of the fan; describe those), semiregular **m**, ¬extremally disconnected **e–m** |
| `opc-sequential-fan` | `one-point-compactification(sequential-fan)` | S97 / 99 | semiregular **m**, ¬extremally disconnected **e–m**; sequentially compact from T439 with countability (else **m**: a sequence with infinitely many values in one column has a subsequence converging to ∞, otherwise one converging to the new point) |
| `opc-arens-fort` | `one-point-compactification(arens-fort-space)` | S165 / – | ¬semiregular **m**, ¬extremally disconnected **m**; sequentially compact from T439 (else **m**) |

The book's #99 ("maximal compact topology") is π-Base's S97: check that the book's description is this space
before giving `--book 99`. The arguments of the constructed rows are your staged base rows (and
`arens-fort-space`, which lacks the `nonempty` condition; the integrator adds it; list affected cells).

Results: metric fan: π-Base's two descriptions (a plane subset and a filter fan) agree (m); not locally compact
at the vertex (e, if more than the row). Sequential fan: Fréchet–Urysohn but not first countable (e, if more
than the row). Arens space: sequential but not Fréchet–Urysohn (m; needs the secondary property
`sequential`).

## Working conditions (every parcel of batch 2)

- **No commits.** The coordinator commits. Leave your files in the working tree and list every file you
  created or changed in your hand-back.
- **Records only under `staging/`**: `staging/spaces/<id>/`, `staging/families/<id>/`, and general theory in
  `staging/theory/<parcel>/` (`properties/`, `theorems/`, `operators/` once parcel R lands, and a
  `conditions.yaml` holding only entries to add). Never edit `content/`, `data/`, the generated Lean files,
  `lean/TopologyByExample.lean` or `lean/README.md`; what those need goes in your hand-back for the
  integrator.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`),
  with Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module
  docstring (CLAUDE.md, "AI authorship"). **Build only your own modules**: `(cd lean && lake build
  TopologyByExample.Wip.<Name>)`; never the whole library, never Mathlib from source. No errors, no warnings,
  no `sorry`, standard axioms only; Mathlib style; every declaration documented. Another parcel's build may
  hold the lake lock for a while: wait.
- **Scaffolding**: `uv run tools/new_space.py <id> --name "…" --pibase S… --book N …`. Whenever you give
  `--pibase`, give `--book` explicitly too (`--book ''` for none): the tool otherwise fills the book number in
  from the crosswalk, which is wrong for some spaces. Check every cross-id it writes.
- **Each asserted value is a named Lean statement of the property's content expression** (the `lean:` field
  of `content/properties/<property>.md`, with `X` replaced by the space's Lean type), recorded as `status:
  lean` with `lean: <declaration>`, or `lean: instance` where instance search proves it. Facts of secondary
  properties likewise.
- **Assert the minimal set.** The brief proposes a set; `uv run python -m topology_by_example.remaining <id>`
  on your staged row shows what is still unsettled and what is redundant. Prefer the strongest natural
  negative fact; record a secondary fact where it factors a proof; never store a derived value; a general
  argument is a theorem (stage it, or report it), not part of a value proof.
- **Sources are claims.** If a value in this brief or in a source is wrong, prove the truth and report it with
  the argument; never force a value to agree. A cell you cannot settle is reported, never guessed.
- **Homeomorphic spaces share a row.** If a space you are adding turns out homeomorphic to a row we have (or
  to another row of this batch), stop and report instead of making a second page.
- **Before handing back**: `uv run tools/new_space.py <id> --check` for each row (no unsettled cell and no
  problem about your space; source differences to pin are listed, not fixed); then **run the real generator
  on a scratch copy** and build its output, because the statement shapes the generator writes (universes,
  binders, how a condition is bound, a type pasted into `example`) have broken hand-tested code before:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp -R staging/spaces/<id> "$tmp/content/spaces/"            # each of your rows (and staged arguments)
  cp -R staging/families/<family> "$tmp/content/families/"     # a staged family, if any
  cp staging/theory/<parcel>/theorems/*.md "$tmp/content/theorems/"   # staged theory your rows use
  # (likewise properties/, operators/; append a staged conditions.yaml's entries to $tmp/content/conditions.yaml)
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # the generated file imports the hand-written library, not Wip/: add after its imports
  #   public import TopologyByExample.Wip.<Name>     (each of your modules)
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  Fix your own records or Lean until it builds; if the generator itself seems wrong, report it. Delete the
  scratch file before handing back.
- **Prose**: definitions, descriptions and results to `content/STYLE.md` (draft quality is fine: a Sonnet pass
  polishes and an Opus pass checks the mathematics later), with references in `references`, never inline.
  Results have `## Statement` (exactly what the Lean declaration says) and `## Proof`.
- **Hand-back**: rows finished; for each, the values asserted with their declarations, facts, results; what
  differs from this brief or the sources and why; staged theory your rows use; anything the integrator must
  do in shared files.

## Done when

`--check` clean for the six rows, Wip clean, scratch generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
