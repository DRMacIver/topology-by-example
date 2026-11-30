# Parcel: Sierpiński's theorem and cofinite ℕ not path connected

Working note by an AI agent (Claude), 2026-11-30. Lean file:
`lean/TopologyByExample/Wip/Sierpinski.lean` (module `TopologyByExample.Wip.Sierpinski`, 268 lines).
Status: **done**. `lake build TopologyByExample.Wip.Sierpinski` passes with no errors or warnings,
`lake exe runLinter TopologyByExample.Wip.Sierpinski` passes, no `sorry`, every declaration below uses
only `propext`, `Classical.choice`, `Quot.sound`. Nothing committed.

## Mathlib at the pin

Checked `lean/.lake/packages/mathlib`: no Sierpiński continuum theorem (every "Sierpinski" hit is the
Sierpiński space, or a bibliography entry), no boundary-bumping lemma, no countable-closed-partition
statement. Used: `connectedComponent_eq_iInter_isClopen` (compact T₂), `IsCompact.elim_finite_subfamily_closed`,
`SeparatedNhds.of_isCompact_isCompact`, `isPreconnected_iff_subset_of_disjoint`,
`IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`, `exists_surjective_nat`.

## Generality and route

Proved the **general** version (compact preconnected subsets of a Hausdorff space), not just [0,1]. The
Baire route in the research note was not needed: the nested-continua argument (the one Willard's
Exercise 28E sketches) turned out short in Lean.

1. *Boundary bumping.* `D` compact preconnected, `U` open meeting `D`, `x ∈ D \ U`: the component of `x`
   in `D \ U` meets `closure U`. Otherwise, in the compact Hausdorff subspace `D \ U` the component is
   the intersection of the clopen sets containing `x`, so a finite intersection `W` of them misses
   `closure U` (compactness); `W` is then relatively clopen in `D`, contains `x` and misses `U`,
   contradicting preconnectedness of `D`.
2. *Step.* `D` compact preconnected, covered by the pairwise disjoint closed `F i`, meeting two of them;
   for any `k` there is a compact preconnected `E ⊆ D` missing `F k` and meeting two pieces. (If `D`
   meets `F k`, pick another piece `F m` meeting `D`, separate `D ∩ F k ⊆ U` from `D ∩ F m ⊆ V` by
   disjoint open sets, and take the component in `D \ U` of a point of `D ∩ F m`: it misses `F k`, meets
   `F m`, and by bumping meets `closure U`, which misses `F m`, hence a third piece.)
3. *Theorem.* Enumerate the pieces (`exists_surjective_nat`), build a decreasing sequence of such sets,
   the `(n+1)`-st missing the `n`-th piece; Cantor's intersection theorem gives a point in no piece.

## Declarations (plain statements)

Root namespace (Mathlib-ready names):

- `connectedComponentIn_diff_inter_closure_nonempty` — boundary bumping, as in step 1 (`[T2Space X]`).
- `IsPreconnected.subsingleton_setOf_inter_nonempty` — **Sierpiński's theorem**: if `C` is compact and
  preconnected in a Hausdorff space and `C ⊆ ⋃ i, F i` with `ι` countable, the `F i` closed and pairwise
  disjoint, then `{i | (C ∩ F i).Nonempty}` is a subsingleton.
- `PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ` — the same for a compact
  preconnected Hausdorff space `X = ⋃ i, F i`: at most one `F i` is nonempty.
- `PreconnectedSpace.constant_of_countable` — a continuous map from a compact preconnected Hausdorff
  space to a countable T₁ space is constant (`f x = f y`).
- `Path.eq_of_countable` — in a countable T₁ space every path is constant (`γ s = γ t`): such a space is
  totally path disconnected.
- `Joined.eq_of_countable` — in a countable T₁ space, `Joined x y → x = y`.
- `pathComponent_eq_singleton_of_countable` — in a countable T₁ space `pathComponent x = {x}`.
- `not_pathConnectedSpace_of_countable` — a nontrivial countable T₁ space is not `PathConnectedSpace`.

Namespace `TopologyByExample.CofiniteNat` (the application):

- `not_forall_joined : ¬∀ x y : CofiniteTopology ℕ, Joined x y` — the form the study's "path connected"
  uses.
- `not_pathConnectedSpace : ¬PathConnectedSpace (CofiniteTopology ℕ)`.
- `pathComponent_eq_singleton : pathComponent x = {x}`.

## Which cells it settles

Countable T₁ spaces on the site with more than one point: cofinite ℕ, discrete ℕ, ℚ, the Arens–Fort
space, the countable non-Urysohn space (the one-point space is trivially path connected). The general
corollary settles "path connected = false" for all five, but only for **cofinite ℕ** is it the only
route: the other four are not connected (they have isolated points or are totally disconnected), so
"not path connected" follows from "not connected". For cofinite ℕ, "locally path connected = false"
also follows (connected and locally path connected imply path connected), so no separate fact is needed
there. The corollary that path components are points would also give "not locally path connected" for
any non-discrete countable T₁ space, but on the site those cells already follow from total
disconnectedness.

## Notes for integration

- Final place: suggest `Theorems/SierpinskiContinuum.lean` (not `Spaces/Sierpinski.lean`, which is the
  Sierpiński *space*), with the three `CofiniteNat` theorems moved into `Spaces/CofiniteNat.lean` or left
  here; the file imports `TopologyByExample.Spaces.CofiniteNat` only for those (and for the `Countable`
  instance on `CofiniteTopology ℕ`, from `Theorems/WithTopology.lean`).
- References in the docstring: Sierpiński, "Un théorème sur les ensembles fermés", Bull. Int. Acad. Sci.
  Cracovie (1918), 49–51 (as Willard's historical notes attribute 28E.2), and Willard Exercise 28E.
  Locators not checked against the paper itself.
- Not done: nothing in `content/`; no theorem record yet. A Mathlib PR would be a natural candidate
  (owner's decision; Mathlib's AI policy applies).
