/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Theorems.CardinalInvariantDefinitions
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.SeparationAndHomogeneity

/-!
# Cellularity and weight of `RowSpace κ`

For every infinite cardinal `κ`, the space `RowSpace κ` has cellularity exactly `κ`
(`topCellularity_rowSpace`) and weight exactly `2^κ` (`topWeight_rowSpace`). Hence
(`exists_homogeneous_compact_cellularity`) for every infinite cardinal `κ` there is a
zero-dimensional, homogeneous and 2-homogeneous compact Hausdorff space of cellularity `κ` and
weight `2^κ`; in particular the cellularity of homogeneous compacta is unbounded.

For `HomogeneousCellularityAlephOne` this gives cellularity `ℵ₁` and weight `2^{ℵ₁}`.

The mathematical proof was originally written by GPT-6.3 Astra and formalized in Lean 4 by
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.HomogeneousCellularity

/-- The topological weight of `RowSpace κ` is `2^κ`. -/
theorem topWeight_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topWeight (RowSpace κ) = (2 : Cardinal.{0}) ^ κ := by
  apply le_antisymm
  · obtain ⟨ℬ, hℬ_basis, _, hℬ_card⟩ := exists_clopen_basis_rowSpace hκ
    have hmem : #ℬ ∈ {c : Cardinal.{0} |
        ∃ ℬ' : Set (Set (RowSpace κ)), TopologicalSpace.IsTopologicalBasis ℬ' ∧ #ℬ' = c} :=
      ⟨ℬ, hℬ_basis, rfl⟩
    exact (csInf_le (OrderBot.bddBelow _) hmem).trans hℬ_card
  · apply le_csInf
    · refine ⟨#({U : Set (RowSpace κ) | IsOpen U}), {U : Set (RowSpace κ) | IsOpen U}, ?_, rfl⟩
      refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h) ?_
      intro x u hx hu
      exact ⟨u, hu, hx, Subset.rfl⟩
    · rintro c ⟨ℬ, hℬ_basis, rfl⟩
      exact weight_basis_ge_lambda hκ hℬ_basis

/-- The cellularity of `RowSpace κ` is `κ`. -/
theorem topCellularity_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topCellularity (RowSpace κ) = κ := by
  apply le_antisymm
  · apply csSup_le
    · exact ⟨0, ∅, by simp, by simp, by simp⟩
    · rintro c ⟨𝒰, hne, hdisj, rfl⟩
      exact cellularity_le_kappa hκ hne hdisj
  · obtain ⟨𝒰, hne, hdisj, hcard⟩ := exists_pairwiseDisjoint_open_kappa hκ
    have hmem : #𝒰 ∈ {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} :=
      ⟨𝒰, hne, hdisj, rfl⟩
    have hbdd : BddAbove {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} := by
      refine ⟨#(Set (RowSpace κ)), ?_⟩
      rintro c ⟨𝒰', _, _, rfl⟩
      exact Cardinal.mk_subtype_le _
    exact hcard.ge.trans (le_csSup hbdd hmem)

/-- For every infinite cardinal `κ`, there exists a zero-dimensional homogeneous (in fact,
strongly 2-homogeneous) compact Hausdorff space of cellularity `κ` and weight `2^κ`. -/
theorem exists_homogeneous_compact_cellularity (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      IsHomogeneousSpace X ∧
      TwoHomogeneous X ∧
      topCellularity X = κ ∧
      topWeight X = (2 : Cardinal.{0}) ^ κ := by
  refine ⟨RowSpace κ, inferInstance, inferInstance, inferInstance, ?_, ?_,
    topCellularity_rowSpace hκ, topWeight_rowSpace hκ⟩
  · exact (homogeneousSpace_rowSpace hκ).out
  · exact (stronglyTwoHomogeneousSpace_rowSpace hκ).out

namespace HomogeneousCellularityAlephOne

/-- The cellularity of `HomogeneousCellularityAlephOne` is `ℵ₁` and its weight is `2^{ℵ₁}`. -/
theorem topCellularity_eq_and_topWeight_eq :
    topCellularity HomogeneousCellularityAlephOne = Order.succ ℵ₀ ∧
      topWeight HomogeneousCellularityAlephOne = (2 : Cardinal.{0}) ^ Order.succ ℵ₀ :=
  ⟨topCellularity_rowSpace aleph0_le, topWeight_rowSpace aleph0_le⟩

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity
