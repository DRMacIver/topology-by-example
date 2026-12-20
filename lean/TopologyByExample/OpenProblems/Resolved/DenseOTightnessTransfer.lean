/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Countable o-tightness in dense subspaces

As observed in issue 46, lift the open sets to the ambient space and select
countably many there. Density ensures that restricting the chosen open sets
to the subspace preserves the required closure membership.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DenseOTightnessTransfer

/-- Countable o-tightness passes along dense embeddings. -/
theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (he : IsEmbedding f) (hd : DenseRange f)
    (ht : RecentProgress2.HasCountableOTightness Y) :
    RecentProgress2.HasCountableOTightness X := by
  intro U ho x hx
  let W := {V : Set Y | IsOpen V ∧ f ⁻¹' V ∈ U}
  have hs : f '' ⋃₀ U ⊆ ⋃₀ W := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨u, hu, hzu⟩ := mem_sUnion.mp hz
    obtain ⟨v, hv, heq⟩ := he.isInducing.isOpen_iff.mp (ho u hu)
    exact mem_sUnion.mpr ⟨v, ⟨hv, heq.symm ▸ hu⟩, (show z ∈ f ⁻¹' v by rwa [heq])⟩
  rw [he.closure_eq_preimage_closure_image] at hx
  obtain ⟨V, hv, hc, hfx⟩ := ht W (fun _ h ↦ h.1) (f x) (closure_mono hs hx)
  refine ⟨Set.preimage f '' V, ?_, hc.image _, ?_⟩
  · rintro _ ⟨v, h, rfl⟩
    exact (hv h).2
  rw [he.closure_eq_preimage_closure_image]
  apply closure_minimal _ isClosed_closure hfx
  intro y hy
  obtain ⟨v, h, hyv⟩ := mem_sUnion.mp hy
  exact closure_mono (image_mono (subset_sUnion_of_mem (mem_image_of_mem _ h)))
    (hd.subset_closure_image_preimage_of_isOpen (hv h).1 hyv)

/-- TBE-OP-4427 follows by the dense subgroup inclusion. -/
theorem proved : RecentProgress2.ArhangelskiiDenseSubgroupCountableOTightnessGroup := by
  intro G _ _ H _ _ ht hd
  apply transfer (f := (Subtype.val : H → G)) IsEmbedding.subtypeVal _ ht
  change Dense (range (Subtype.val : H → G))
  simpa using hd

end TopologyByExample.OpenProblems.Resolved.DenseOTightnessTransfer
