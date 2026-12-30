/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Subgroup
public import TopologyByExample.Spaces.SplitLuzin.Symmetry
public import TopologyByExample.Spaces.SplitLuzin.RealFunctions
public import TopologyByExample.Spaces.SplitLuzin.Square
public import TopologyByExample.Spaces.SplitLuzin.Powers

/-!
# Splitting the points of an additive Luzin subgroup after countable deletions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open CoverGames

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- A choice of the labels used in the example. -/
def data : Data := Classical.choice (exists_group hCH)

/-- The two points over each group element, with countable deletions
in their one-sided neighbourhoods. -/
abbrev Space := Twin ((data hCH).H : Set ℝ)

instance : Nonempty (Space hCH) := ⟨⟨0, false⟩⟩

instance : Uncountable (Space hCH) :=
  ⟨fun _ ↦ (data hCH).small.not_countable_type (Surjective.countable
    (show Surjective (Twin.label (S := ((data hCH).H : Set ℝ))) from
      fun a ↦ ⟨⟨a, false⟩, rfl⟩))⟩

theorem cardinality : CardinalityContinuum (Space hCH) := by
  let S := ((data hCH).H : Set ℝ)
  let e : Space hCH ≃ S × Bool :=
    ⟨fun x ↦ (x.label, x.side), fun z ↦ ⟨z.1, z.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  change Cardinal.mk _ = _
  rw [Cardinal.mk_congr e]
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  have hc : Cardinal.mk S = Cardinal.continuum := (data hCH).small.cardinalityContinuum_of_ch hCH
  rw [← hc]
  exact Cardinal.mk_le_of_injective (show Injective (fun a : S ↦ (a, false)) from
    fun _ _ h ↦ congrArg Prod.fst h)

theorem example_homogeneous : HomogeneousSpace (Space hCH) := homogeneous

theorem example_separated : TotallySeparatedSpace (Space hCH) := separated

theorem example_closed : CountableSetsClosed (Space hCH) := countable_closed

theorem example_nodec : NodecSpace (Space hCH) := nodec (data hCH).small

theorem example_baire : BaireSpace (Space hCH) := baire (data hCH).small (data hCH).large

theorem example_no_isolated : ¬ HasIsolatedPoint (Space hCH) := by
  rintro ⟨x, hx⟩
  exact large_open (data hCH).large hx (singleton_nonempty _) (countable_singleton x)

theorem example_omega : Wins .omega .one .sequence (Space hCH) :=
  selection (data hCH).selection

theorem example_lindelof : HereditarilyLindelofSpace (Space hCH) :=
  hereditarilyLindelof (data hCH).small

theorem example_no_small : ¬ SmallDiagonal (Space hCH) := not_small (data hCH).small

theorem example_no_projective : ¬ ProjectivelyHurewicz (Space hCH) :=
  not_projective (data hCH).small

theorem example_no_dimension : ¬ CountableDimensionalSpace (Space hCH) :=
  not_countable_dimensional (data hCH).small

theorem example_no_supported : ¬ StronglyLocallyHomogeneousSpace (Space hCH) :=
  not_supported (data hCH).small

theorem example_hereditary (A : Set (Space hCH)) : Wins .point .one .sequence A :=
  hereditary (data hCH).small A

theorem example_powers (n : ℕ) : Wins .point .one .sequence (Fin n → Space hCH) :=
  omega_selection_iff_fin.mp (example_omega hCH) n

theorem example_spread : ¬ CountableSpread (Space hCH × Space hCH) :=
  not_countable_spread (data hCH).small

theorem example_classification (A : Set (Space hCH)) :
    (SmallDiagonal A ↔ (doubled A).Countable) ∧
      (SeparableCompression A ↔ (doubled A).Countable) :=
  classification_all (data hCH).small A

theorem example_regular (A : Set (Space hCH))
    (ha : SemiregularSpace A ∨ StronglyLocallyHomogeneousSpace A) : A.Countable :=
  countable_if (data hCH).small A ha

theorem example_projective {ι : Type*} [Finite ι] (A : Set (ι → Space hCH))
    (hp : ProjectivelyHurewicz A) : A.Countable :=
  small_powers (data hCH).small A hp

theorem example_no_fSpace : ¬ FSpace (Space hCH) := not_fSpace (data hCH).small

theorem example_fSpace (A : Set (Space hCH)) [FSpace A] :
    A.Countable ∧ DiscreteTopology A :=
  ⟨countable_of_fSpace (data hCH).small A, discrete_of_fSpace A⟩

end TopologyByExample.SplitLuzin
