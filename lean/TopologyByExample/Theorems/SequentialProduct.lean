/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Sequentiality of products with a locally compact factor

A compact neighbourhood in a Hausdorff sequential space is sequentially compact.
Use such neighbourhoods to project sequentially closed sets to the other factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sequential_closed_subspace [SequentialSpace X] {K : Set X}
    (hK : IsClosed K) : SequentialSpace K := by
  refine ⟨fun A hA ↦ ?_⟩
  have hc : IsClosed (Subtype.val '' A) := by
    refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
    choose v hv he using hu
    have hx : x ∈ K := hK.mem_of_tendsto ht (Eventually.of_forall fun n ↦
      he n ▸ (v n).property)
    have hvx : Tendsto v atTop (𝓝 (⟨x, hx⟩ : K)) := by
      rw [IsInducing.subtypeVal.tendsto_nhds_iff, show Subtype.val ∘ v = u from funext he]
      exact ht
    exact ⟨_, hA hv hvx, rfl⟩
  rw [← Subtype.val_injective.preimage_image A]
  exact hc.preimage continuous_subtypeVal

/-- Sequentiality of a product when its first factor is locally compact Hausdorff. -/
theorem sequential_prod_locallyCompact_left [SequentialSpace X] [LocallyCompactSpace X]
    [T2Space X] [SequentialSpace Y] : SequentialSpace (X × Y) := by
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  rintro ⟨x, y⟩ hx
  have hc : IsClosed {z : X | (z, y) ∈ A} := by
    refine IsSeqClosed.isClosed fun u z hu ht ↦ ?_
    exact hA hu (ht.prodMk_nhds tendsto_const_nhds)
  obtain ⟨K, hK, hxK, hd⟩ := exists_compact_subset hc.isOpen_compl (x := x) hx
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : SequentialSpace K := sequential_closed_subspace hK.isClosed
  let B := {w : Y | ∃ z : K, (z.val, w) ∈ A}
  have hb : IsClosed B := by
    refine IsSeqClosed.isClosed fun u w hu ht ↦ ?_
    choose v hv using hu
    obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq v
    exact ⟨z, hA (fun n ↦ hv (φ n))
      ((continuous_subtypeVal.continuousAt.tendsto.comp hz).prodMk_nhds
        (ht.comp hφ.tendsto_atTop))⟩
  have hy : y ∈ Bᶜ := fun ⟨z, hz⟩ ↦ hd z.property hz
  refine mem_of_superset (prod_mem_nhds (mem_interior_iff_mem_nhds.mp hxK)
    (hb.isOpen_compl.mem_nhds hy)) ?_
  exact fun p hp ha ↦ hp.2 ⟨⟨p.1, hp.1⟩, ha⟩

/-- Sequentiality of a product when its second factor is locally compact Hausdorff. -/
theorem sequential_prod_locallyCompact_right [SequentialSpace X] [SequentialSpace Y]
    [LocallyCompactSpace Y] [T2Space Y] : SequentialSpace (X × Y) :=
  (Homeomorph.sequentialSpace_iff (Homeomorph.prodComm X Y)).2 sequential_prod_locallyCompact_left

end TopologyByExample
