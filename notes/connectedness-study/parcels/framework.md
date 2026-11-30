# Parcel D (Lean): product witnesses for Horn slices

Status: built and checked in the holding directory. Files:

- `lean/TopologyByExample/Wip/HornProd.lean` (module `TopologyByExample.Wip.HornProd`): the generic
  extension.
- `lean/TopologyByExample/Wip/HornProdExample.lean` (module `TopologyByExample.Wip.HornProdExample`):
  a synthetic four-property instance, end to end.

Both build with `lake build TopologyByExample.Wip.<Name>` with no errors or warnings, `lake exe
runLinter` passes on both, there is no `sorry`, and every main theorem depends only on `propext`,
`Classical.choice` and `Quot.sound`. No existing file was edited. The Python side of parcel D
(`combine: product`, `nonempty` propagation) is not part of this.

## 1. Design as built

**The key observation.** The decision algorithm (`SliceData.solve`), its outcome type, the witness
tree it builds (`SliceData.witnessExpr`, an `Expr (Fin m)`), the side condition `SliceData.Covers`
and its `decide` check never look at what the binary node of `Expr` *means*. Only the evaluation
`Expr.eval` (node = disjoint sum) and the transfer theorem `Expr.realises_eval` do. A product slice
has the same row algebra (meets), so it can use **the same tree, algorithm and `Covers`**, with
the node read as a product. So the extension is a second reading of the tree, not a second tree.

- `Combinator` is an enumeration `sum | prod`, with
  - `Combinator.apply c X Y`: `TopCat.of (X ⊕ Y)` or `TopCat.of (X × Y)`;
  - `Combinator.Admissible c X`: `True` for the sum, `Nonempty X` for the product;
  - `SpaceProperty.Conjunctive P c`: `P.SumConjunctive` or `P.ProdConjunctive` (definitionally).
- `Expr.evalBy c B e` evaluates the tree with each node read as `c`. `Expr.evalBy_sum` says
  `e.evalBy .sum B = e.eval B`.
- The Horn theorems are proved once, for any combinator (`…_by`), with one new hypothesis
  `hA : ∀ b, c.Admissible (L.space b)` (for the sum it is `fun _ ↦ trivial`). The product
  theorems (`…_prod`) are their instances with `hP : ∀ i, (P i).ProdConjunctive` and
  `hne : ∀ b, Nonempty (L.space b)`. The sum instances are the existing theorems; this was checked
  in a scratch file against S4 (`S4.data.exists_realises_iff_consistent_by (c := .sum) S4.valid
  S4.sumConjunctive B.library (fun _ ↦ trivial) S4.covers r` type-checks, and
  `Outcome.correctBy_sum_iff` turns `solve_correct_by (c := .sum)` into `solve_correct`'s
  statement).
- Refutations do not involve the combinator: `SliceData.not_realises_of_solve_eq_refuted` is the
  product version as it stands.

**The top row.** Kept exactly as in `Horn.lean`: the all-true row is witnessed by the designated
top base space `SliceData.top`, not by an empty product. Nothing in the algorithm or in `Covers`
changes. For a product slice the top space is a one-point space (a unit for `×` up to
homeomorphism, and it has every product-conjunctive property that some nonempty space has); like
every base space it must be nonempty. An `Expr.unit` constructor for "the product of no spaces"
was rejected: it would change `witnessExpr`, `Covers` and every proof for no gain. (The empty
space, the unit for sums, is absorbing for products, which is why it can never be a factor.)

**Nonemptiness.** A hypothesis on the library, `∀ b, Nonempty (L.space b)`, not a new structure
field, so `SliceData.Library` is unchanged and shared. It propagates by
`Expr.admissible_evalBy` / `Expr.nonempty_evalBy_prod` (a product of nonempty base spaces is
nonempty), which `Expr.realises_evalBy` uses at each node. Validity (`SliceData.Valid`) still
quantifies over all spaces, including the empty one, so refutations cover the empty space; this is
harmless for connectedness (the empty space has all ten properties, with "connected" as
`PreconnectedSpace`, per the project's convention, and realises the consistent top row).

**Universes.** As in `Horn.lean`: everything is in a fixed universe `u`; `Combinator.apply` maps
`TopCat.{u}` to `TopCat.{u}`. The generic completeness theorem is for spaces in the universe of the
library. Completeness in every universe is per study, by `ULift` and homeomorphism invariance of
the properties, exactly as `S4.exists_realises_iff_consistent` does it (the synthetic instance
stops at `Type`).

### Departures from the note (research.md §3.2)

The note proposed a new `Expr.prod` constructor, a `SliceData.combinator` field defaulting to
`.sum`, an `Expr.Within c e` predicate and `_prod` twins. As built:

- **No new constructor, no new field, no `Within`.** The combinator is chosen at evaluation, not
  stored in the tree or the slice. Reasons: (a) the extension is purely additive, so S1–S4, their
  statements and their proofs are untouched (with the note's design the generic sum theorems are
  *false* for a slice whose field says `.prod`, so they would need a new `D.combinator = .sum`
  hypothesis); (b) the algorithm, `Covers` and the kernel check are literally shared, not merely
  analogous; (c) there is one proof of each theorem, for every combinator, instead of twins.
- **Cost:** the binary constructor of `Expr` is still called `sum`, so a product witness is
  written `(Expr.base 1).sum (.base 2)` and read as a product by `evalBy .prod`. The module
  docstrings say so. If that reads badly on the site, renaming the constructor to a neutral name
  (`node`) when folding is a one-word change in `Basic.lean`, `Horn.lean`, `Open.lean` and the
  worked `example`s of S1–S4 (no theorem statement mentions it).
- The `Open.lean` twins (`solveExcept_correct_prod` etc.) were not built: the connectedness study
  has no open rows. They are three-line copies of the `Open.lean` proofs with
  `Expr.realises_evalBy` in place of `Expr.realises_eval`, if a later product study needs them.

### Mixing operators later

The per-node ingredients a mixed study needs are already per-combinator: `Combinator.apply`,
`Combinator.Admissible`, `SpaceProperty.Conjunctive`, `Combinator.admissible_apply`,
`Realises.apply`. A study that uses sums for some rows and (say) wedges for others will need two
things not built here: **labelled nodes** (`Expr.node (c : Combinator) e f`, whose evaluation is
`c.apply`, i.e. `evalBy` with the label taken from the node) and, because a sum is not conjunctive
on connectedness, **a row transfer per combinator** (`Combinator.rowOp c r s`, equal to `r ⊓ s`
for conjunctive combinators and e.g. `r ⊓ s` with C and PC cleared for sums of nonempty spaces),
with `Realises.apply` generalised to it. A wedge fits `Combinator` directly: its admissibility is
`Nonempty`, and the base points can be `Classical.arbitrary` (for the ten properties the choice of
points does not matter, §2.3 of the research note).

## 2. Declarations (`Wip/HornProd.lean`, namespace `TopologyByExample.Slices`)

| declaration | plain statement |
|---|---|
| `SpaceProperty.ProdConjunctive P` | for nonempty `X`, `Y` in `Type u`, `P (X × Y) ↔ P X ∧ P Y` |
| `Realises.prod` | if every property is product-conjunctive, nonempty `X`, `Y` realising `r`, `s` give `X × Y` realising `r ⊓ s` |
| `Combinator` | the operations `sum` and `prod` that combine base spaces |
| `Combinator.apply c X Y` | `TopCat.of (X ⊕ Y)` or `TopCat.of (X × Y)` |
| `Combinator.Admissible c X` | `True` for the sum, `Nonempty X` for the product |
| `Combinator.admissible_apply` | combining admissible spaces gives an admissible space |
| `SpaceProperty.Conjunctive P c` | `P` is sum-conjunctive (for `sum`) or product-conjunctive (for `prod`) |
| `Realises.apply` | if every property is `c`-conjunctive, combining admissible spaces realising `r`, `s` realises `r ⊓ s` |
| `Expr.evalBy c B e` | the space the tree `e` denotes with its nodes read as `c` |
| `Expr.evalBy_sum` (simp) | read as sums, `evalBy` is `Expr.eval` |
| `Expr.admissible_evalBy` | a tree over admissible base spaces denotes an admissible space |
| `Expr.nonempty_evalBy_prod` | a product of nonempty base spaces is nonempty |
| `Expr.realises_evalBy` | conjunctive properties + admissible base spaces realising their rows ⇒ `e.evalBy c B` realises `e.row R` |
| `Expr.realises_evalBy_prod` | the same for products, with nonempty base spaces |
| `Outcome.CorrectBy c D P B r o` | `Outcome.Correct` with witnesses evaluated by `evalBy c` |
| `Outcome.correctBy_sum_iff` | `CorrectBy .sum` is `Correct` |
| `SliceData.realises_of_solve_eq_witness_by` | a witness, read through `c`, realises the row (given conjunctivity, admissible library, `Covers`) |
| `SliceData.solve_correct_by` | the algorithm's outcome is `CorrectBy c` on every row (given also `Valid`) |
| `SliceData.exists_realises_iff_consistent_by` | a row is realised by a space in `Type u` iff it is consistent |
| `SliceData.ncard_setOf_realises_by` | the number of realised rows is the number of consistent rows, as a filter of `Row.all n` |
| `SliceData.realises_of_solve_eq_witness_prod` | product witnesses realise their rows |
| `SliceData.solve_correct_prod` | `(D.solve r).CorrectBy .prod D P L.space r` on every row |
| `SliceData.exists_realises_iff_consistent_prod` | completeness with product witnesses |
| `SliceData.ncard_setOf_realises_prod` | the count, with product witnesses |

Argument order follows `Horn.lean`: `hD hP L hA hC r` (the `_prod` forms: `hD hP L hne hC r`).

## 3. The synthetic instance (`Wip/HornProdExample.lean`, `TopologyByExample.Slices.ProdExample`)

Properties: Hausdorff, compact, preconnected, discrete (`T2Space`, `CompactSpace`,
`PreconnectedSpace`, `DiscreteTopology`). Clauses: discrete ⇒ Hausdorff; preconnected ∧ discrete ⇒
compact. Base spaces (all nonempty): `Unit` (1111, top), `unitInterval` (1110), `Bool` (1101),
`ℝ` (1010), `ℕ` (1001), `WithTopology Bool ⊤` (0110). 11 of 16 rows consistent.

It contains the four product-iff lemmas (`t2Space_prod_iff` duplicates the one in
`Operators/Product.lean` to keep the example self-contained; `compactSpace_prod_iff`,
`preconnectedSpace_prod_iff`, `discreteTopology_prod_iff` are new and are exactly what the
connectedness study's transfer parcel C needs for C/compactness; move them to
`Operators/Product.lean` there rather than duplicating), `prodConjunctive`, `valid`, `covers` (by
`decide +kernel`), the base-space realisation lemmas, `library`, `nonempty_library`,
`solve_correct`, `exists_realises_iff_consistent` (in `Type`), `ncard_setOf_realisable` (= 11), a
worked refutation and a worked product witness (`unitInterval × Bool` realises `1100`).

## 4. Folding into the framework

All moves are cut-and-paste of whole declarations; no existing declaration changes.

1. **`Slices/Basic.lean`**, after `Expr.realises_eval` (no new imports needed): `ProdConjunctive`
   (into the `SpaceProperty` namespace, after `SumConjunctive`), `Realises.prod` (after
   `Realises.sum`), then `Combinator` with `apply`, `Admissible`, `admissible_apply`,
   `SpaceProperty.Conjunctive`, `Realises.apply`, and the `Expr` block (`evalBy`, `evalBy_sum`,
   `admissible_evalBy`, `nonempty_evalBy_prod`, `realises_evalBy`, `realises_evalBy_prod`).
   Update the module docstring: replace "a further operator (such as the binary product) is a
   further constructor" by the evaluation-by-combinator design.
2. **`Slices/Horn.lean`**, after `exists_realises_iff_consistent`: `Outcome.CorrectBy`,
   `Outcome.correctBy_sum_iff`, `realises_of_solve_eq_witness_by`, `solve_correct_by`,
   `exists_realises_iff_consistent_by`, and the three `_prod` theorems other than the count. Add a
   paragraph to "The top row" (a product slice's top space is a nonempty one-point space) and the
   new statements to the docstring lists.
3. **`Slices/Open.lean`**, in "Counting realisable rows" (it needs `Row.card_filter_eq_length`):
   `ncard_setOf_realises_by` and `ncard_setOf_realises_prod`.
4. Delete `Wip/HornProd.lean`. For the example: either `git mv` it to a permanent home (it would
   then become a Lean page on the site) or, recommended, delete it once the connectedness study's
   module exists, moving its three product-iff lemmas to `Operators/Product.lean`.
5. Optional: the generic count `ncard_setOf_realises_by (c := .sum)` could replace the hand proofs
   of `S1/S2/S4.ncard_setOf_realisable`; optional rename of the `Expr.sum` constructor (§1).

S1–S4 keep their statements and proofs verbatim, since nothing they use changes.

## 5. What the connectedness study's module (`Slices/S5.lean`, `S5/Complete.lean`) must supply

- The ten `SpaceProperty`s in study order and `prodConjunctive : ∀ i, (prop.{u} i).ProdConjunctive`:
  T₀, T₁, T₂ from `Operators/Product.lean`; preconnected (C) as in the example
  (`preconnectedSpace_prod_iff`); PC, LC, LPC, TD, TS, ZD new (parcel C).
- `holds_of_homeomorph` and `Realises.of_homeomorph`, for completeness in every universe (as S4).
- `data : SliceData 10 13` (clauses in priority order, base rows, `top` = the one-point space),
  `valid`, `covers := by decide +kernel`.
- A base library with **nonempty** spaces: `BaseSpaces` (as S4) whose `library` is a
  `data.Library prop.{0}`, plus `nonempty_library : ∀ b, Nonempty (library.space b)` (or `Nonempty`
  fields in `BaseSpaces`).
- `S5.solve_correct_library : (data.solve r).CorrectBy .prod data prop library.space r`,
  `S5.exists_topCat_realises_iff_consistent` (in every universe, via `ULift`),
  `S5.ncard_setOf_realisable` (= 41, by `ncard_setOf_realises_prod` and `decide +kernel`).
- Tooling: `content_lean.py` (around line 650) emits the correctness-shape check as
  `(… .data.solve r).Correct …`; for a product study it must emit
  `(… .data.solve r).CorrectBy .prod … .data … .prop B r`. The outcome codes
  (`OpenOutcome.code`, `Expr.leaves`) are unchanged, since the tree is the same.
