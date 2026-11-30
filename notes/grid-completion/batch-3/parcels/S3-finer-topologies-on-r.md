# Parcel S3: three finer topologies on ℝ (countable complement extension, deleted sequence of intervals, ℝ with a cocountable point)

Brief for one agent. Size: **medium**. Depends on: T1 for the fact `submetrizable` (assert functionally Hausdorff directly until it is staged). **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/k-topology/`, `content/spaces/cocountable-reals/`, `content/spaces/rationals-open-extension/`; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The rows (all base)

**`countable-complement-extension`** (#63, S55; `--pibase S000055 --book 63`): ℝ with the join of the Euclidean and
cocountable topologies (in Mathlib's order the infimum `instTopologicalSpaceReal ⊓ …`). Its open sets are exactly
U ∖ C, U Euclidean open and C countable [own: by hereditary Lindelöfness of ℝ]; prove that first.

| value | argument | difficulty |
|---|---|---|
| submetrizable | finer than Euclidean | e |
| Lindelöf; ccc; *anticompact*; ¬separable | from the description of the open sets; countable sets are closed | e |
| connected; locally connected | intervals: a partition into open sets U ∖ C is a Euclidean one off a countable set | m |
| ¬semiregular | regular open sets are Euclidean | e–m |
| ¬pseudocompact | x ↦ x | e |
| **Baire** [own: sources silent] | the nowhere dense sets are the subsets of (Euclidean nowhere dense) ∪ (countable), so the meagre sets are the Euclidean meagre sets | m |

**`deleted-sequence-of-intervals`** (S206; `--pibase S000206 --book ''`): ℝ with the Euclidean open sets and ℝ ∖ A,
A = ⋃ₙ [1/(2n+1), 1/(2n)]. Values: submetrizable, second countable, σ-compact, Baire (e); connected (m: π-Base goes
through σ-connectedness; argue directly, the only new open sets avoid A); semiregular (m); ¬path connected (e–m: when a path is at 0 it
stays nearby in (−ε, 0], since no component of (0, ε) ∖ A accumulates at 0, so no path joins 0 to a positive point); ¬locally connected (e–m, at 0); ¬countably paracompact (m: π-Base; find the
decreasing closed sets); ¬pseudocompact, ¬totally path disconnected (e). It is the K-topology's relative: the
K-topology's page is the model; no comparison in the description unless proved.

**`reals-cocountable-point`** (S140; `--pibase S000140 --book ''`): ℝ ∪ {∞}, ℝ open with its topology, neighbourhoods of
∞ the U ∪ {∞} with U Euclidean open and cocountable. Lean: `Option ℝ` (or `WithTop`-free) with the generated topology,
a named `def`. Values: T₁, ¬T₂ (e); strongly connected (m: a continuous real function is constant on ℝ near ∞ in a
cocountable set, hence everywhere); separable, σ-compact, locally connected, Baire (e); ¬path connected (m); ¬hyperconnected,
¬totally path disconnected (e); ¬semiregular (e–m); ¬weakly locally compact (e); *¬sequential* (m); ¬countably
paracompact (m: π-Base). This is not the open extension of ℝ (∞ has more neighbourhoods): no claim either way.

## Own theory

Countable complement extension: the open sets are the U ∖ C (e); its meagre sets are the Euclidean meagre sets (m).
ℝ with a cocountable point: strongly connected but not path connected (the row, m).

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
