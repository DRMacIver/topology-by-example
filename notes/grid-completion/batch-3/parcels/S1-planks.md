# Parcel S1: the planks (Dieudonné, deleted Dieudonné, Thomas, Alexandroff)

Brief for one agent. Size: **large (four rows, one general lemma, two medium values on the Alexandroff plank)**. Depends on: T2 for the constructed row `dieudonne-plank` only (its Lindelöf and extremal-disconnectedness cells); everything else none. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md` ("Adding a space", "Spaces", "Values", "Results", and for a family "Families"
and "Adding a family or a member"); `content/STYLE.md`; `content/spaces/tychonoff-plank/`, `content/spaces/deleted-tychonoff-plank/` and `lean/TopologyByExample/Spaces/DeletedTychonoffPlank.lean` (the model: a named subtype of a product without its corner); the families `fortissimo-spaces`, `fort-spaces`, `countable-ordinal-spaces`; the general theorem `countably-paracompact-decreasing-closed-sets`; research (`../research.md`) §1.1, §1.3, §1.5, §4,
§5 for your rows.

## The general lemma (you own it)

`kind: general`, proposal `deleted-product-not-normal` (and a companion for countable paracompactness, or one record
with both conclusions): *let X and Y be T₁, let p ∈ X be such that any countably many neighbourhoods of p have a
common point other than p, and let q ∈ Y be the limit of a sequence of isolated points y_n ≠ q; then
(X × Y) ∖ {(p, q)} is neither normal nor countably paracompact.* A = (X ∖ {p}) × {q} and B = {p} × (Y ∖ {q}) are
disjoint closed sets; an open U ⊇ B contains N_n × {y_n} for neighbourhoods N_n of p, and a point x ≠ p of ⋂ N_n
gives points (x, y_n) ∈ U converging to (x, q) ∈ A. For countable paracompactness use the decreasing closed sets
{p} × {y_m : m ≥ n} and the existing criterion. It covers p = ω₁ in ω₁ + 1, the fortissimo point and the uncountable
Fort point (countably many cofinite sets meet in a cocountable set). [own; the classical argument.] Cite it from the
three deleted planks' pages (the deleted Tychonoff plank's page may cite it too: tell the integrator).

## The rows

**`dieudonne-plank`** (constructed; π-Base S191; book none): `product(fortissimo-uncountable,
countable-successor-ordinal)`. *Verified* from π-Base's definition (S191 = S155 × S20; S155 is on the fortissimo
member's cross-ids, S20 on the countable successor ordinal's). Scaffold with `--construction "product(fortissimo-uncountable, countable-successor-ordinal)" --pibase S000191 --book ''`. Values: everything by transfers once T2 lands, except
**¬completely normal** (m: the deleted Dieudonné plank is an open subspace and is not normal; complete normality
passes to open subspaces). σ-compact derives false (no source states it). Results: the deleted plank is an open
non-normal subspace (e).

**`deleted-dieudonne-plank`** (base; S87, book #89): the Dieudonné plank without its corner. Lean: a named subtype of
`TopologyByExample.Fortissimo X × OnePoint ℕ` (X = `OmegaOne` as in the sources, or ℝ; the row does not depend on it:
choose, and say which in the description), as `DeletedTychonoffPlank` does. Scaffold `--pibase S000087 --book 89`.

| value | argument | difficulty |
|---|---|---|
| zero-dimensional; scattered | subspace of a zero-dimensional scattered product | e |
| ¬weakly locally compact | compact subsets of a fortissimo space are finite | e |
| ¬ccc; *¬sequential*; *¬sequentially discrete* | uncountably many isolated points; at (p, n) | e |
| ¬normal; ¬countably paracompact | the lemma | m |
| ¬pseudocompact | f = m on the whole column of x_m (countably many columns), 0 elsewhere: continuous because the fortissimo point's neighbourhoods are cocountable | e |

**`thomas-plank`** (base; S91, book #93). *Verified* [own, agrees with π-Base]: homeomorphic to (the uncountable Fort
space × ω + 1) without its corner; take that as the Lean definition (subtype of `OnePoint (WithDiscreteTopology ℝ) ×
OnePoint ℕ`, the Fort member's witness) and prove the book's description as a result if cheap. Scaffold `--pibase
S000091 --book 93`.

| value | argument | difficulty |
|---|---|---|
| totally separated; weakly locally compact; scattered | subspace of a compact zero-dimensional scattered T₂ product; open there | e |
| *Fréchet–Urysohn* | at (p, n) and at (x, ω) | m |
| ¬first countable | at the Fort points (p, n) | e |
| ¬ccc | uncountably many isolated points | e |
| ¬normal; ¬countably paracompact | the lemma | m |
| ¬pseudocompact | f(x_m, m) = m on distinct columns, 0 elsewhere | e |

**`alexandroff-plank`** (base; S81, book #88): [0, ω₁] × [−1, 1] with the product topology and the extra open sets
{(ω₁, 0)} ∪ (α, ω₁] × (0, 1/n). Lean: a synonym of `OnePoint OmegaOne × Set.Icc (-1 : ℝ) 1` with the generated
topology. Scaffold `--pibase S000081 --book 88`.

| value | argument | difficulty |
|---|---|---|
| functionally Hausdorff | the product's functions, plus one separating (ω₁, 0) | m |
| semiregular | π-Base | m |
| second category | the product of a compact space and an interval, refined at one point | m |
| ¬regular | (ω₁, 0) and the closed set [0, ω₁) × {0} | e |
| ¬Lindelöf; ¬ccc; ¬first countable | as for [0, ω₁] × [−1, 1] | e |
| ¬countably compact | the points (ω₁, −1/n) are closed and discrete | e |
| ¬connected; ¬locally connected; ¬totally path disconnected | from the ordinal factor; vertical segments are paths | e–m |
| **¬countably paracompact** [own: sources silent] | the decreasing closed sets {(ω₁, −1/m) : m ≥ n}: an open G_n ⊇ F_n contains boxes (α_m, ω₁] × (−1/m − δ, −1/m + δ), so every (β, 0) with β > sup α_m is in every cl G_n | m |
| **pseudocompact** [own: sources silent; `remaining`'s greedy guess said the opposite] | a continuous f is eventually constant on each [0, ω₁] × {y}; above the supremum over rational y < 0 of those bounds, f(β, y) does not depend on β for y < 0 and tends to f(β, 0) as y ↑ 0, so f is bounded near (ω₁, 0); elsewhere the neighbourhoods are those of the compact product | m |

If the pseudocompactness argument fails, report: the row then needs ¬pseudocompact with a proof, and ¬normal stays
derived by another route (check with `remaining`).

## Own theory

Deleted planks: not normal, not countably paracompact (the lemma; e). Thomas plank: the product description (m).
Alexandroff plank: pseudocompact but not countably compact (m); (ω₁, 0) cannot be separated from the bottom edge (e).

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
