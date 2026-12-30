/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactProbePytkeev

/-!
# Pytkeev families in subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- A Pytkeev family for the image can be pulled back to the subspace. -/
theorem pytkeev_subtype [PytkeevSpace X] (S : Set X) : PytkeevSpace S := by
  constructor
  intro A x hx hn
  have hxa : x.val ∉ Subtype.val '' A := fun h ↦ hn
    (Subtype.val_injective.mem_set_image.mp h)
  obtain ⟨B, hb, hp⟩ := PytkeevSpace.out _ _ (closure_subtype.mp hx) hxa
  refine ⟨fun n ↦ Subtype.val ⁻¹' B n, ?_, ?_⟩
  · intro n
    refine ⟨fun _ hy ↦ Subtype.val_injective.mem_set_image.mp ((hb n).1 hy), ?_⟩
    intro hc
    have hi := hc.image Subtype.val
    rw [image_preimage_eq_of_subset ((hb n).1.trans (image_subset_range _ _))] at hi
    exact (hb n).2 hi
  intro U ho hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨n, hn⟩ := hp V hv hu
  exact ⟨n, preimage_mono hn⟩

/-- Every subspace of a countably tight compact Hausdorff space has
the Pytkeev property. -/
theorem pytkeev_compact_subtype [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    (S : Set X) : PytkeevSpace S :=
  have : PytkeevSpace X := PytkeevSpace.of_compactlyGenerated
  pytkeev_subtype S

end TopologyByExample.Independence
