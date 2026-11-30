# Parcel: the seven connectedness properties on the existing spaces

Working note by an AI agent (Claude), 2026-11-30. Lean only, in the holding directory; nothing in
`content/`, nothing committed.

Modules (all build with no errors or warnings, pass `lake exe runLinter`, no `sorry`, every
declaration depends only on `propext`, `Classical.choice`, `Quot.sound`):

- `lean/TopologyByExample/Wip/ConnectednessCellsGeneral.lean`: three general lemmas.
- `lean/TopologyByExample/Wip/ConnectednessCells.lean`: the per-space facts, each in its space's
  namespace.
- `lean/TopologyByExample/Wip/ConnectednessCellsCheck.lean`: a check, not content. For each row
  pattern a theorem `ConnectednessCells.row_XXXXXXX` derives all seven values from the direct
  facts using only the basis lemmas; an `example` per space applies it. **All 32 spaces below (the 27 published and the 5 from the holding directory) are
  settled on all seven properties in Lean.** It is a test file (examples), not meant for
  integration as is.

Abbreviations: C connected (`PreconnectedSpace`), PC path connected (`PathPreconnectedSpace`),
LC, LPC, TD, TS, ZD. Rows are written in the order C PC LC LPC TD TS ZD.

## General lemmas (`ConnectednessCellsGeneral.lean`, namespace `TopologyByExample`)

| declaration | statement |
|---|---|
| `not_preconnectedSpace_of_nontrivial` | a nontrivial totally disconnected space is not connected |
| `locallyConnectedSpace_of_preirreducibleSpace` | a space in which any two nonempty open sets meet is locally connected |
| `totallySeparatedSpace_of_wellFoundedLT` | a well order with its order topology is totally separated |

Possible content theorems: the second ("hyperconnected ⇒ locally connected", with secondary
property *hyperconnected* / irreducible) would make cofinite ℕ LC a derivation from an existing
Mathlib instance (`IrreducibleSpace (CofiniteTopology ℕ)`) rather than a fact. The first is not a
Horn clause of the study (needs `nontrivial`), so it stays inside the per-space facts.

## The table

"fact" = directly proved; the derivation column says how the other six follow. ¬discrete always
comes from an existing negative value via an existing theorem "discrete ⇒ P" (P = metrizable,
first countable, WLC, perfectly normal, completely normal, normal, T₂, T₂½, ...), and then
¬C, ¬LC come from basis 9 and 10 (C ∧ TD ⇒ discrete, LC ∧ TD ⇒ discrete); ¬PC from ¬C, ¬LPC from
¬LC.

### `1111111`: one-point space (`Unit`)

No fact: subsingleton, so discrete and indiscrete (Mathlib instances); C, PC, LPC, ZD, TS all by
instance.

### `0011111`: discrete ℕ, discrete ℝ

| space | fact | rest |
|---|---|---|
| discrete ℕ | ¬C: `DiscreteNat.not_preconnectedSpace` | LC LPC TD TS ZD from discrete; ¬PC from ¬C |
| discrete ℝ | ¬C: `DiscreteReals.not_preconnectedSpace` | as above |

(`TopologyByExample.DiscreteNat` is a new namespace; there is no `Spaces/DiscreteNat.lean`.)

### `0000111` (zero-dimensional): 18 spaces

| space | direct fact | ¬discrete from |
|---|---|---|
| ℚ | none: ZD is Mathlib's instance "countable ∧ completely regular ⇒ ZD" | ¬WLC |
| Arens–Fort | none: the same instance | ¬first countable |
| Baire space ℕ^ℕ | none: countable-power transfer of ZD | ¬LC via `locallyConnectedSpace_pi_nat_iff` (ℕ^ℕ LC ⇒ ℕ C, false) |
| double arrow | none: `DoubleArrow.instZeroDimensionalSpace` exists | ¬metrizable (the note's worry about needing ¬finite is unfounded) |
| ω₁ | **ZD**: `OmegaOne.instZeroDimensionalSpace` (through the new `OmegaOne.instTotallySeparatedSpace` and Mathlib's T₂ ∧ TD ∧ WLC ⇒ ZD) | ¬perfectly normal |
| ω₁^ℕ | none: power transfer | ¬LC via the power transfer and ω₁ ¬LC |
| Sorgenfrey line | **ZD**: `SorgenfreyLine.instZeroDimensionalSpace` ([a, b) clopen base) | ¬metrizable |
| Sorgenfrey plane | none: product transfer | ¬LC via `locallyConnectedSpace_prod_iff` |
| rational sequence topology | none: ZD by instance (existing TS + T₂ + locally compact, Mathlib's T₂ ∧ TD ∧ WLC ⇒ ZD) | ¬normal |
| its one-point compactification | none: `zeroDimensionalSpace_onePoint` (instance; confirmed found by instance search) | ¬LC via `locallyConnectedSpace_of_onePoint` |
| βℕ (`Ultrafilter ℕ`) | none: Mathlib's `instTotallyDisconnectedSpaceUltrafilter`, then T₂ ∧ TD ∧ WLC ⇒ ZD | ¬completely normal |
| Franklin–Rajagopalan space | none: existing TS + WLC + T₂ give ZD by instance | ¬perfectly normal |
| FR power | none: power transfer | ¬LC via power transfer |
| FR ⊕ (RS)⁺ | none: sum transfer | ¬LC via `locallyConnectedSpace_sum_iff` |
| FR^ℕ ⊕ (RS)⁺ | none: sum transfer | ¬LC via sum transfer |
| **FR initial part** (Wip) | **ZD**: `FranklinRajagopalanInitial.instZeroDimensionalSpace` (open subspace of FR, `zeroDimensionalSpace_of_isInducing`) | ¬perfectly normal |
| **FR initial ⊕ ℕ** (Wip) | none: sum transfer | ¬LC via sum transfer |
| **FR × FR⁺** (plank, Wip) | none: ZD by instance (FR ZD ∧ WLC ⇒ FR⁺ ZD; product) | ¬first countable |

15 published spaces and 3 from the holding directory.

### `0000110`: Mysior's space, the Franklin–Rajagopalan space with a point

| space | facts | rest |
|---|---|---|
| Mysior | TS (`Mysior.instTotallySeparatedSpace`, exists); ¬ZD (`Mysior.not_zeroDimensionalSpace`, exists; or from ZD ⇒ completely regular and ¬CR) | ¬discrete from ¬first countable |
| **FR with a point** (Wip) | TS (`FranklinRajagopalanPoint.instTotallySeparatedSpace`, exists) | **¬ZD from ZD ⇒ completely regular (Mathlib instance) and the existing ¬CR**; ¬discrete from ¬first countable |

### `0000100`: the countable non-Urysohn space

Fact: **TD**, `NonUrysohn.instTotallyDisconnectedSpace` (new). ¬TS from TS ⇒ T₂½ (basis file) and
the existing ¬T₂½; ¬ZD from ZD ∧ T₀ ⇒ TS; ¬discrete from ¬T₂½. The note was right.

### `1010000`: cofinite ℕ, lexicographic square

| space | facts | rest |
|---|---|---|
| cofinite ℕ | C (`CofiniteNat.connectedSpace`, exists); **LC** `CofiniteNat.locallyConnectedSpace` (new, via `locallyConnectedSpace_of_preirreducibleSpace`); ¬PC: `CofiniteNat.not_forall_joined` (`Wip/Sierpinski.lean`) | ¬LPC (C ∧ LPC ⇒ PC); ¬TD (C ∧ TD ⇒ discrete ⇒ T₂, ¬T₂); ¬TS; ¬ZD (C ∧ ZD ⇒ LPC) |
| lexicographic square | C (`LexicographicSquare.instConnectedSpace`, exists); LC `LexicographicSquare.instLocallyConnectedSpace` (**imported** from `Wip/LexicographicSquarePaths.lean`, the cone agent's); ¬PC: `LexicographicSquare.not_pathPreconnectedSpace` (new one-line wrapper of that file's `not_pathConnectedSpace` for the empty-tolerant class) | as cofinite ℕ, with ¬discrete from ¬metrizable |

### `1000000`: the K-topology

All three new, in `ConnectednessCells.lean`, namespace `TopologyByExample.KTopology`:

- **C** `KTopology.preconnectedSpace`: (−∞, 0) and (0, ∞) are images of connected sets under
  `toReal.symm`, continuous away from 0; 0 is in the closure of each; union of the two closures-
  with-0 is everything.
- **¬PC** `KTopology.not_pathPreconnectedSpace`: a path from 0 to 1 has, by the intermediate value
  theorem, all of K in its image; K is closed (`isClosed_kSet`) and discrete (new
  `KTopology.isDiscrete_kSet`), so K ∩ image is compact discrete, hence finite; K is infinite
  (`KTopology.infinite_kSet`).
- **¬LC** `KTopology.not_locallyConnectedSpace`: a connected open V with 0 ∈ V ⊆ ℝ ∖ K contains a
  positive point p (`KTopology.exists_pos_mem_of_mem_nhds`); with 1/n < p in K, the open sets
  (−∞, 1/n), (1/n, ∞) split V.

Rest: ¬LPC from ¬LC; ¬TD from C ∧ TD ⇒ discrete and ¬metrizable; ¬TS; ¬ZD from C ∧ ZD ⇒ LPC.

### `1111000`: Sierpiński space, both open extensions, the left ray topology

| space | facts | rest |
|---|---|---|
| Sierpiński space (`Prop`) | **PC** `Sierpinski.pathPreconnectedSpace`, **LPC** `Sierpinski.locallyPathConnectedSpace` (both new, from `pathPreconnectedSpace_of_forall_specializes True` and its LPC twin; helper `Sierpinski.true_specializes`) | C, LC by instance; ¬TD, ¬TS from ¬T₁; ¬ZD from ZD ∧ T₀ ⇒ TS ⇒ T₁ |
| ω₁ open extension | none: `OpenExtension.instPathPreconnectedSpace`, `instLocallyPathConnectedSpace` | as above (T₀ by `OpenExtension.instT0Space`, ¬T₁ existing) |
| ω₁^ℕ open extension | none: as above | as above |
| **left ray on ω₁** (Wip) | **PC** `LeftRay.instPathPreconnectedSpace`, **LPC** `LeftRay.instLocallyPathConnectedSpace` (new; `⊥` specializes to every point) | C, LC by instance; ¬TD ¬TS ¬ZD as above (T₀ existing, ¬T₁ `LeftRay.not_t1Space`) |

The CSV derives the Sierpiński space's C and LPC (Finite ⇒ Alexandrov-discrete ⇒ LPC); in fact
`Prop` is not found to be Alexandrov-discrete by instance search, so the "point whose closure is
everything" route (PC and LPC directly) is the one used. If content prefers, LPC ∧ C gives PC.

Left ray: PC holds (the brief asked); every point is in the closure of 0, so any two points are
joined through 0, and the same gives LPC.

### `1111001`: indiscrete pair

None: indiscrete ⇒ PC (basis file instance), LPC (Mathlib via Alexandrov-discrete), ZD (Mathlib),
C, LC; ¬TD, ¬TS from ¬T₁ (from the existing ¬T₀).

## Directly proved declarations (new)

`ConnectednessCells.lean`: `DiscreteNat.not_preconnectedSpace`,
`DiscreteReals.not_preconnectedSpace`, `SorgenfreyLine.instZeroDimensionalSpace`,
`OmegaOne.instTotallySeparatedSpace`, `OmegaOne.instZeroDimensionalSpace`,
`FranklinRajagopalanInitial.instZeroDimensionalSpace`, `NonUrysohn.isOpen_of_forall_iso_mem`
(helper), `NonUrysohn.instTotallyDisconnectedSpace`, `CofiniteNat.locallyConnectedSpace`,
`Sierpinski.true_specializes`, `Sierpinski.pathPreconnectedSpace`,
`Sierpinski.locallyPathConnectedSpace`, `LeftRay.instPathPreconnectedSpace`,
`LeftRay.instLocallyPathConnectedSpace`, `KTopology.toReal_symm_zero_notMem`,
`KTopology.exists_pos_mem_of_mem_nhds`, `KTopology.preconnectedSpace`, `KTopology.infinite_kSet`,
`KTopology.isDiscrete_kSet`, `KTopology.not_pathPreconnectedSpace`,
`KTopology.not_locallyConnectedSpace`, `LexicographicSquare.not_pathPreconnectedSpace`.

## Where the note (grid-existing.csv / §4.3) was wrong or overstated

- Nothing in the expected values was wrong for the 27 published spaces.
- **The Franklin–Rajagopalan space with a point is `0000110`, not zero-dimensional**: it is totally
  separated but not completely regular (existing), and zero-dimensional spaces are completely
  regular. (It is not among the note's 27; recorded because a reader might assume all
  Franklin–Rajagopalan variants are ZD.)
- βℕ needs no fact at all (Mathlib has `TotallyDisconnectedSpace (Ultrafilter α)`, and compact
  T₂ TD ⇒ ZD); ω₁ needs ZD (proved), the CSV's claim that intervals are clopen is not needed.
- Double arrow: ¬discrete comes from ¬metrizable (discrete ⇒ metrizable), no ¬finite needed.
- Sierpiński space: `Prop` is not Alexandrov-discrete by instance search (Mathlib lacks
  `Finite ⇒ AlexandrovDiscrete` as an instance that fires here); used the specialization route.

## Duplicates and imports

- Imported from `Wip/LexicographicSquarePaths.lean` (cone agent): `LexicographicSquare.instLocallyConnectedSpace`,
  `LexicographicSquare.not_pathConnectedSpace`. Nothing duplicated. My
  `LexicographicSquare.not_pathPreconnectedSpace` is a wrapper; when integrating it could move into
  that file.
- `Wip/ConeLexicographicSquare.lean`'s `locallyConnectedSpace_onePoint` not used.
- `Wip/Sierpinski.lean`'s `CofiniteNat.not_forall_joined` used (in the check file only).

## Unsettled

Nothing. Every cell of all 32 spaces (27 published; from the holding directory the left ray,
FR initial, FR initial ⊕ ℕ, FR with a point, the plank) is settled in Lean, checked by
`ConnectednessCellsCheck.lean`.
