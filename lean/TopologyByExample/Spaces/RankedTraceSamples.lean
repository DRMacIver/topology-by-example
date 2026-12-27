/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEmbedding
public import TopologyByExample.Theorems.HereditaryCovering

/-!
# Countable samples on finitely many analytic copies

Hereditary separability of the original trace gives simultaneous samples on any finite set
of copies. The neighbourhoods requiring such a sample can be indexed by a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

omit [TopologicalSpace X] in
theorem mem_copy {x : Space r} {g : Motion} :
    out x ∈ g.copy ↔ x ∈ range (embed r g) := by
  rw [← place_range r]
  constructor
  · rintro ⟨y, hy⟩
    exact ⟨y, out.injective hy⟩
  rintro ⟨y, rfl⟩
  exact ⟨y, rfl⟩

theorem sample [HereditarilySeparableSpace X] (hr : Continuous r)
    (A : Set (Space r)) (B : Set ℝ) :
    ∃ T ⊆ A, T.Countable ∧
      ∀ G : Set Motion, G.Finite → out '' A ∩ B ⊆ ⋃ g ∈ G, g.copy →
        A ∩ out ⁻¹' B ⊆ closure T := by
  classical
  by_cases h : ∃ G : Set Motion, G.Finite ∧ out '' A ∩ B ⊆ ⋃ g ∈ G, g.copy
  · obtain ⟨G, hg, hs⟩ := h
    choose D hd hc ht using fun g : Motion ↦
      HereditarilySeparableSpace.exists_countable_subset_closure (embed r g ⁻¹' A)
    refine ⟨⋃ g ∈ G, embed r g '' D g, iUnion₂_subset fun g _ ↦ image_subset_iff.mpr (hd g),
      hg.countable.biUnion fun g _ ↦ (hc g).image _, fun _ _ _ x hx ↦ ?_⟩
    obtain ⟨g, hg⟩ := mem_iUnion.mp (hs ⟨mem_image_of_mem _ hx.1, hx.2⟩)
    obtain ⟨hm, hcopy⟩ := mem_iUnion.mp hg
    obtain ⟨y, rfl⟩ := mem_copy.mp (show out x ∈ g.copy from hcopy)
    exact closure_mono (subset_biUnion_of_mem hm)
      (image_closure_subset_closure_image (embed_continuous hr g)
        (mem_image_of_mem _ (ht g hx.1)))
  exact ⟨∅, empty_subset _, countable_empty, fun G hg hs ↦ (h ⟨G, hg, hs⟩).elim⟩

end TopologyByExample.RankedTrace
