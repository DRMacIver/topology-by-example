/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTracePatches

/-!
# Lindelöfness of the analytic extension

A subspace is Lindelöf exactly when its intersection with each closed copy is Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem lindelof_of_intersections {A : Set (Space r)}
    (h : ∀ g : Motion, IsLindelof (A ∩ range (embed r g))) : IsLindelof A := by
  refine isLindelof_iff_countable_subcover.mpr fun {ι} W hw hs ↦ ?_
  obtain ⟨T, ht, G, hg, hc⟩ := cover_patches hw hs
  have hl := hg.isLindelof_biUnion fun g _ ↦ h g
  obtain ⟨S, hs, hS⟩ := hl.elim_countable_subcover W hw
    (iUnion₂_subset fun _ _ ↦ inter_subset_left.trans hs)
  refine ⟨T ∪ S, ht.union hs, fun x hx ↦ ?_⟩
  rcases hc hx with ha | hb
  · exact biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) ha
  obtain ⟨g, h, hm⟩ := mem_iUnion₂.mp hb
  exact biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl)
    (hS (mem_iUnion₂.mpr ⟨g, h, hx, hm⟩))

theorem lindelof_iff (hr : Continuous r) :
    LindelofSpace (Space r) ↔ LindelofSpace X := by
  refine ⟨fun _ ↦ (closed_embedding hr Motion.unit).LindelofSpace,
    fun _ ↦ ⟨lindelof_of_intersections fun g ↦ ?_⟩⟩
  rw [univ_inter]
  exact isLindelof_range (embed_continuous hr g)

theorem hl_iff (hr : Continuous r) :
    HereditarilyLindelofSpace (Space r) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    refine ⟨fun A _ ↦ (closed_embedding hr Motion.unit).isEmbedding.isLindelof_iff.mpr
      (HereditarilyLindelofSpace.isLindelof _)⟩
  intro h
  refine ⟨fun A _ ↦ lindelof_of_intersections fun g ↦ ?_⟩
  rw [← image_preimage_eq_inter_range]
  exact (HereditarilyLindelofSpace.isLindelof _).image (embed_continuous hr g)

end TopologyByExample.RankedTrace
