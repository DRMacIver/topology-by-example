# Parcel: the cone over the lexicographic square (base row 8)

Files (all build with no warnings; `lake exe runLinter` passes on both; standard axioms only; no `sorry`):

- `lean/TopologyByExample/Wip/LexicographicSquarePaths.lean`: the facts about L.
- `lean/TopologyByExample/Wip/ConeLexicographicSquare.lean`: the space. Imports `Wip.ConnectednessBasis`,
  `Wip.ConnectednessOperators`, `Wip.Katetov`.

## Definition and why

`ConeLexicographicSquare := OnePoint (LexicographicSquare × Set.Iio (1 : unitInterval))`: the one-point
compactification of L × [0, 1), the added point being the apex (for compact L this is the quotient cone
L × [0, 1] / L × {1}). [0, 1) is taken as the subtype `Iio 1` of `unitInterval`, so that Mathlib's
`OnePoint.equivOfIsEmbeddingOfRangeEq` gives `OnePoint [0, 1) ≃ₜ [0, 1]` at once
(`homeomorphUnitInterval`); its local compactness and local path connectedness come from being open in
[0, 1].

Alternatives considered. A simpler Hausdorff space with C, PC, LC and not LPC was not found: metric
examples must be incomplete (a complete metric, connected, locally connected space is arcwise connected
and locally so), and π-Base's only example is the long circle, whose path connectedness needs a
transfinite gluing. The cone reuses L, already in Lean, and Mathlib's `OnePoint` does compactness and
Hausdorffness. It went smoothly.

**Correction to the brief.** "Paths in L are constant" is false: each vertical fibre {x} × [0, 1] is an
order-convex copy of [0, 1], and its order topology is the usual one, so there are nonconstant paths inside
fibres. The precise fact (proved) is that **two points of L are joined by a path iff they have the same
first coordinate** (path components = vertical fibres). This is all that is needed, and only globally (no
"within an interval" refinement): the note's route — cone LPC ⇒ open subspace L × [0, 1) LPC ⇒ L LPC (the
projection is an open surjection, hence a quotient map) ⇒ L, being connected, path connected — needs only
"L is not path connected". (The cone *is* locally path connected at points ((x, s), t) with 0 < s < 1; it
fails at points ((x, 0), t) with x > 0 and ((x, 1), t) with x < 1.)

## The row

C PC LC LPC TD TS ZD = `1110000`, and on the 19: compact 1, CN 0, CR 1, cc 1, FC 1, Lin 1, met 0, nor 1,
PN 0, reg 1, SC 0, sep 0, sc 1, sigma-c 1, T0 1, T1 1, T2 1, Ury 1, WLC 1. **Agrees with `new-spaces.csv`
in every cell.**

| property | value | how |
|---|---|---|
| T₀, T₁, T₂ | 1 | `instT2Space` (Mathlib: OnePoint of a locally compact Hausdorff space is normal, hence T₂) |
| Urysohn, regular, completely regular, normal | 1 | compact T₂ (Mathlib instances; all checked by `inferInstance`) |
| completely normal | 0 | `not_completelyNormalSpace`: CN passes to the open subspace L × [0, 1) (`completelyNormalSpace_of_onePoint`); Katětov (`Wip/Katetov.lean`, `not_completelyNormalSpace_prod`) with the sequence 2⁻⁽ⁿ⁺¹⁾ → 0 in [0, 1), since L is not perfectly normal (existing) |
| perfectly normal | 0 | `not_perfectlyNormalSpace` (from ¬CN) |
| first countable | 1 | `instFirstCountableTopology`: at the apex 𝓝 ∞ = comap height (𝓝 1) (`nhds_infty_eq`); elsewhere the product L × [0, 1) is first countable |
| second countable, metrizable | 0 | `not_secondCountableTopology`, `not_metrizableSpace` (from ¬separable; existing theorems also give them) |
| separable | 0 | `not_separableSpace`: OnePoint X separable ⇒ X separable (existing `separableSpace_onePoint_iff`), then L is the dense continuous image under `fst` |
| Lindelöf, compact, σ-compact, countably compact, WLC | 1 | `instCompactSpace` (Mathlib) |
| sequentially compact | 1 | compact + first countable (Mathlib instance) |
| connected | 1 | `instConnectedSpace` (from path connected) |
| path connected | 1 | `joined : ∀ z w, Joined z w`; `instPathConnectedSpace`, `instPathPreconnectedSpace` |
| locally connected | 1 | `instLocallyConnectedSpace` |
| locally path connected | 0 | `not_locallyPathConnectedSpace` |
| TD, TS, ZD | 0 | `not_totallyDisconnectedSpace` (connected with two points), `not_totallySeparatedSpace`, `not_zeroDimensionalSpace` (via T₀ ∧ ZD ⇒ TS) |

Assert directly (minimal set): T₂, compact, FC, PC, LC, ¬LPC, ¬separable, ¬CN; the rest follows by
existing theorems (and the file proves the obvious corollaries anyway). Nothing is open.

## Declarations

`Wip/LexicographicSquarePaths.lean` (namespace `TopologyByExample`):

- `locallyConnectedSpace_of_orderTopology`: a densely ordered conditionally complete linear order with the
  order topology is locally connected (general; not in Mathlib at the pin — candidate for a theorem page).
- `unitInterval.not_countable_Ioo`: a nonempty open interval of [0, 1] is uncountable.
- `LexicographicSquare.instLocallyConnectedSpace`: L is locally connected.
- `LexicographicSquare.not_joined_of_fst_lt`, `LexicographicSquare.fst_eq_of_joined`: points joined by a path
  have the same first coordinate (connected image ⊇ interval; the preimages of the open vertical segments
  over the first coordinates in between would be uncountably many disjoint nonempty open subsets of the
  separable [0, 1]).
- `LexicographicSquare.continuous_toLex_mk`: t ↦ (x, t) is continuous [0, 1] → L.
- `LexicographicSquare.joined_iff`: joined by a path ⇔ same first coordinate.
- `LexicographicSquare.not_pathConnectedSpace`, `LexicographicSquare.not_locallyPathConnectedSpace`.
  (These give L's own page its LC, ¬PC, ¬LPC cells.)

`Wip/ConeLexicographicSquare.lean`:

- General: `locallyConnectedSpace_onePoint` (OnePoint X is LC if X is LC and ∞ has a base of preconnected
  neighbourhoods; complements `locallyConnectedSpace_of_onePoint` in `Wip/ConnectednessOperators.lean`);
  `nhds_eq_comap_of_preimage_singleton` (continuous f from compact to T₂ with f⁻¹{y} = {x}:
  𝓝 x = comap f (𝓝 y)).
- `ConeLexicographicSquare` (abbrev) and in its namespace: instances `instLocallyCompactSpaceIio`,
  `instLocallyPathConnectedSpaceIio`, `instNonemptyIio` (for `Iio (1 : unitInterval)`);
  `homeomorphUnitInterval : OnePoint [0,1) ≃ₜ [0,1]` with its simp lemmas; `height` (second coordinate,
  1 at the apex), `continuous_height`, `height_preimage_one`, `nhds_infty_eq`, `hasBasis_nhds_infty`
  (the sets of height > r, r < 1); `ray x`, `continuous_ray`, `height_ray`; `rayPath p : Path p ∞` (height
  max t s at time s), `height_rayPath`, `joined_infty`, `joined`; `isPathConnected_height_preimage_Ioi`,
  `hasBasis_nhds_infty_isPathConnected` (apex has a base of path connected neighbourhoods); the instances
  and negations in the table; `infty_ne_coe`; `fst_eq_of_joinedIn` (a path avoiding the apex has constant
  L-fibre coordinate).

Duplicates: I first wrote Katětov's lemma myself; it was identical in name and statement to
`Wip/Katetov.lean`'s `isGδ_of_completelyNormalSpace_prod`, so I removed mine and use `Wip/Katetov.lean`.
`locallyPathConnectedSpace_of_onePoint` is taken from `Wip/ConnectednessOperators.lean`.

## Not done

- Contractibility of the cone (stage 4, optional): not attempted. It needs joint continuity of the
  cone map L × [0, 1] → cone, (x, s) ↦ (x, s) for s < 1 and the apex at s = 1 (true since L is compact;
  the `height` device plus `nhds_infty_eq` should make it short).
- The converse half of `fst_eq_of_joinedIn` (points of L × [0, 1) over the same fibre are joined avoiding
  the apex) is true and easy (`joined_iff` × path in [0, 1)) but not stated.
