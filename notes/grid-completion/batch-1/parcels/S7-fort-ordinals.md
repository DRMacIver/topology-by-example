# Parcel S7: Fort spaces, countable ordinal spaces, the closed ordinal space [0, ω₁]

Brief for one agent. Size: **large** (two families with 2 members each, a constructed row, one medium
lemma that parcel S8 needs). Depends on: the property phase being integrated; parcel T1 (`almost-discrete`).
Starts at once. **Parcel S8 depends on this one** (its arguments `omega-one-plus-one` and `fort-countable`,
and the lemma below): finish and hand back the lemma first.

Read: `CLAUDE.md`; `content/README.md` ("Families", "Adding a family or a member", "Spaces", "Results");
`content/STYLE.md`; `content/spaces/omega-one/` and `lean/TopologyByExample/Spaces/OmegaOne.lean`;
`lean/TopologyByExample/Theorems/PlankNotNormal.lean` (it works with `WithTop`); the general theorem
`content/theorems/well-order-closed-rays-open-scattered.md`; research §3.5, §1.2–§1.3, §4.

## The lemma you own (do this first)

`OnePoint W ≃ₜ WithTop W` for a well order `W` with the order topology and no greatest element (and, if
cheaper, for any linear order whose closed bounded intervals are compact; at least for `OmegaOne` and `ℕ`).
Route: `OnePoint.equivOfIsEmbeddingOfRangeEq` (Mathlib), with `WithTop W` compact Hausdorff and the
coercion an embedding with range `{⊤}ᶜ`. Medium. Put it in `lean/TopologyByExample/Wip/OnePointWithTop.lean`
(destined for `Theorems/`), and hand its name to parcel S8 as soon as it builds.

## Fort spaces (`fort-spaces`, new family)

- The Fort space on an infinite set with a point p: sets not containing p are open, and sets containing p
  are open iff cofinite. It is the one-point compactification of a discrete space. Lean: binders
  `(X : Type u) [TopologicalSpace X] [DiscreteTopology X]`, space `OnePoint X`.
- Conditions: `countable`, `infinite` (`~finite`), `uncountable` (`~countable`, implies `infinite`).
- Members: `fort-countable` [countable, infinite], witness `ℕ`, π-Base S20, book #23 (pass `--book 23`;
  S20 is also listed by the crosswalk under #41, which goes to the ordinal member);
  `fort-uncountable` [uncountable], witness `WithDiscreteTopology ℝ`, π-Base S154, book #24.
- Family values: compact, T₂, zero-dimensional (the existing one-point-compactification lemmas for a
  zero-dimensional weakly locally compact Hausdorff space), *almost discrete* (all); first countable
  [countable]; ¬first countable [uncountable]; sequentially compact [uncountable] (an injective sequence of
  ordinary points converges to ∞). Check each row with `remaining`.
- **Source error to report:** the book marks #24 as satisfying the countable chain condition; it has
  uncountably many isolated points (π-Base: false; ours: false, derived from almost discrete ∧ ccc ⇒
  countable). The integrator pins it.
- Results: the countable Fort space is homeomorphic to ω + 1 (via your lemma) and to {0} ∪ {1/n : n ≥ 1}
  (`OnePoint.continuous_iff_from_nat` helps); every injective sequence converges to the point at infinity.

## Countable ordinal spaces (`countable-ordinal-spaces`, new family)

- The space [0, α) of ordinals below α, with the order topology. Lean: binders `(α : Ordinal.{0})`, space
  `Set.Iio α` (Mathlib's order topology on `Ordinal`, inherited by the subtype: verified,
  `orderTopology_of_ordConnected`). **Universe:** this type lives in `Type 1`. If the generated family check
  or a theorem's `X : Type u` statement objects, switch to `α.ToType` with a local order-topology instance,
  as `OmegaOne` does, and say so.
- Conditions: `countable` (`α < ω₁` or `Countable (Set.Iio α)`; choose what proves easiest);
  `above-omega` (`ω < α`); `limit` (`Order.IsSuccLimit α`); `successor` (`¬ Order.IsSuccLimit α`).
- Members: `countable-limit-ordinal` [countable, above-omega, limit], witness `ω * 2`, example "[0, ω·2)",
  π-Base S33, book #40; `countable-successor-ordinal` [countable, above-omega, successor], witness
  `ω * 2 + 1`, example "[0, ω·2]", π-Base S34, book #41. (Γ = ω is the discrete space ℕ; Γ = ω + 1 is the
  countable Fort space: say so in the description.)
- Family values: *linearly orderable* (order topology); scattered (the general theorem
  `scatteredSpace_of_isOpen_Iic`); weakly locally compact (each [0, β] is a compact neighbourhood);
  ¬discrete [above-omega] (ω is not isolated); compact [successor]; ¬compact [limit]; *countable* restated.
  Check each row with `remaining`.
- Results: [0, α) for countable α embeds in ℚ, as an ordered set and as a space (medium, optional).

## [0, ω₁] (`omega-one-plus-one`)

`uv run tools/new_space.py omega-one-plus-one --pibase S000036 --construction "one-point-compactification(omega-one)"`
(book #43). 42 of the 44 cells come from the one-point-compactification transfers. Assert the fact
*linearly orderable* (through your lemma and Mathlib's order topology on `WithTop`) and ¬first countable
(a countable set of ordinals below ω₁ is bounded, so ω₁ has no countable neighbourhood base). Record the
side conditions `nonempty`, `nontrivial`. Results: homeomorphic to the ordinal space ω₁ + 1 (the lemma);
optionally, every continuous real function on ω₁ is eventually constant (first check `omega-one`'s results).

## Done when

`--check` reports no unsettled cell for the four members and `omega-one-plus-one`; Wip files clean; hand back
the lemma's name early, then values / results → declarations and the #24 error. Commit your files to `main`
as checkpoints, with the session's trailer.
