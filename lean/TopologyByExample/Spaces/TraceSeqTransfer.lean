/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqOrdinary

/-!
# Fréchet–Urysohn analytic extensions

Accumulation either occurs in a single closed copy or is witnessed by a sequence escaping
each individual copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem seq_alternative {A : Set (Space r)} {x : Space r} (hx : x ∈ closure A) :
    x ∈ seqClosure A ∨ ∃ g, x ∈ closure (A ∩ range (embed r g)) := by
  by_cases h : ∃ g, x ∈ closure (A ∩ range (embed r g))
  · exact .inr h
  left
  by_cases hh : x ∈ A
  · exact subset_seqClosure hh
  rcases (touching (out '' A) (out x)).finite_or_infinite with ht | ht
  · exact finite_escape hx (not_exists.mp h) ht
  have hn : out x ∉ out '' A := mt out.injective.mem_set_image.mp hh
  obtain ⟨f, hf, hp, he⟩ := infinite_escape hn ht
  exact seq_of_escape hf hp he

theorem frechet (hr : Continuous r) [FrechetUrysohnSpace X] :
    FrechetUrysohnSpace (Space r) := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases seq_alternative hx with h | ⟨g, hg⟩
  · exact h
  have he := closed_embedding hr g
  obtain ⟨y, rfl⟩ := closure_minimal inter_subset_right he.isClosed_range hg
  rw [← image_preimage_eq_inter_range] at hg
  have hy : y ∈ closure (embed r g ⁻¹' A) := by
    rw [he.isEmbedding.isInducing.closure_eq_preimage_closure_image]
    exact hg
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨embed r g ∘ f, hf, ((embed_continuous hr g).tendsto y).comp ht⟩

theorem frechet_iff (hr : Continuous r) :
    FrechetUrysohnSpace (Space r) ↔ FrechetUrysohnSpace X :=
  ⟨fun _ ↦ (closed_embedding hr Motion.unit).isEmbedding.isInducing.frechetUrysohnSpace,
    fun _ ↦ frechet hr⟩

end TopologyByExample.RankedTrace
