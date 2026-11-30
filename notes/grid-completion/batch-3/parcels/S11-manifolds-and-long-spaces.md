# Parcel S11: the real projective plane, the long circle and the altered long ray

Brief for one agent. Size: **medium**. Depends on: nothing. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/sphere/`, `content/spaces/open-long-ray/`, `content/spaces/long-ray/`, `content/spaces/closed-long-ray/` and `lean/TopologyByExample/Spaces/LongRay.lean` (the path lemma, the order-topology set-up); Mathlib `Mathlib/Topology/Algebra/Projectivization.lean`; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The rows

**`real-projective-plane`** (S168; `--pibase S000168 --book ''`): base row, Lean `ℙ ℝ (EuclideanSpace ℝ (Fin 3))` with
`Projectivization.instTopologicalSpace` [ML] (a named `abbrev`). *Expected*: homeomorphic to π-Base's quotient of the
sphere by antipodes (standard; a result, m). Values: compact (e: the continuous image of the sphere), **T₂** (m: the
work of the row), completely metrizable (m: compact T₂ second countable, Urysohn's metrization [ML]), path connected (e),
locally path connected (m: the quotient map from the nonzero vectors is open [ML: `isOpenQuotientMap_mk'`]); *¬finite*
(e). Same predicted row as the sphere, the circle and others: no comparison in the description unless proved.

**`long-circle`** (S196; `--construction "one-point-compactification(open-long-ray)" --pibase S000196 --book ''`):
constructed row. *Verified* by a standard argument: π-Base's long circle (the closed long ray with its ends identified)
is compact Hausdorff, and a compact Hausdorff space is the one-point compactification of the complement of a
non-isolated point, here the open long ray; prove π-Base's description as a result (m). Direct values (the transfers do
the rest): completely normal (m: a space is completely normal when every open subspace is normal; a proper open subset
misses a point p ≠ ∞ and lies in L ∖ {p}, which is *linearly orderable* (order (p, end) < ∞ < (start, p)), and L is
compact Hausdorff); ¬first countable (e, at ∞); path connected (m: ∞ is the limit of the short end; arcs [ε, x] by
batch 2's path lemma); locally connected (m: a basic neighbourhood of ∞ is two rays joined at ∞); ¬locally path
connected (e–m: a path from ∞ to a point y of the long end within such a neighbourhood would have an image containing
[y, end), which is not metrizable). Sequentially compact derives (sources silent) — check that `remaining` agrees.

**`altered-long-ray`** (#47, S40; `--pibase S000040 --book 47`): the long ray with a point ∞ whose neighbourhoods
contain {∞} ∪ (ω₁ ∖ α) × (0, 1). Lean: `Option LongRay` with the generated topology. Values: functionally Hausdorff (m),
sequentially compact (m), connected (e–m), second category (m); ¬regular (e: ∞ and the closed set of the points
(β, 0)); **¬semiregular** (m [own: sources silent]: a regular open set containing ∞ contains points (γ, 0), which no
basic neighbourhood of ∞ does); ¬path connected (m: the path lemma); ¬ccc (e); ¬locally connected (m); ¬totally path
disconnected (e).

## Own theory

ℝP²: the quotient of the sphere by antipodes (m). Long circle: the closed long ray with ends identified (m). Altered
long ray: not regular at ∞ (e).

## Rules learned in batches 1 and 2 (they apply to every row above)

- **Homeomorphic spaces share one row and one page**, whether or not we prove the homeomorphism (a classical
  homeomorphism may be stated as a classical theorem with a verified reference). If a space you are adding turns
  out homeomorphic to a row we have, or to another row of this batch, stop and report instead of making a second
  page. Spaces with the **same row** that are not homeomorphic get separate pages.
- **Sources are claims, and so is this brief.** Batch 2's plan was wrong three times about structure (a
  construction, an expected new row, a transfer). Check every structural claim marked *expected* before you build
  on it; prove every value; a value of this brief or of a source that is false is reported with the argument,
  never forced; a cell you cannot settle is reported with where it stands (what you proved, what is missing).
- **Descriptions are where the errors were.** Batch 2's independent checks found no error in any Lean-backed
  statement but several false or unsupported sentences in page descriptions. A description may state only the
  page's own values, things proved on the page (its results), and things proved on a linked page, plus classical
  homeomorphisms stated as such with a verified reference. **No claim that two spaces are not homeomorphic unless a
  result proves it**; no "unlike X" comparison that is not a pair of proved values. Where this brief notes that a
  row has the same row as an existing space, the description says nothing comparing them unless you prove it.

## Working conditions (every parcel of batch 3)

- **No commits.** The coordinator commits. Leave your files in the working tree and list every file you created
  or changed in your hand-back.
- **Records only under `staging/`**: `staging/spaces/<id>/`, `staging/families/<id>/`, and general theory in
  `staging/theory/<parcel>/` (`properties/`, `theorems/`, `operators/`, and a `conditions.yaml` holding only entries
  to add). Never edit `content/`, `data/`, the generated Lean files, `lean/TopologyByExample.lean` or
  `lean/README.md`; what those need goes in your hand-back for the integrator.
- **Lean only in your own `lean/TopologyByExample/Wip/<Name>.lean`** (module `TopologyByExample.Wip.<Name>`), with
  Mathlib's header (`Authors: David R. MacIver`) and the AI-disclosure paragraph at the end of the module docstring
  (CLAUDE.md, "AI authorship"). **Build only your own modules**: `(cd lean && lake build
  TopologyByExample.Wip.<Name>)`; never the whole library, never Mathlib from source. No errors, no warnings, no
  `sorry`, standard axioms only; Mathlib style; every declaration documented. Another parcel's build may hold the
  lake lock for a while: wait.
- **Scaffolding**: `uv run tools/new_space.py <id> --name "…" --pibase S… --book N …`. Whenever you give
  `--pibase`, give `--book` explicitly too (`--book ''` for none): the tool otherwise fills the book number in from
  the crosswalk, which is wrong for some spaces. Check every cross-id it writes.
- **Each asserted value is a named Lean statement of the property's content expression** (the `lean:` field of
  `content/properties/<property>.md`, with `X` replaced by the space's Lean type), recorded as `status: lean` with
  `lean: <declaration>`, or `lean: instance` where instance search proves it. Facts of secondary properties
  likewise. Keep every Lean type a named `def` (never a long set-builder in the YAML).
- **Assert the minimal set.** The brief proposes a set; `uv run python -m topology_by_example.remaining <id>` on your
  staged row shows what is still unsettled and what is redundant. Prefer the strongest natural negative fact;
  record a secondary fact where it factors a proof; never store a derived value; a general argument is a theorem
  (stage it if this brief makes you its owner, or report it), not part of a value proof.
- **Staged theory of other parcels** (T1's secondary properties and implications, T2's product transfers) is loaded
  by `remaining` and `--check` from `staging/theory/`; if a record you need is not there yet, assert the main value
  directly for now and switch to the fact when it appears (say which in your hand-back).
- **Before handing back**: `uv run tools/new_space.py <id> --check` for each row (no unsettled cell and no problem
  about your space; source differences to pin are listed, not fixed); then **run the real generator on a scratch
  copy** and build its output, because the statement shapes the generator writes (universes, binders, how a
  condition is bound, a type pasted into `example`) have broken hand-tested code before:

  ```sh
  tmp=$(mktemp -d)
  cp -R content "$tmp/content"
  cp -R staging/spaces/<id> "$tmp/content/spaces/"            # each of your rows (and staged arguments)
  cp -R staging/families/<family> "$tmp/content/families/"     # a staged family, if any
  cp staging/theory/*/theorems/*.md "$tmp/content/theorems/"   # staged theory your rows use
  # (likewise properties/, operators/; append staged conditions.yaml entries to $tmp/content/conditions.yaml)
  uv run tools/gen_content_check.py --content "$tmp/content" \
      --output lean/TopologyByExample/Wip/Scratch<Parcel>.lean --slice-output "$tmp/SliceCheck.lean"
  # the generated file imports the hand-written library, not Wip/: add after its imports
  #   public import TopologyByExample.Wip.<Name>     (each of your modules, and the staged theory's)
  (cd lean && lake build TopologyByExample.Wip.Scratch<Parcel>)
  rm lean/TopologyByExample/Wip/Scratch<Parcel>.lean
  ```

  Fix your own records or Lean until it builds; if the generator itself seems wrong, report it. Delete the scratch
  file before handing back.
- **Prose**: definitions, descriptions and results to `content/STYLE.md` (draft quality is fine: a Sonnet pass
  polishes and an Opus pass checks the mathematics later), with references in `references`, never inline. Results
  have `## Statement` (exactly what the Lean declaration says) and `## Proof`.
- **Hand-back**: rows finished; for each, the values asserted with their declarations, facts, results; what differs
  from this brief or the sources and why (with the argument); cells that resisted and where they stand; staged theory
  your rows use; anything the integrator must do in shared files.

## Done when

`--check` clean for every row, Wip clean, the scratch generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
