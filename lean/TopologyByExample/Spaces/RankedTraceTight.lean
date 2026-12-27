/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceConsequences

/-!
# Countable tightness from the trace

If the original dense sample does not witness closure, finitely many traces suffice near
the point and at least one of them already witnesses closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem finite_alternative {A : Set (Space r)} {x : Space r} (hx : x ∈ closure A) :
    (∃ C ⊆ A, C.Countable ∧ x ∈ closure C) ∨
    ∃ g, x ∈ closure (A ∩ range (embed r g)) := by
  obtain ⟨D, hc, hd, ht⟩ := exists_countable_dense_subset (out '' A)
  by_cases h : x ∈ closure (out ⁻¹' D)
  · exact .inl ⟨_, (preimage_mono hd).trans (preimage_image_eq _ out.injective).le,
      hc.preimage out.injective, h⟩
  obtain ⟨U, hu, hx', E, he, -, hw⟩ := open_iff.mp isClosed_closure.isOpen_compl x h
  obtain ⟨G, hg, heg⟩ := he.cover
  have hcl : IsClosed (⋃ g ∈ G, g.copy) := hg.isClosed_biUnion fun g _ ↦ g.compact.isClosed
  have hsub : A ∩ out ⁻¹' U ⊆ ⋃ g ∈ G, closure (A ∩ range (embed r g)) := by
    intro y hy
    have hm : out y ∈ ⋃ g ∈ G, g.copy := by
      by_contra hn
      obtain ⟨z, ⟨hz, hz'⟩, hd⟩ := mem_closure_iff.mp (ht (mem_image_of_mem _ hy.1)) _
        (hu.sdiff hcl) ⟨hy.2, hn⟩
      exact hw (a := out.symm z) ⟨hz, mt (@heg z) hz'⟩ (subset_closure hd)
    obtain ⟨g, h, hk⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨g, h, subset_closure ⟨hy.1, mem_copy.mp hk⟩⟩
  have hmem : x ∈ closure (A ∩ out ⁻¹' U) := by
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (hv.inter (hu.preimage continuous_out)) ⟨hxv, hx'⟩
    exact ⟨y, hy.1, ha, hy.2⟩
  obtain ⟨g, -, ht⟩ := mem_iUnion₂.mp (closure_minimal hsub
    (hg.isClosed_biUnion fun _ _ ↦ isClosed_closure) hmem)
  exact .inr ⟨g, ht⟩

theorem tight [FirstCountableTopology X] (hr : Continuous r) :
    CountablyTightSpace (Space r) := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases finite_alternative hx with h | ⟨g, hg⟩
  · exact h
  have he := closed_embedding hr g
  obtain ⟨y, rfl⟩ := closure_minimal inter_subset_right he.isClosed_range hg
  rw [← image_preimage_eq_inter_range] at hg
  have hy : y ∈ closure (embed r g ⁻¹' A) := by
    rw [he.isEmbedding.isInducing.closure_eq_preimage_closure_image]
    exact hg
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨range (embed r g ∘ f), range_subset_iff.mpr hf, countable_range _,
    mem_closure_of_tendsto ((embed_continuous hr g).continuousAt.tendsto.comp ht)
      (Eventually.of_forall fun i ↦ mem_range_self i)⟩

end TopologyByExample.RankedTrace
