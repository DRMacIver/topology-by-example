/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RegularKernels

/-!
# Local connectedness of ccc P-spaces

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open neighbourhood of a point inside its regular kernel is connected.
In any proposed separation the side containing the point is dense in the kernel. -/
theorem locallyConnected_of_ccc_pSpace {X : Type*} [TopologicalSpace X] [PSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨O, hO, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨W, hw, hxw, hk⟩ := regular_kernel_of_ccc hccc x
  have hV := ho.inter hw
  have hv : x ∈ O ∩ W := ⟨hx, hxw⟩
  refine ⟨O ∩ W, inter_subset_left.trans hO, hV, hv, ⟨x, hv⟩,
    fun A B ha hb hc hA hB ↦ ?_⟩
  rcases hc hv with h | h
  · obtain ⟨y, hy, hyB⟩ := hB
    obtain ⟨z, ⟨hz, hzB⟩, hzA⟩ := mem_closure_iff.mp
      (interior_subset (hk _ ha h hy.2)) _ (hV.inter hb) ⟨hy, hyB⟩
    exact ⟨z, hz, hzA, hzB⟩
  · obtain ⟨y, hy, hyA⟩ := hA
    obtain ⟨z, ⟨hz, hzA⟩, hzB⟩ := mem_closure_iff.mp
      (interior_subset (hk _ hb h hy.2)) _ (hV.inter ha) ⟨hy, hyA⟩
    exact ⟨z, hz, hzA, hzB⟩

end TopologyByExample
