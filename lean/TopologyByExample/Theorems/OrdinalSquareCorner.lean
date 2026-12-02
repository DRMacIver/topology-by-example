/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightConstructions
public import TopologyByExample.Theorems.ThinFibreSurjection
public import TopologyByExample.Spaces.DeletedOrdinalFunctions

/-!
# A nowhere dense P-set over the ordinal square's corner

The compact ordinal square has weight at most continuum and a nonisolated
P-point at its top corner. Under CH it is a continuous image of the remainder
with nowhere dense corner fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.DeletedOrdinalSquare

/-- The closed first uncountable ordinal is zero-dimensional. -/
instance : ZeroDimensionalSpace (WithTop OmegaOne) :=
  (Homeomorph.zeroDimensionalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mp inferInstance

/-- The top ordinal is a P-point: countably many tail bounds have a countable supremum. -/
theorem isPPoint_top : SpecialPoints.IsPPoint (⊤ : WithTop OmegaOne) := by
  refine ⟨fun S hSc hSn ↦ ?_⟩
  let := hSc.to_subtype
  have hn (U : S) : ∃ a : OmegaOne, Ioi (a : WithTop OmegaOne) ⊆ U.val := by
    obtain ⟨a, ha, hU⟩ := nhds_top_basis.mem_iff.mp (hSn U.val U.property)
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp ha.ne
    exact ⟨a, hU⟩
  choose a ha using hn
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  apply mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top b))
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  exact ha ⟨U, hU⟩ ((WithTop.coe_le_coe.mpr (hb (mem_range_self (⟨U, hU⟩ : S)))).trans_lt hx)

/-- The product corner is a P-point. -/
theorem isPPoint_corner : SpecialPoints.IsPPoint ((⊤, ⊤) : Compactification) := by
  let : CountableInterFilter (𝓝 (⊤ : WithTop OmegaOne)) := isPPoint_top
  change CountableInterFilter (𝓝 ((⊤, ⊤) : Compactification))
  rw [nhds_prod_eq, Filter.prod_eq_inf]
  infer_instance

/-- The corner is not isolated, since it is in the closure of the deleted square. -/
theorem corner_singleton_not_mem_nhds :
    ({((⊤, ⊤) : Compactification)} : Set Compactification) ∉ 𝓝 (⊤, ⊤) := by
  intro hn
  obtain ⟨x, hx, y, hy⟩ := mem_closure_iff_nhds.mp corner_mem_closure _ hn
  exact y.property (hy.trans hx)

/-- The compact ordinal square has weight at most continuum, without CH. -/
theorem weightAtMost_compactification : ClopenPatterns.WeightAtMost Compactification continuum := by
  have hc : #(WithTop OmegaOne) ≤ continuum := by
    change #(Option OmegaOne) ≤ continuum
    rw [mk_option, OrdinalCardinalities.omegaOne,
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
    exact aleph_one_le_continuum
  have hw := ClopenPatterns.WeightAtMost.order aleph0_le_continuum hc
  exact hw.prod aleph0_le_continuum hw

/-- Under CH the ordinal square is a remainder image with nowhere dense corner fibre. -/
theorem exists_surjection_thin_corner (hCH : continuum.{0} = aleph 1) :
    ∃ f : StoneCechRemainder → Compactification, Continuous f ∧ Function.Surjective f ∧
      _root_.interior (f ⁻¹' {((⊤, ⊤) : Compactification)}) = ∅ :=
  StoneCechRemainder.exists_surjection_thin_fibre_of_ch hCH weightAtMost_compactification
    isPPoint_corner corner_singleton_not_mem_nhds

end TopologyByExample.DeletedOrdinalSquare
