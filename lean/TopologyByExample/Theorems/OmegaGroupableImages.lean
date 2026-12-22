/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaGroupable

/-!
# Transporting groupable ω-covers

An ω-cover and a partition of it into finite groups pass from one space to another along an
injective map of their members, provided that each new member contains the inverse image of the
old one under a fixed function. We also record when inverse images form an ω-cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Groupable ω-covers pass along an injective map of their members to open proper sets which
contain the inverse images under a fixed function. -/
theorem OmegaGroupable.image {Y : Type*} [TopologicalSpace Y] {V : Set (Set X)}
    (hV : OmegaGroupable V) (φ : Set X → Set Y) (hi : InjOn φ V)
    (ho : ∀ u ∈ V, IsOpen (φ u) ∧ φ u ≠ univ) (r : Y → X)
    (hr : ∀ u ∈ V, r ⁻¹' u ⊆ φ u) : OmegaGroupable (φ '' V) := by
  classical
  obtain ⟨⟨hop, how⟩, B, hB, hd, hu, hl⟩ := hV
  have hs (n : ℕ) : B n ⊆ V := hu ▸ subset_iUnion B n
  have hf (s : Finset Y) : ∃ u ∈ V, (s : Set Y) ⊆ φ u := by
    obtain ⟨u, hu, h⟩ := how.finite_subset (s.image r)
    exact ⟨u, hu, fun y hy ↦ hr u hu (h (Finset.mem_image_of_mem r hy))⟩
  have hc : IsCover (φ '' V) := by
    refine ⟨hop.nonempty.image _, fun y ↦ ?_, ?_⟩
    · obtain ⟨u, hu, h⟩ := hf {y}
      exact ⟨_, mem_image_of_mem _ hu, h (by simp)⟩
    · rintro ⟨u, hu, h⟩
      exact (ho u hu).2 h
  refine ⟨⟨⟨hc, ?_⟩, ⟨hc, fun s ↦ ?_⟩⟩, fun n ↦ φ '' B n,
    fun n ↦ ⟨(hB n).1.image _, (hB n).2.image _⟩, fun i j hij ↦ ?_, ?_, fun s ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).1
  · obtain ⟨u, hu, h⟩ := hf s
    exact ⟨_, mem_image_of_mem _ hu, h⟩
  · refine disjoint_left.mpr ?_
    rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, he⟩
    exact disjoint_left.mp (hd hij) hu (hi (hs j hv) (hs i hu) he ▸ hv)
  · rw [← image_iUnion, hu]
  · filter_upwards [hl (s.image r)] with n ⟨u, hu, h⟩
    exact ⟨_, mem_image_of_mem _ hu,
      fun y hy ↦ hr u (hs n hu) (h (Finset.mem_image_of_mem r hy))⟩

/-- Pull an ω-cover back along a map whose inverse images of proper members are proper. -/
theorem omegaCovers_preimage {Y : Type*} [TopologicalSpace Y] {U : Set (Set X)}
    (hU : U ∈ omegaCovers X) {f : Y → X} (hf : Continuous f)
    (hn : ∀ u ∈ U, f ⁻¹' u ≠ univ) : (fun u ↦ f ⁻¹' u) '' U ∈ omegaCovers Y := by
  classical
  have hc : IsCover ((fun u ↦ f ⁻¹' u) '' U) := by
    refine ⟨hU.1.nonempty.image _, fun y ↦ ?_, ?_⟩
    · obtain ⟨u, hu, h⟩ := hU.1.covers (f y)
      exact ⟨_, mem_image_of_mem _ hu, h⟩
    · rintro ⟨u, hu, h⟩
      exact hn u hu h
  refine ⟨⟨hc, ?_⟩, ⟨hc, fun s ↦ ?_⟩⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.1.isOpen u hu).preimage hf
  · obtain ⟨u, hu, h⟩ := hU.2.finite_subset (s.image f)
    exact ⟨_, mem_image_of_mem _ hu, fun y hy ↦ h (Finset.mem_image_of_mem f hy)⟩

end TopologyByExample.SelectionPrinciples
