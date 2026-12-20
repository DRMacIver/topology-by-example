/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Spaces.IntegerGroup
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers

/-!
# Failure of radiality for a product with a nested group

The issue 46 report suggests combining a convergent sequence with a nested P-group.
Take the lexicographic integer group already in the library. Its initial-segment
cylinders are nested, and its failure of countable tightness obstructs radiality
in the product with the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.NestedIntegerProduct

open IntegerGroup ArhangelskiiTkachenkoGroups1 CompactHausdorff

private theorem nested : IsNestedGroup (Multiplicative Space) := by
  refine ⟨inferInstance, range (cylinder 0), ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl⟩
    refine ⟨isOpen_iff_mem_nhds.mpr ?_, fun _ _ ↦ rfl⟩
    intro y hy
    exact Filter.mem_of_superset (cylinder_mem_nhds y b)
      fun z hz i hi ↦ (hz i hi).trans (hy i hi)
  · intro U ho h
    obtain ⟨b, hb⟩ := exists_cylinder_subset (x := 0) (ho.mem_nhds h)
    exact ⟨_, mem_range_self b, hb⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    rcases le_total a b with hab | hba
    · exact Or.inr fun y hy i hi ↦ hy i (hi.trans hab)
    · exact Or.inl fun y hy i hi ↦ hy i (hi.trans hba)

/-- TBE-OP-3926. The product of the real line and the integer group fails radiality. -/
public theorem disproved : ¬ At473ProductRadialGroupAndNestedGroupRadial := by
  intro h
  have : RadialSpace (ℝ × Space) := h (Multiplicative ℝ) (Multiplicative Space)
    inferInstance inferInstance frechetUrysohn_radial nested (inferInstance : T2Space Space)
  have hn : ¬ CountablyTightSpace Space :=
    fun _ ↦ IntegerGroup.not_discreteTopology PSpace.discrete_of_countablyTight
  have hs : HasNontrivialConvergentSequence ℝ :=
    ⟨fun n : ℕ ↦ (n : ℝ)⁻¹, 0, inv_injective.comp Nat.cast_injective,
      tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop⟩
  exact product_not_radial_of_not_countablyTight_of_hasNontrivialConvergentSequence hn hs
    (radial_of_isEmbedding (Homeomorph.prodComm Space ℝ).isEmbedding)

end TopologyByExample.OpenProblems.Resolved.NestedIntegerProduct
