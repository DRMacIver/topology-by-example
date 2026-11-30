# Connectedness study: basis implications, product rules, operator transfers (parcels B and C)

Working note by an AI agent (Claude), 2026-11-30. Lean only, in the holding directory; nothing is
integrated, nothing committed. All four modules build with no warnings, pass `lake exe runLinter`,
contain no `sorry`, and depend only on `propext`, `Classical.choice`, `Quot.sound`.

Modules (all in namespace `TopologyByExample`):

- `lean/TopologyByExample/Wip/ConnectednessBasis.lean`: `PathPreconnectedSpace` and the basis.
- `lean/TopologyByExample/Wip/ConnectednessProduct.lean`: transfers along maps, product rules.
- `lean/TopologyByExample/Wip/ConnectednessOperators.lean`: sums, countable powers, open
  extension, one-point compactification.
- `lean/TopologyByExample/Wip/Katetov.lean`: Katětov's theorem (the half used for the cone).

Abbreviations: C connected = `PreconnectedSpace`, PC path connected = `PathPreconnectedSpace`, LC,
LPC, TD, TS, ZD as in the research note.

## Path connectedness

```lean
@[mk_iff] class PathPreconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  joined : ∀ x y : X, Joined x y
```

`pathPreconnectedSpace_iff : PathPreconnectedSpace X ↔ ∀ x y : X, Joined x y` (generated), so
the `SpaceProperty` can be either form; parcels that prove `∀ x y, Joined x y` (Sierpiński's theorem
file uses `CofiniteNat.not_forall_joined`) convert with this lemma.

| declaration | statement | for |
|---|---|---|
| `PathPreconnectedSpace.of_pathConnectedSpace` (instance) | PathConnectedSpace ⇒ PC | API |
| `PathPreconnectedSpace.of_subsingleton` (instance) | at most one point ⇒ PC (so ∅ is PC) | API |
| `PathPreconnectedSpace.pathConnectedSpace` | PC ∧ nonempty ⇒ PathConnectedSpace | API |
| `PathPreconnectedSpace.preconnectedSpace` (instance) | PC ⇒ C | **basis 1** |
| `pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace` | PC ⇔ empty ∨ PathConnectedSpace (the crosswalk's expression) | crosswalk |
| `pathPreconnectedSpace_iff_pathConnectedSpace` | for nonempty X, PC ⇔ PathConnectedSpace | API |
| `pathPreconnectedSpace_of_surjective` | continuous surjective image of PC is PC | API, products |
| `pathPreconnectedSpace_congr` | homeomorphism invariance | `holds_of_homeomorph` |
| `pathPreconnectedSpace_of_locallyPathConnectedSpace` | C ∧ LPC ⇒ PC | **basis 8** |
| `pathPreconnectedSpace_iff_preconnectedSpace` | for LPC X, PC ⇔ C | grid |
| `pathPreconnectedSpace_of_forall_specializes` | a point whose closure is everything ⇒ PC | general (open extension, Sierpiński space, particular-point spaces) |
| `locallyPathConnectedSpace_of_forall_specializes` | the same ⇒ LPC | general |
| `IndiscreteTopology.pathPreconnectedSpace` (instance) | indiscrete ⇒ PC | grid (indiscrete pair) |

## The basis (research note §2.2)

| # | clause | Lean |
|---|---|---|
| 1 | PC ⇒ C | `PathPreconnectedSpace.preconnectedSpace` (new instance; Mathlib's `PathConnectedSpace.connectedSpace` is for the nonempty forms) |
| 2 | LPC ⇒ LC | Mathlib anonymous instance (`LocallyPathConnected.lean:200`) |
| 3 | TS ⇒ TD | Mathlib instance `TotallySeparatedSpace.totallyDisconnectedSpace` |
| 4 | TD ⇒ T₁ | **new** instance `TotallyDisconnectedSpace.t1Space` |
| 5 | TS ⇒ T₂ | Mathlib instance `TotallySeparatedSpace.t2Space` |
| 6, 7 | T₂ ⇒ T₁ ⇒ T₀ | Mathlib instances (existing content theorems) |
| 8 | C ∧ LPC ⇒ PC | **new** `pathPreconnectedSpace_of_locallyPathConnectedSpace` (wraps `PathConnectedSpace.of_locallyPathConnectedSpace` with the empty case) |
| 9 | C ∧ TD ⇒ discrete ⇒ LC | **new** `discreteTopology_of_preconnectedSpace` (from Mathlib's theorem `subsingleton_of_preconnected_totallyDisconnected`, deliberately not an instance in Mathlib, then the instance `Subsingleton.discreteTopology`); then Mathlib instance `DiscreteTopology.toLocallyConnectedSpace` |
| 10 | LC ∧ TD ⇒ discrete ⇒ ZD | **new** `discreteTopology_of_locallyConnectedSpace`; then Mathlib's anonymous instance `[DiscreteTopology X] : ZeroDimensionalSpace X` |
| 11 | ZD ∧ T₀ ⇒ TS | Mathlib anonymous instance (`instTotallySeparatedSpaceOfT0SpaceOfZeroDimensionalSpace`, `TotallyDisconnected.lean:379`) |
| 12 | C ∧ ZD ⇒ indiscrete ⇒ LPC | **new** `indiscreteTopology_of_preconnectedSpace`; then Mathlib instances `IndiscreteTopology.toAlexandrovDiscrete`, `AlexandrovDiscrete.locallyPathConnectedSpace`. Composite: `locallyPathConnectedSpace_of_preconnectedSpace_of_zeroDimensionalSpace` |
| 13 | LC ∧ ZD ⇒ LPC | **new** `locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace`, through the stronger **new** `alexandrovDiscrete_of_locallyConnectedSpace` (LC ∧ ZD ⇒ Alexandrov-discrete) |

Plus, for the grid and the secondary properties:

| declaration | statement | for |
|---|---|---|
| `TotallySeparatedSpace.t25Space` (instance) | TS ⇒ T₂½ (Urysohn) | grid: non-Urysohn space ¬TS |
| `not_preconnectedSpace_of_not_discreteTopology` | TD ∧ ¬discrete ⇒ ¬C | grid: the 15 zero-dimensional spaces, Mysior, non-Urysohn |
| `not_locallyConnectedSpace_of_not_discreteTopology` | TD ∧ ¬discrete ⇒ ¬LC | the same cells (¬LC) |
| `connectedComponent_subset_of_isOpen` | in a ZD space a component lies in every open set containing its point | lemma |
| Mathlib instances | discrete ⇒ LC, LPC (via Alexandrov-discrete), TS, ZD; indiscrete ⇒ ZD, LPC; ZD ⇒ completely regular; countable ∧ completely regular ⇒ ZD; T₂ ∧ TD ∧ WLC ⇒ ZD | grid |
| existing `IndiscreteTopology.preconnectedSpace` (`Theorems/Indiscrete.lean`) | indiscrete ⇒ C | grid |

**Hidden separation assumptions:** none. Every statement above is for arbitrary spaces; ZD is
Mathlib's unbundled class (clopen base, no T₀), so the indiscrete pair is ZD and connected, as
clause 12 requires, and all of these hold of the empty space.

## Products (the study's operator)

In `ConnectednessProduct.lean`. For each P of the seven:
`P_of_prod_left [Nonempty Y] [P (X × Y)] : P X`, `P_of_prod_right [Nonempty X] [P (X × Y)] : P Y`,
and `P_prod_iff [Nonempty X] [Nonempty Y] : P (X × Y) ↔ P X ∧ P Y` (the form the framework wants):
`preconnectedSpace_prod_iff`, `pathPreconnectedSpace_prod_iff`, `locallyConnectedSpace_prod_iff`,
`locallyPathConnectedSpace_prod_iff`, `totallyDisconnectedSpace_prod_iff`,
`totallySeparatedSpace_prod_iff`, `zeroDimensionalSpace_prod_iff`. With the existing
`t0Space_prod_iff`, `t1Space_prod_iff`, `t2Space_prod_iff` (`Operators/Product.lean`) that is all ten.

Precisely: ⇐ (factors to product) needs nothing, for all ten. ⇒ to X needs Y nonempty (and to Y
needs X nonempty), for all ten: X × ∅ is empty and has every property. ⇐ is a Mathlib instance for
C, LC, LPC, TD (and T₀–T₂); new instances here for PC, TS, ZD (binary and arbitrary `∀ i, Z i`).
The `_of_prod_left/right` lemmas have the other factor only in instance arguments, so call them with
`(Y := Y)` / `(X := X)`.

Transfer lemmas (used for products and everything below):
`preconnectedSpace_of_surjective`, `preconnectedSpace_of_subsingleton`,
`totallyDisconnectedSpace_of_injective`, `totallySeparatedSpace_of_injective` (continuous injection
into a TD/TS space), `zeroDimensionalSpace_of_isInducing` (subspaces), `zeroDimensionalSpace_congr`
(homeomorphism invariance). Grid cell: **Sorgenfrey plane ZD** (product of two ZD lines).

## Other operators (`ConnectednessOperators.lean`)

**Disjoint sums** (`X ⊕ Y`): `not_preconnectedSpace_sum`, `not_pathPreconnectedSpace_sum` (both
summands nonempty); iff, no nonemptiness: `locallyConnectedSpace_sum_iff` (new instance),
`locallyPathConnectedSpace_sum_iff` (Mathlib instance), `totallyDisconnectedSpace_sum_iff`
(Mathlib instance), `totallySeparatedSpace_sum_iff` (new instance), `zeroDimensionalSpace_sum_iff`
(new instance); helpers `isClopen_image_inl/inr`. Grid cells: the two Franklin–Rajagopalan sums
(ZD, hence TS, TD; ¬C from the sum rule or from ¬discrete).

**Countable powers** (`ℕ → X`), all iff with **no** nonemptiness condition:
`preconnectedSpace_pi_nat_iff`, `pathPreconnectedSpace_pi_nat_iff`,
`locallyConnectedSpace_pi_nat_iff` (⇔ X LC ∧ X C), `locallyPathConnectedSpace_pi_nat_iff`
(⇔ X LPC ∧ X PC), `totallyDisconnectedSpace_pi_nat_iff`, `totallySeparatedSpace_pi_nat_iff`,
`zeroDimensionalSpace_pi_nat_iff`. Grid cells: Baire space, ω₁^ℕ, the Franklin–Rajagopalan power
(ZD).

**Open extension** (`OpenExtension X`): instances `OpenExtension.instPathPreconnectedSpace` and
`OpenExtension.instLocallyPathConnectedSpace` for every X (so C, LC by instance);
`OpenExtension.not_totallyDisconnectedSpace`, `not_totallySeparatedSpace`,
`not_zeroDimensionalSpace` for nonempty X. Grid cells: both open extensions, all seven (the
negative three also follow from ¬T₁ / ¬T₂ through the basis).

**One-point compactification** (`OnePoint X`): from `OnePoint X` to X (X is an open subspace):
`locallyConnectedSpace_of_onePoint`, `locallyPathConnectedSpace_of_onePoint`,
`totallyDisconnectedSpace_of_onePoint`, `totallySeparatedSpace_of_onePoint`,
`zeroDimensionalSpace_of_onePoint`; to `OnePoint X`: instance `zeroDimensionalSpace_onePoint`
(`[ZeroDimensionalSpace X] [WeaklyLocallyCompactSpace X]`, **no T₂ needed**), with helpers
`exists_isCompact_isClopen_mem_of_isOpen` and `OnePoint.isClopen_image_coe`. Mathlib already has
`ConnectedSpace (OnePoint X)` for X preconnected and noncompact. Grid cell: the rational sequence
compactification ZD — checked: `ZeroDimensionalSpace (OnePoint RationalSequence)` is found by
instance search, since `RationalSequence` already has T₂, TS and locally compact instances (so
Mathlib's T₂ ∧ TD ∧ WLC ⇒ ZD gives `ZeroDimensionalSpace RationalSequence` too).

## General theorems (note §4.2)

Katětov (`Katetov.lean`): `isGδ_of_completelyNormalSpace_prod` (X × Y completely normal, Y T₁ with
`y n → y₀`, `y n ≠ y₀` ⇒ every closed set of X is G_δ), `perfectlyNormalSpace_of_completelyNormalSpace_prod`,
`not_completelyNormalSpace_prod` (X not perfectly normal ⇒ X × Y not completely normal). For the
cone over the lexicographic square: L × [0,1) with `y n = 1/(n+2)` is not completely normal (L is
normal and not perfectly normal), and it is a subspace of the cone; complete normality is
hereditary (Mathlib's subtype instance), so the cone is not completely normal. Sierpiński's theorem is another parcel's (`Wip/Sierpinski.lean`).

## What the note got wrong or overstated

- **Rational sequence compactification ZD is free, not medium-easy**: both it and the rational
  sequence topology are ZD by instance search once `zeroDimensionalSpace_onePoint` exists (and the
  rational sequence topology needs no ZD fact of its own: T₂ ∧ TS ∧ locally compact are already
  instances). The one-point transfer also needs no T₂ and no TD, only ZD ∧ WLC.
- **Clause 13 is more simply LC ∧ ZD ⇒ Alexandrov-discrete** (a component lies in every open set
  around its point and is open), not "components are open and indiscrete"; no subspace argument.
- Clauses 1 and 8 are wrappers as the note says, but the empty-tolerant PC also needs its own
  product, Pi and indiscrete instances (`Prod.instPathConnectedSpace` etc. are for the nonempty
  form); they are here.
- The rest checked out: Mathlib lacks TD ⇒ T₁, the TS and ZD product/Pi/sum instances, the LC sum
  instance, and the ZD subspace transfer; `subsingleton_of_preconnected_totallyDisconnected` is a
  theorem, not an instance; `LocallyPathConnectedSpace` is the current name;
  `zeroDimensionalSpace_iff_isTopologicalBasis_isClopen` is the clopen-base equivalence.
- Countable powers need no nonemptiness side condition for any of the seven (the note's table is
  stated for nonempty arguments; it holds without).

## For the space parcels and the study module

- Use `PathPreconnectedSpace X` (or `∀ x y, Joined x y` with `pathPreconnectedSpace_iff`) for PC,
  never `PathConnectedSpace`.
- Use `ZeroDimensionalSpace` with `ZeroDimensionalSpace.of_isTopologicalBasis` /
  `zeroDimensionalSpace_iff_isTopologicalBasis_isClopen` to prove it from a clopen base.
- A non-discrete TD space gets ¬C and ¬LC from `not_preconnectedSpace_of_not_discreteTopology` and
  `not_locallyConnectedSpace_of_not_discreteTopology`; ¬discrete from any existing negative value
  (¬metrizable, ¬first countable, ¬WLC, or infinite and compact).
- `TotallyDisconnectedSpace.t1Space` and `TotallySeparatedSpace.t25Space` are global instances in
  namespace `TopologyByExample` once imported; `discreteTopology_of_*`, `indiscreteTopology_of_*`
  and `alexandrovDiscrete_of_*` are theorems (making them instances would create loops).
- `Wip/HornProdExample.lean` defines `TopologyByExample.Slices.ProdExample.preconnectedSpace_prod_iff`;
  no clash, but opening both namespaces would make the short name ambiguous.
- `holds_of_homeomorph`: `pathPreconnectedSpace_congr`, `zeroDimensionalSpace_congr`; for TS and
  TD use the `_of_injective` lemmas with `e.continuous e.injective`; C, LC, LPC have Mathlib
  homeomorphism lemmas (or use the surjective / quotient forms).
