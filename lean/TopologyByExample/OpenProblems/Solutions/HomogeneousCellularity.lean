/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Resolutions of van Douwen's, Comfort's, van Mill's, and Arhangel'skii's cellularity problems

For every infinite cardinal `κ`, the space `RowSpace κ` constructed in
`TopologyByExample.Spaces.HomogeneousCellularity` is a compact Hausdorff, zero-dimensional,
homogeneous, strongly 2-homogeneous space of cellularity `κ` and weight `2^κ`.

This resolves four ZFC open problems in `TopologyByExample.OpenProblems`:

* **`TBE-OP-0021`** (`VanDouwenHomogeneousCellularity`): **disproved** by
  `not_vanDouwenHomogeneousCellularity`, taking `κ = Order.succ 𝔠`.
* **`TBE-OP-0241`** (`ComfortCompactHomogeneousCellularityAboveContinuum`): **proved** by
  `comfortCompactHomogeneousCellularityAboveContinuum`, taking `κ = Order.succ 𝔠`.
* **`TBE-OP-0291`** (`VanMillHomogeneousCompactCellularityBound`): **disproved** by
  `not_vanMillHomogeneousCompactCellularityBound`, taking `κ = max ℵ₀ (Order.succ μ)` for any
  proposed bound `μ`.
* **`TBE-OP-1014`** (`PearlH32TwoHomogeneousCompactCellularityGtC`): **proved** by
  `pearlH32TwoHomogeneousCompactCellularityGtC`, taking `κ = Order.succ 𝔠` and using strong
  2-homogeneity of `RowSpace κ`.

The mathematical proof was originally written by GPT-6.3 Astra and formalized in Lean 4 by
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.HomogeneousCellularity TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity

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

/-- Main theorem: for every infinite cardinal `κ`, there exists a zero-dimensional homogeneous
(in fact, strongly 2-homogeneous) compact Hausdorff space of cellularity `κ` and weight `2^κ`. -/
theorem exists_homogeneous_compact_cellularity (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      IsHomogeneousSpace X ∧
      PearlTopologyProceedings1.IsTwoHomogeneous X ∧
      topCellularity X = κ ∧
      topWeight X = (2 : Cardinal.{0}) ^ κ := by
  refine ⟨RowSpace κ, inferInstance, inferInstance, inferInstance, ?_, ?_,
    topCellularity_rowSpace hκ, topWeight_rowSpace hκ⟩
  · exact (homogeneousSpace_rowSpace hκ).out
  · exact (stronglyTwoHomogeneousSpace_rowSpace hκ).out

/-- **Resolution of `TBE-OP-0021` (disproved in ZFC):**
van Douwen's conjecture that every compact Hausdorff homogeneous space has cellularity at most
`𝔠` is false in ZFC. -/
theorem not_vanDouwenHomogeneousCellularity :
    ¬ SetTheoreticFlagship.VanDouwenHomogeneousCellularity := by
  intro hvd
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  have hle : topCellularity X ≤ Cardinal.continuum.{0} :=
    hvd X hC hT2 hHom
  rw [hcel] at hle
  exact not_lt_of_ge hle (Order.lt_succ Cardinal.continuum.{0})

/-- **Resolution of `TBE-OP-0241` (proved in ZFC):**
There exists a compact Hausdorff homogeneous space of cellularity strictly greater than `𝔠`. -/
theorem comfortCompactHomogeneousCellularityAboveContinuum :
    TopologicalGroups.ComfortCompactHomogeneousCellularityAboveContinuum := by
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  exact ⟨X, hT, hC, hT2, hHom, hcel ▸ Order.lt_succ Cardinal.continuum.{0}⟩

/-- **Resolution of `TBE-OP-0291` (disproved in ZFC):**
There is no cardinal upper bound on the cellularity of compact Hausdorff homogeneous spaces. -/
theorem not_vanMillHomogeneousCompactCellularityBound :
    ¬ CompactaAndHomogeneity.VanMillHomogeneousCompactCellularityBound := by
  rintro ⟨μ, hμ⟩
  let κ : Cardinal.{0} := max ℵ₀ (Order.succ μ)
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  obtain ⟨X, hT, hC, hT2, hHom, _, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  have hle : topCellularity X ≤ μ :=
    hμ X hC hT2 hHom
  rw [hcel] at hle
  exact not_lt_of_ge hle ((Order.lt_succ μ).trans_le (le_max_right _ _))

/-- **Resolution of `TBE-OP-1014` (proved in ZFC):**
There exists a strongly 2-homogeneous compact Hausdorff space of cellularity strictly greater
than `𝔠`. -/
theorem pearlH32TwoHomogeneousCompactCellularityGtC :
    PearlTopologyProceedings1.PearlH32TwoHomogeneousCompactCellularityGtC := by
  let κ : Cardinal.{0} := Order.succ Cardinal.continuum.{0}
  have hκ : ℵ₀ ≤ κ :=
    (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  obtain ⟨X, hT, hC, hT2, _, h2Hom, hcel, _⟩ := exists_homogeneous_compact_cellularity κ hκ
  exact ⟨X, hT, hC, hT2, h2Hom, hcel ▸ Order.lt_succ Cardinal.continuum.{0}⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousCellularity
