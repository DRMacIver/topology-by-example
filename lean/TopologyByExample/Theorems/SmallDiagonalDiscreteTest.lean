/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import Mathlib.Topology.DiscreteSubset

/-!
# Closed discrete subsets and small diagonals

Restrict one coordinate of an uncountable set of pairs to an
uncountable closed discrete set, then choose one pair per point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem select_closed {S : Set (X × X)} {f : X × X → X}
    (hf : Continuous f) {D : Set X} (hs : D ⊆ f '' S)
    (hd : IsDiscrete D) (hc : IsClosed D) (hu : ¬ D.Countable) :
    ∃ T ⊆ S, ¬ T.Countable ∧ IsClosed T := by
  obtain ⟨T, ht, hi, he⟩ := (show SurjOn f S D from hs).exists_subset_injOn_image_eq
  refine ⟨T, ht, fun h ↦ hu (he ▸ h.image f), isClosed_of_closure_subset ?_⟩
  intro z hz
  have hT : T ⊆ f ⁻¹' D := image_subset_iff.mp he.subset
  have hD : f z ∈ D := closure_minimal hT (hc.preimage hf) hz
  obtain ⟨U, ho, heq⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ hD
  obtain ⟨p, hp, hpz⟩ := he.symm.subset hD
  have hzU : f z ∈ U := (heq.symm.subset (mem_singleton _)).1
  by_contra hn
  have hne : z ≠ p := fun h ↦ hn (h.symm ▸ hp)
  obtain ⟨q, ⟨hq, hne⟩, hqT⟩ := mem_closure_iff.mp hz _
    ((ho.preimage hf).sdiff isClosed_singleton) ⟨hzU, hne⟩
  exact hne (hi hqT hp ((mem_singleton_iff.mp (heq.subset ⟨hq, hT hqT⟩)).trans hpz.symm))

/-- In a T₁ space it suffices that every uncountable set contains an
uncountable subset closed and discrete in the ambient space. -/
theorem of_closedDiscrete (h : ∀ S : Set X, ¬ S.Countable →
    ∃ D ⊆ S, IsDiscrete D ∧ IsClosed D ∧ ¬ D.Countable) : SmallDiagonal X := by
  intro S hu hs
  have aux : ∃ f : X × X → X, Continuous f ∧ ¬ (f '' S).Countable := by
    by_cases hc : (Prod.fst '' S).Countable
    · refine ⟨Prod.snd, continuous_snd, fun hh ↦ hu ((hc.prod hh).mono fun p hp ↦ ?_)⟩
      exact ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩
    exact ⟨Prod.fst, continuous_fst, hc⟩
  obtain ⟨f, hf, he⟩ := aux
  obtain ⟨D, hd, hdis, hc, hu⟩ := h _ he
  obtain ⟨T, ht, hT, hcl⟩ := select_closed hf hd hdis hc hu
  exact ⟨T, ht, hT, fun p hp ↦ hs p (ht (hcl.closure_eq.subset hp))⟩

end TopologyByExample.SmallDiagonal
