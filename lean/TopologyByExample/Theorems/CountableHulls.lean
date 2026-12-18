/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Strongly KC spaces and countable tightness

Closing a set under the closures of its countable subsets gives a set whose
intersection with any countably compact subspace is countably compact.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The union of closures of countable subsets meets each countably compact set in a closed set. -/
theorem isClosed_countableHull_inter [StronglyKCSpace X] (A : Set X)
    {K : Set X} (hk : IsCountablyCompact K) :
    IsClosed ({x | ∃ C ⊆ A, C.Countable ∧ x ∈ closure C} ∩ K) := by
  apply StronglyKCSpace.out
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  obtain ⟨x, hx, hc⟩ := hk.seq_clusterPt u (hu.mono fun _ h ↦ h.2)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hu
  choose C hsub hcount hcl using fun i : Ici N ↦ (hN i i.property).1
  refine ⟨x, ⟨⟨⋃ i, C i, iUnion_subset hsub, countable_iUnion hcount, ?_⟩, hx⟩, hc⟩
  refine closure_minimal ?_ isClosed_closure (mapClusterPt_atTop_iff_forall_mem_closure.mp hc N)
  rintro _ ⟨i, hi, rfl⟩
  exact closure_mono (subset_iUnion C ⟨i, hi⟩) (hcl ⟨i, hi⟩)

/-- Countably compact strongly KC spaces have countable tightness. -/
theorem countablyTight_of_countablyCompact_stronglyKC
    [CountablyCompactSpace X] [StronglyKCSpace X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have h := isClosed_countableHull_inter A CountablyCompactSpace.isCountablyCompact_univ
  rw [inter_univ] at h
  refine closure_minimal ?_ h hx
  intro y hy
  exact ⟨{y}, singleton_subset_iff.mpr hy,
    countable_singleton _, subset_closure rfl⟩

/-- Compactly coherent strongly KC spaces have countable tightness. -/
theorem countablyTight_of_compactlyCoherent_stronglyKC
    [CompactlyCoherentSpace X] [StronglyKCSpace X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  have h : IsClosed {x | ∃ C ⊆ A, C.Countable ∧ x ∈ closure C} := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K hk
    rw [← Subtype.preimage_coe_inter_self]
    exact (isClosed_countableHull_inter A hk.isCountablyCompact).preimage_val
  refine closure_minimal ?_ h hx
  intro y hy
  exact ⟨{y}, singleton_subset_iff.mpr hy,
    countable_singleton _, subset_closure rfl⟩

end TopologyByExample
