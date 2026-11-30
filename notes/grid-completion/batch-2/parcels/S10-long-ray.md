# Parcel S10: the long ray, the open long ray, the long line and the closed long ray

Brief for one agent. Size: **large** (one hard lemma shared by three rows, order-topology set-up in Lean).
Depends on: parcel T2 (the one-point compactification's connectedness and total path disconnectedness
transfers) and parcel T3 (T523, T522); if T3 drops T523, prove local path connectedness of the three rows
directly from your path lemma. **Starts at once.**

Read: `CLAUDE.md`; `content/README.md`; `content/STYLE.md`; `content/spaces/omega-one/`,
`content/spaces/omega-one-plus-one/` and `lean/TopologyByExample/Spaces/OmegaOne.lean`,
`OmegaOnePlusOne.lean` (batch 1's `OnePoint W ≃ₜ WithTop W` for well orders: you generalise it);
`content/spaces/lexicographic-square/` and its Lean (lexicographic products, `lexicographic-product-complete`);
Mathlib `Mathlib/Order/CountableDenseLinearOrder.lean` (`Order.embedding_from_countable_to_dense`) and the
order-topology files; research §1.3, §5.

## The types (you own them; `Wip/LongRay.lean`)

- `LongRay := OmegaOne ×ₗ Set.Ico (0 : ℝ) 1` with `Preorder.topology` and an `OrderTopology` instance. Mathlib
  has no order topology or conditional completeness for lexicographic products [research §5]: prove
  `ConditionallyCompleteLinearOrderBot` (or what Mathlib's `CompactIccSpace` and connectedness lemmas need).
- The open long ray: the subtype of `LongRay` without its least point (order-connected: Mathlib's
  `orderTopology_of_ordConnected` gives its order topology).
- The long line: the reversed long ray glued to the long ray, e.g. `Lex (LongRayᵒᵈ ⊕ LongRay)` (`⊕ₗ`) with the
  order topology, or `OmegaOne`-indexed both ways: your choice; check it is π-Base's S149.
- **The path lemma** (hard, shared): for every countable ordinal α the initial segment [0, (α, 0)] of the
  long ray is order-isomorphic, hence homeomorphic, to [0, 1]. Sketch: enumerate the ordinals below α as
  e(0), e(1), ...; give e(n) the weight 2⁻ⁿ; f(β) = Σ_{γ < β} w(γ) is strictly increasing and continuous at
  limits; (β, t) ↦ f(β) + t·w(β) is an order isomorphism onto [0, Σ w); an order isomorphism between order
  topologies is a homeomorphism. Consequences: the three rows are path connected and locally homeomorphic to
  intervals of ℝ.

## Rows

| id | kind | π-Base / book | values to assert (proposed; check with `remaining`) |
|---|---|---|---|
| `long-ray` | base | S38 / 45 | *linearly orderable* (by construction), first countable **e–m**, path connected **h** (the lemma), weakly locally compact **m** (closed bounded intervals compact), sequentially compact **m** (a sequence is bounded, so lies in a compact metrizable [0, x]), ¬compact **e** (the rays [0, (α, 0)), α < ω₁) — then ¬paracompact is derived; ¬countable chain condition **e** (uncountably many disjoint open intervals); ¬perfectly normal **m** (ω₁ embeds as the closed set {(α, 0)}, and is not perfectly normal) |
| `open-long-ray` | base | S153 / – | as the long ray, but ¬countably compact **e** ((0, 1/n) has no accumulation point) and countably paracompact **m** (π-Base T708 route: the open long ray is the union of a part homeomorphic to (0, 1) and a countably compact closed part; prove directly) instead of sequential compactness |
| `long-line` | base | S149 / – | as the long ray |
| `closed-long-ray` | `one-point-compactification(long-ray)` | S39 / 46 | *linearly orderable* **m** (`OnePoint L ≃ₜ WithTop L`, generalising batch 1's lemma to a conditionally complete linear order with a least element and no greatest element), ¬first countable **e** (as for [0, ω₁]), ¬path connected **m** (a path from the least point to ∞: before the first time it reaches ∞ its image is separable, hence bounded in L, so its closure misses ∞) |

Locally path connected (the three base rows) comes from T523; connected and ¬totally path disconnected of the
closed long ray from T2's transfers; its local connectedness from T522; its ¬local path connectedness from
connected ∧ ¬path connected. Scaffold the base rows with `--pibase S… --book <N or ''>` and the closed long
ray with `--construction "one-point-compactification(long-ray)" --pibase S000039 --book 46`.

Results (the page of the long ray carries most): every countable subset is bounded (e); every continuous real
function is eventually constant (m–h, optional); a 1-manifold (locally homeomorphic to ℝ) that is not
metrizable (m, from the lemma); the closed long ray is the long ray with a greatest point added (the owned
lemma). The long line and the open long ray: link the long ray's page; they have the same combination of
properties but are not homeomorphic to it (say so; do not prove it).

**If the path lemma stalls**: hand back what is proved, with the rows staged and the unproved cells listed.
Do not substitute a weaker value.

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

`--check` clean for the four rows, Wip clean, scratch generator check builds.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
