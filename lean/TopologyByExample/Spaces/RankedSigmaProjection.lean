/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaAvoidance

/-!
# Selecting tests using a projection to the labels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A I : Type} (π : I → Label A)

/-- The inverse images of small sets of labels remain small. -/
def SmallFibres : Prop := ∀ M : Set (Label A), #M ≤ 𝔠 → #(π ⁻¹' M) ≤ 𝔠

/-- All coordinates in the same fibre are allowed to use the same avoidance test. -/
theorem project_avoid (T : Set (ℕ → I)) (ht : ∀ t ∈ T, ∀ i, Eligible (π (t i))) :
    ∃ C : Set (Label A), #C ≤ 𝔠 ∧ ∀ t ∈ T, (∀ i, π (t i) ∉ C) →
      ∀ S ∈ supports A, ∃ u ∈ T, range u ⊆ π ⁻¹' C ∧ ∀ i, π (u i) ∉ S := by
  let f (t : ℕ → I) := π ∘ t
  have h : ∀ t ∈ f '' T, ∀ i, Eligible (t i) := by
    rintro _ ⟨u, hu, rfl⟩
    exact ht u hu
  obtain ⟨C, hc, ha⟩ := avoidance _ h
  refine ⟨C, hc, fun t hT hmiss S hS ↦ ?_⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hsub, havoid⟩ := ha (f t) (mem_image_of_mem _ hT) hmiss S hS
  exact ⟨u, hu, range_subset_iff.mpr (fun i ↦ hsub (mem_range_self i)), havoid⟩

/-- One closure rule for all countable positive and negative tests in a small region. -/
theorem pair_hull (hs : SmallFibres π) (f : Set I → Set I → Set (Label A))
    (hf : ∀ P N, #(f P N) ≤ 𝔠) :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧
      ∀ P ∈ parts (π ⁻¹' M), ∀ N ∈ parts (π ⁻¹' M), f P N ⊆ M := by
  let g (K : Set (Label A)) := ⋃ P ∈ parts (π ⁻¹' K), ⋃ N ∈ parts (π ⁻¹' K), f P N
  have hg (K : Set (Label A)) (hk : K.Countable) : #(g K) ≤ 𝔠 := by
    have hr := parts_le (hs _ (countable_le hk))
    exact indexed_le hr fun _ _ ↦ indexed_le hr fun _ _ ↦ hf _ _
  obtain ⟨M, hm, h⟩ := closed_hull g hg
  refine ⟨M, hm, fun P hp N hn ↦ ?_⟩
  let K := π '' (P ∪ N)
  have hk : K ∈ parts M :=
    ⟨(hp.1.union hn.1).image _, image_subset_iff.mpr (union_subset hp.2 hn.2)⟩
  have ht : P ∪ N ⊆ π ⁻¹' K := fun _ h' ↦ mem_image_of_mem _ h'
  exact fun _ hx ↦ h K hk (mem_biUnion ⟨hp.1, subset_union_left.trans ht⟩
    (mem_biUnion ⟨hn.1, subset_union_right.trans ht⟩ hx))

end TopologyByExample.RankedSigma
