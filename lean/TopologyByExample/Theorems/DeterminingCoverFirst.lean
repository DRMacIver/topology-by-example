/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverLocal

/-!
# First countability from an A-space determining cover

In regular T₁ spaces with a point-countable determining cover by
first-countable subspaces, the A-space condition is equivalent to
first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

universe u

variable {X : Type u} [TopologicalSpace X]

theorem first_a [T1Space X] [FirstCountableTopology X] : ASpace X := by
  intro x A _ ha
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  choose y hy h using fun n ↦ mem_closure_iff_nhds.mp (ha n) _ (hu.mem n)
  refine ⟨fun n ↦ {y n}, fun n ↦ ⟨isClosed_singleton, singleton_subset_iff.mpr (h n).1⟩, ?_⟩
  intro hc
  have hm : x ∈ closure (⋃ n, {y n}) := by
    apply mem_closure_iff_nhds.mpr
    intro V hv
    obtain ⟨n, hn⟩ := hu.mem_iff.mp hv
    exact ⟨y n, hn (hy n), mem_iUnion.mpr ⟨n, rfl⟩⟩
  rw [hc.closure_eq] at hm
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact (h n).2 (Eq.symm hn)

namespace Cover

variable (c : Cover X) (h : ∀ P ∈ c.family, FirstCountableTopology P)

include h in
theorem finite_first {x : X} {F : Set (Set X)} (hf : F.Finite) (hs : F ⊆ c.star x) :
    (𝓝[⋃₀ F] x).IsCountablyGenerated := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    rw [sUnion_empty, nhdsWithin_empty]
    exact isCountablyGenerated_bot
  | @insert P S _ _ ih =>
    have hp := hs (mem_insert P S)
    have := h P hp.1
    have h1 : (𝓝[P] x).IsCountablyGenerated := by
      rw [← map_nhds_subtypeVal (⟨x, hp.2⟩ : P)]
      infer_instance
    have h2 := ih (subset_insert _ _ |>.trans hs)
    rw [sUnion_insert, nhdsWithin_union]
    infer_instance

include h in
theorem first (hl : ∀ x, c.Local x) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨F, hf, hs, hn⟩ := hl x
  exact (nhdsWithin_eq_nhds.mpr hn) ▸ c.finite_first h hf hs

include h in
theorem iff_first [RegularSpace X] [T1Space X] : ASpace X ↔ FirstCountableTopology X := by
  refine ⟨fun ha ↦ c.first h (c.local_of_a ha ?_), fun _ ↦ first_a⟩
  intro P hp
  have := h P hp
  exact IsGδ.singleton

end Cover

end TopologyByExample.DeterminingCover
