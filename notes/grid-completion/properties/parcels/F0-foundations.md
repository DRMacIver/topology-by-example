# Parcel F0: foundations of the 18 new main properties

Brief for one agent. Size: **medium**. Depends on: nothing. Every other parcel of the property phase
depends on it, so it runs first and alone.

Read first: `CLAUDE.md` (Lean section, `Wip/`, file headers), `content/README.md` ("Properties",
"Side conditions"), and `notes/grid-completion/properties/research.md` §1 (the definitions) and §3
(invariance). The definitions there are decided; do not change them. If one is wrong in Lean (fails to
elaborate, or says something else), stop and report.

## Goal

One Lean file, `lean/TopologyByExample/Wip/GridProperties.lean` (module
`TopologyByExample.Wip.GridProperties`; final place `lean/TopologyByExample/Theorems/GridProperties.lean`,
moved by the integration parcel), that every other parcel imports. It contains, in namespace
`TopologyByExample`:

1. **Classes** (Mathlib style, `@[mk_iff]`, docstrings) for the properties Mathlib lacks, each with the
   `_iff` lemma whose right side is *exactly* the content `lean` expression of research §1:
   `FunctionallyHausdorffSpace`, `SemiregularSpace`, `PseudocompactSpace`,
   `LocallyRelativelyCompactSpace`, `CountablyParacompactSpace`, `UltraconnectedSpace`,
   `StronglyConnectedSpace`, `TotallyPathDisconnectedSpace`, `ScatteredSpace`. Second category stays a
   formula (`¬ IsMeagre (Set.univ : Set X)`); σ-locally compact stays the conjunction. Also the formulas
   for the two promoted secondary properties are unchanged (limit point compact, ccc).
   Equivalent forms worth having now: `functionallyHausdorffSpace_iff_real` (separation by `C(X, ℝ)`),
   `locallyRelativelyCompactSpace_iff_closed` (every point has a closed compact neighbourhood) and
   `_iff_basis` (a neighbourhood base of sets with compact closure: the π-Base form; research §1.7 gives the
   three-line proof), `stronglyConnectedSpace_iff` with `f x = f y`.
2. **Regular open sets:** `IsRegularOpen s := interior (closure s) = s` (check Mathlib once more under
   other names: `RegularOpen`, `IsRegularOpen`, `regularOpen`; nothing at the pin), with: regular open ⇒
   open; `interior (closure U)` is regular open; the intersection of two regular open sets is regular open;
   images under homeomorphisms. Keep it small and Mathlib-shaped.
3. **New secondary properties:** `HasIsolatedPoint X : Prop := ∃ x : X, IsOpen ({x} : Set X)` (or a
   class), `SequentiallyDiscrete X` (every convergent sequence is eventually constant: `∀ (u : ℕ → X) x,
   Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n = x`). `BaireSpace` and `LocallyCompactSpace` are Mathlib's.
4. **Homeomorphism invariance** for all 18 and the four secondary ones, in the exact shape the content
   needs (`∀ {X Y} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y), P X ↔ P Y`, `e` the only
   explicit argument), named `TopologyByExample.Homeomorph.<property>_iff` like the existing ones in
   `Theorems/HomeomorphInvariance.lean` (read it and follow its style; put the new lemmas in a section of
   this Wip file, to be moved there). Mathlib has `Homeomorph.paracompactSpace_iff`,
   `extremallyDisconnected_of_homeo`, `Homeomorph.baireSpace`; second category needs a lemma (homeomorphisms
   preserve nowhere dense sets, or the residual filter).
5. **Empty, one-point and indiscrete instances:** every new property holds of `IsEmpty X` spaces except
   second category (prove `¬ second category` for empty X), and of `Subsingleton X` spaces (including second
   category when also nonempty). Indiscrete spaces: hyperconnected (Mathlib instance), ultraconnected,
   strongly connected, semiregular, extremally disconnected, compact, second countable, sequentially
   compact. **Owned here** (no other parcel proves them): `indiscrete ⇒ compact`, `indiscrete ⇒ second
   countable`, `indiscrete ⇒ sequentially compact`, `indiscrete ⇒ ultraconnected`, and the
   `conditions.yaml` proofs below.
6. **Side-condition proofs:** the `implied_by_proof` terms of `conditions.yaml` must work for the new
   literals: `nonempty` gains `~P` for the 17 properties the empty space has and the positive literal
   `second-category`; `nontrivial` gains `~P` for all 18. Write and test the Lean terms (the current ones
   use `infer_instance` on `IsEmpty`/`Subsingleton`; second category needs `nonempty_of_not_isMeagre`), so
   that the integration parcel can paste them.

## Shared-lemma ownership

This parcel owns everything listed above. It does **not** prove any implication between different new
properties (the theory parcels own those).

## Done when

`lake build TopologyByExample.Wip.GridProperties` passes with no warnings; `lake exe runLinter` (or `lake
lint` on the module) clean; no `sorry`; `#print axioms` standard on every declaration. Hand back the list
of declaration names (for the content records) and anything in research §1 that turned out wrong.
