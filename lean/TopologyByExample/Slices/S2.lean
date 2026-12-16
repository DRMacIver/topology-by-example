/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Data.Rat.Encodable
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Slices.Horn
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Compactness

/-!
# The second study: compactness and its variants

The study `compactness` (`content/slices/compactness.md`, Lean name `S2`) has seven properties,
in this order:

| index | property | Mathlib |
|---|---|---|
| 0 | compact | `CompactSpace` |
| 1 | σ-compact | `SigmaCompactSpace` |
| 2 | Lindelöf | `LindelofSpace` |
| 3 | countably compact | `CountablyCompactSpace` |
| 4 | sequentially compact | `SeqCompactSpace` |
| 5 | weakly locally compact | `WeaklyLocallyCompactSpace` |
| 6 | Hausdorff | `T2Space` |

Its theory is seven Horn clauses (`S2.data.clauses`), and its base library has eight spaces, in
the order of the content's `base_spaces`:

| index | row | base space | here |
|---|---|---|---|
| 0 | `1111111` | one-point space | `Unit` |
| 1 | `1111110` | Sierpiński space | `Prop` |
| 2 | `0010001` | Sorgenfrey line | field `sorgenfreyLine` |
| 3 | `0110001` | rational numbers | `ℚ` |
| 4 | `0001101` | countable power of `ω₁` | field `omegaOnePower` |
| 5 | `0110011` | countably infinite discrete space | `ℕ` |
| 6 | `1111011` | Stone–Čech compactification of `ℕ` | `Ultrafilter ℕ` |
| 7 | `0001111` | first uncountable ordinal `ω₁` | field `omegaOne` |

The data here is checked against `content/` by the generated file
`TopologyByExample.Generated.SliceCheck`, which also checks that `S2.data.solve` agrees with
the Python implementation of the algorithm on all 128 rows.

## Main statements

* `S2.valid`, `S2.sumConjunctive`, `S2.covers`: the three hypotheses of the general theorems.
  All seven clauses and all seven sum lemmas are proved.
* `S2.not_realises_of_solve_eq_refuted`: no space, in any universe, realises a refuted row.
* `S2.solve_correct` and `S2.exists_realises_iff_consistent`: correctness and completeness of
  the algorithm for any base library `S2.BaseSpaces`. Five of its eight spaces are filled in here;
  the Sorgenfrey line, `ω₁` and `ω₁^ℕ` are fields, supplied (through `realises_sorgenfreyLine`,
  `realises_omegaOnePower` and `realises_omegaOne`) in `TopologyByExample.Slices.S2.Complete`,
  which states both results unconditionally.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.Slices.S2

universe u v

/-! ### The properties -/

/-- Compactness (`CompactSpace`). -/
def compact : SpaceProperty.{u} := ⟨fun X _ ↦ CompactSpace X⟩

/-- σ-compactness (`SigmaCompactSpace`). -/
def sigmaCompact : SpaceProperty.{u} := ⟨fun X _ ↦ SigmaCompactSpace X⟩

/-- The Lindelöf property (`LindelofSpace`). -/
def lindelof : SpaceProperty.{u} := ⟨fun X _ ↦ LindelofSpace X⟩

/-- Countable compactness (`CountablyCompactSpace`). -/
def countablyCompact : SpaceProperty.{u} := ⟨fun X _ ↦ CountablyCompactSpace X⟩

/-- Sequential compactness (`SeqCompactSpace`). -/
def seqCompact : SpaceProperty.{u} := ⟨fun X _ ↦ SeqCompactSpace X⟩

/-- Weak local compactness (`WeaklyLocallyCompactSpace`). -/
def weaklyLocallyCompact : SpaceProperty.{u} := ⟨fun X _ ↦ WeaklyLocallyCompactSpace X⟩

/-- The Hausdorff property (`T2Space`). -/
def t2 : SpaceProperty.{u} := ⟨fun X _ ↦ T2Space X⟩

/-- The properties of S2, in study order. -/
def prop : Fin 7 → SpaceProperty.{u} :=
  ![compact, sigmaCompact, lindelof, countablyCompact, seqCompact, weaklyLocallyCompact, t2]

/-- The space `X` realises the row `r` of S2. -/
abbrev Realises (X : Type u) [TopologicalSpace X] (r : Row 7) : Prop :=
  Slices.Realises prop X r

/-- Every S2 property is sum-conjunctive. -/
theorem sumConjunctive : ∀ i, (prop.{u} i).SumConjunctive := by
  intro i
  fin_cases i <;> intro X Y _ _
  exacts [compactSpace_sum_iff, sigmaCompactSpace_sum_iff, lindelofSpace_sum_iff,
    countablyCompactSpace_sum_iff, seqCompactSpace_sum_iff, weaklyLocallyCompactSpace_sum_iff,
    t2Space_sum_iff]

/-- The S2 properties are invariant under homeomorphisms, also between universes. -/
theorem holds_of_homeomorph {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (i : Fin 7) (h : (prop.{u} i).Holds X) : (prop.{v} i).Holds Y := by
  fin_cases i
  · have : CompactSpace X := h
    exact e.symm.isClosedEmbedding.compactSpace
  · have : SigmaCompactSpace X := h
    exact e.symm.isClosedEmbedding.sigmaCompactSpace
  · have : LindelofSpace X := h
    exact e.symm.isClosedEmbedding.LindelofSpace
  · have : CountablyCompactSpace X := h
    exact e.symm.isClosedEmbedding.countablyCompactSpace
  · have : SeqCompactSpace X := h
    exact e.symm.isClosedEmbedding.seqCompactSpace
  · have : WeaklyLocallyCompactSpace X := h
    exact e.symm.isClosedEmbedding.weaklyLocallyCompactSpace
  · have : T2Space X := h
    exact e.symm.isEmbedding.t2Space

/-- Homeomorphic spaces, possibly in different universes, realise the same S2 rows. -/
theorem Realises.of_homeomorph {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) {r : Row 7} (h : Realises X r) : Realises Y r :=
  fun i ↦ ⟨fun hY ↦ (h i).1 (holds_of_homeomorph e.symm i hY),
    fun hr ↦ holds_of_homeomorph e i ((h i).2 hr)⟩

/-! ### The combinatorial data -/

/-- The combinatorial data of S2. The clauses are listed in the order in which the content's
algorithm prefers them (fewest literals, then theorem id):

0. `compact-implies-countably-compact`
1. `compact-implies-sigma-compact`
2. `compact-implies-weakly-locally-compact`
3. `sequentially-compact-implies-countably-compact`
4. `sigma-compact-implies-lindelof`
5. `lindelof-countably-compact-implies-compact`
6. `lindelof-weakly-locally-compact-implies-sigma-compact`

The base rows are those of the base spaces in the content's order, and the top space is the
one-point space. -/
def data : SliceData 7 8 where
  clauses :=
    [⟨[0], some 3⟩, ⟨[0], some 1⟩, ⟨[0], some 5⟩, ⟨[4], some 3⟩, ⟨[1], some 2⟩,
      ⟨[2, 3], some 0⟩, ⟨[2, 5], some 1⟩]
  baseRow :=
    ![![true, true, true, true, true, true, true],
      ![true, true, true, true, true, true, false],
      ![false, false, true, false, false, false, true],
      ![false, true, true, false, false, false, true],
      ![false, false, false, true, true, false, true],
      ![false, true, true, false, false, true, true],
      ![true, true, true, true, false, true, true],
      ![false, false, false, true, true, true, true]]
  top := 0

/-- The S2 clauses are theorems, for spaces in every universe. -/
theorem valid : data.Valid prop.{u} := by
  intro c hc X _ h
  simp only [data, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have : CompactSpace X := h 0 (by simp)
    exact (inferInstance : CountablyCompactSpace X)
  · have : CompactSpace X := h 0 (by simp)
    exact (inferInstance : SigmaCompactSpace X)
  · have : CompactSpace X := h 0 (by simp)
    exact (inferInstance : WeaklyLocallyCompactSpace X)
  · have : SeqCompactSpace X := h 4 (by simp)
    exact (inferInstance : CountablyCompactSpace X)
  · have : SigmaCompactSpace X := h 1 (by simp)
    exact (inferInstance : LindelofSpace X)
  · have : LindelofSpace X := h 2 (by simp)
    have : CountablyCompactSpace X := h 3 (by simp)
    exact LindelofSpace.compactSpace
  · have : LindelofSpace X := h 2 (by simp)
    have : WeaklyLocallyCompactSpace X := h 5 (by simp)
    exact sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-- Every consistent row of S2 is the row of its witness expression: the meet of the base rows
above it. Checked by kernel evaluation over all 128 rows. -/
theorem covers : data.Covers := by decide

/-- Exactly 22 of the 128 rows of S2 are consistent. -/
theorem card_consistent :
    ((Row.all 7).filter fun r ↦ decide (data.Consistent r)).length = 22 := by
  decide

/-! ### Completing the base rows

For each base row, a few values determine the rest of the row through the clauses. -/

section Rows

variable {X : Type u} [TopologicalSpace X]

/-- A compact, sequentially compact Hausdorff space has the row `1111111`. -/
theorem realises_onePointSpace [CompactSpace X] [SeqCompactSpace X] [T2Space X] :
    Realises X (data.baseRow 0) :=
  data.realises_of_determines valid (cells := [(0, true), (4, true), (6, true)])
    ⟨iff_of_true ‹CompactSpace X› rfl, iff_of_true ‹SeqCompactSpace X› rfl,
      iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A compact, sequentially compact, non-Hausdorff space has the row `1111110`. -/
theorem realises_sierpinskiSpace [CompactSpace X] [SeqCompactSpace X] (h : ¬T2Space X) :
    Realises X (data.baseRow 1) :=
  data.realises_of_determines valid (cells := [(0, true), (4, true), (6, false)])
    ⟨iff_of_true ‹CompactSpace X› rfl, iff_of_true ‹SeqCompactSpace X› rfl,
      iff_of_false h Bool.false_ne_true⟩
    (by decide)

/-- A Lindelöf Hausdorff space that is not σ-compact has the row `0010001`. -/
theorem realises_sorgenfreyLine [LindelofSpace X] [T2Space X] (h : ¬SigmaCompactSpace X) :
    Realises X (data.baseRow 2) :=
  data.realises_of_determines valid (cells := [(1, false), (2, true), (6, true)])
    ⟨iff_of_false h Bool.false_ne_true, iff_of_true ‹LindelofSpace X› rfl,
      iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A σ-compact Hausdorff space that is not weakly locally compact has the row `0110001`. -/
theorem realises_rationals [SigmaCompactSpace X] [T2Space X] (h : ¬WeaklyLocallyCompactSpace X) :
    Realises X (data.baseRow 3) :=
  data.realises_of_determines valid (cells := [(1, true), (5, false), (6, true)])
    ⟨iff_of_true ‹SigmaCompactSpace X› rfl, iff_of_false h Bool.false_ne_true,
      iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A sequentially compact Hausdorff space that is neither Lindelöf nor weakly locally compact
has the row `0001101`. -/
theorem realises_omegaOnePower [SeqCompactSpace X] [T2Space X] (hl : ¬LindelofSpace X)
    (hw : ¬WeaklyLocallyCompactSpace X) : Realises X (data.baseRow 4) :=
  data.realises_of_determines valid (cells := [(2, false), (4, true), (5, false), (6, true)])
    ⟨iff_of_false hl Bool.false_ne_true, iff_of_true ‹SeqCompactSpace X› rfl,
      iff_of_false hw Bool.false_ne_true, iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A σ-compact, weakly locally compact Hausdorff space that is not compact has the row
`0110011`. -/
theorem realises_discreteNaturals [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] [T2Space X]
    (h : ¬CompactSpace X) : Realises X (data.baseRow 5) :=
  data.realises_of_determines valid (cells := [(0, false), (1, true), (5, true), (6, true)])
    ⟨iff_of_false h Bool.false_ne_true, iff_of_true ‹SigmaCompactSpace X› rfl,
      iff_of_true ‹WeaklyLocallyCompactSpace X› rfl, iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A compact Hausdorff space that is not sequentially compact has the row `1111011`. -/
theorem realises_stoneCechNaturals [CompactSpace X] [T2Space X] (h : ¬SeqCompactSpace X) :
    Realises X (data.baseRow 6) :=
  data.realises_of_determines valid (cells := [(0, true), (4, false), (6, true)])
    ⟨iff_of_true ‹CompactSpace X› rfl, iff_of_false h Bool.false_ne_true,
      iff_of_true ‹T2Space X› rfl⟩
    (by decide)

/-- A sequentially compact, weakly locally compact Hausdorff space that is not Lindelöf has the
row `0001111`. -/
theorem realises_omegaOne [SeqCompactSpace X] [WeaklyLocallyCompactSpace X] [T2Space X]
    (h : ¬LindelofSpace X) : Realises X (data.baseRow 7) :=
  data.realises_of_determines valid (cells := [(2, false), (4, true), (5, true), (6, true)])
    ⟨iff_of_false h Bool.false_ne_true, iff_of_true ‹SeqCompactSpace X› rfl,
      iff_of_true ‹WeaklyLocallyCompactSpace X› rfl, iff_of_true ‹T2Space X› rfl⟩
    (by decide)

end Rows

/-- The one-point space `Unit` realises the row `1111111`. -/
theorem realises_unit : Realises (TopCat.of Unit) (data.baseRow 0) :=
  realises_onePointSpace (X := Unit)

/-- The Sierpiński space `Prop` realises the row `1111110`. -/
theorem realises_prop : Realises (TopCat.of Prop) (data.baseRow 1) :=
  realises_sierpinskiSpace (X := Prop) Sierpinski.not_t2Space

/-- The rational numbers realise the row `0110001`. -/
theorem realises_rat : Realises (TopCat.of ℚ) (data.baseRow 3) :=
  have : SigmaCompactSpace ℚ := sigmaCompactSpace_of_countable
  realises_rationals (X := ℚ) Rationals.not_weaklyLocallyCompactSpace

/-- The countably infinite discrete space `ℕ` realises the row `0110011`. -/
theorem realises_nat : Realises (TopCat.of ℕ) (data.baseRow 5) :=
  have : SigmaCompactSpace ℕ := sigmaCompactSpace_of_countable
  realises_discreteNaturals (X := ℕ) fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

/-- The space of ultrafilters on `ℕ` realises the row `1111011`. -/
theorem realises_ultrafilter_nat : Realises (TopCat.of (Ultrafilter ℕ)) (data.baseRow 6) :=
  realises_stoneCechNaturals (X := Ultrafilter ℕ) StoneCechNaturals.not_seqCompactSpace

/-! ### The base library and the main theorems -/

/-- The base library of S2: a space in `Type` realising each base row. Five spaces are filled in
by default; the Sorgenfrey line, `ω₁` and `ω₁^ℕ` are supplied by `S2.baseSpaces` in
`TopologyByExample.Slices.S2.Complete`. -/
structure BaseSpaces : Type 1 where
  /-- The one-point space (row `1111111`). -/
  onePointSpace : TopCat.{0} := TopCat.of Unit
  onePointSpace_realises : Realises onePointSpace (data.baseRow 0) := by
    exact TopologyByExample.Slices.S2.realises_unit
  /-- The Sierpiński space (row `1111110`). -/
  sierpinskiSpace : TopCat.{0} := TopCat.of Prop
  sierpinskiSpace_realises : Realises sierpinskiSpace (data.baseRow 1) := by
    exact TopologyByExample.Slices.S2.realises_prop
  /-- The Sorgenfrey line (row `0010001`). -/
  sorgenfreyLine : TopCat.{0}
  sorgenfreyLine_realises : Realises sorgenfreyLine (data.baseRow 2)
  /-- The rational numbers (row `0110001`). -/
  rationals : TopCat.{0} := TopCat.of ℚ
  rationals_realises : Realises rationals (data.baseRow 3) := by
    exact TopologyByExample.Slices.S2.realises_rat
  /-- The countable power of the first uncountable ordinal (row `0001101`). -/
  omegaOnePower : TopCat.{0}
  omegaOnePower_realises : Realises omegaOnePower (data.baseRow 4)
  /-- The countably infinite discrete space (row `0110011`). -/
  discreteNaturals : TopCat.{0} := TopCat.of ℕ
  discreteNaturals_realises : Realises discreteNaturals (data.baseRow 5) := by
    exact TopologyByExample.Slices.S2.realises_nat
  /-- The Stone–Čech compactification of the natural numbers (row `1111011`). -/
  stoneCechNaturals : TopCat.{0} := TopCat.of (Ultrafilter ℕ)
  stoneCechNaturals_realises : Realises stoneCechNaturals (data.baseRow 6) := by
    exact TopologyByExample.Slices.S2.realises_ultrafilter_nat
  /-- The first uncountable ordinal (row `0001111`). -/
  omegaOne : TopCat.{0}
  omegaOne_realises : Realises omegaOne (data.baseRow 7)

/-- The base library as a `SliceData.Library`, indexed in the content's order. -/
def BaseSpaces.library (B : BaseSpaces) : data.Library prop.{0} where
  space := ![B.onePointSpace, B.sierpinskiSpace, B.sorgenfreyLine, B.rationals, B.omegaOnePower,
    B.discreteNaturals, B.stoneCechNaturals, B.omegaOne]
  realises b := by
    fin_cases b
    exacts [B.onePointSpace_realises, B.sierpinskiSpace_realises, B.sorgenfreyLine_realises,
      B.rationals_realises, B.omegaOnePower_realises, B.discreteNaturals_realises,
      B.stoneCechNaturals_realises, B.omegaOne_realises]

/-- **Soundness of S2 refutations.** If the algorithm refutes a row, by a clause of S2 the row
violates, then no topological space, in any universe, realises the row. -/
theorem not_realises_of_solve_eq_refuted {r : Row 7} {c : Clause 7}
    (h : data.solve r = .refuted c) (X : Type u) [TopologicalSpace X] : ¬Realises X r :=
  data.not_realises_of_solve_eq_refuted valid h X

/-- **Correctness of the S2 algorithm**, for any base library. -/
theorem solve_correct (B : BaseSpaces) (r : Row 7) :
    (data.solve r).Correct data prop B.library.space r :=
  data.solve_correct valid sumConjunctive B.library covers r

/-- **Completeness of S2**, for any base library: a row is realised by some topological space
(in any given universe) if and only if it satisfies the seven clauses. -/
theorem exists_realises_iff_consistent (B : BaseSpaces) (r : Row 7) :
    (∃ X : TopCat.{u}, Realises X r) ↔ data.Consistent r := by
  refine ⟨fun ⟨X, hX⟩ ↦ valid.consistent hX, fun hr ↦ ?_⟩
  obtain ⟨X, hX⟩ :=
    (data.exists_realises_iff_consistent valid sumConjunctive B.library covers r).2 hr
  exact ⟨TopCat.of (ULift.{u} X), Realises.of_homeomorph Homeomorph.ulift.symm hX⟩

end TopologyByExample.Slices.S2
