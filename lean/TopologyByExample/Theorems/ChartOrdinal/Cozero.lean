/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Images
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroMore

/-!
# Cozero sets in spaces with countable clopen neighbourhoods of countable sets

Under the intersection condition on uncountable closed sets, the
cozero sets are exactly the open sets that are countable or cocountable.
Taking the exterior preserves this description.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NormalSpace X]

private theorem countable_open {U : Set X} (hu : IsOpen U) (hc : U.Countable) :
    IsCozero U := by
  obtain ⟨V, hv, hs, ht⟩ := CozeroMore.cover hc hu Subset.rfl
  exact Subset.antisymm hs ht ▸ hv

variable [Uncountable X] (h : ClosedIntersection X)
  (cover : ∀ A : Set X, A.Countable → ∃ K : Set X, K.Countable ∧ IsClopen K ∧ A ⊆ K)

include h cover

/-- The cozero sets are precisely the open sets that are countable
or cocountable. -/
theorem ClosedIntersection.cozero_iff {U : Set X} :
    IsCozero U ↔ IsOpen U ∧ (U.Countable ∨ Uᶜ.Countable) := by
  constructor
  · intro hu
    refine ⟨hu.isOpen, ?_⟩
    obtain ⟨f, rfl⟩ := cozero_repr hu
    obtain ⟨y,hy⟩ := h.constant f.continuous
    rcases eq_or_ne y 0 with rfl | hne
    · exact Or.inl hy
    refine Or.inr (hy.mono ?_)
    exact fun x hx he ↦ hx (he.trans_ne hne)
  rintro ⟨hu,hc|hc⟩
  · exact countable_open hu hc
  obtain ⟨K, hk, ho, hs⟩ := cover _ hc
  have he : U = Kᶜ ∪ (U ∩ K) := by
    ext x
    by_cases hm : x ∈ K
    · simp [hm]
    have hx : x ∈ U := by_contra fun h ↦ hm (hs h)
    simp [hx,hm]
  have hi : IsCozero Kᶜ := by
    unfold IsCozero
    rw [compl_compl]
    exact clopen_zero ho
  exact he.symm ▸ CozeroMore.union hi
    (countable_open (hu.inter ho.isOpen) (hk.mono inter_subset_right))

/-- The full exterior of each cozero set is cozero. -/
theorem ClosedIntersection.exterior {U : Set X} (hu : IsCozero U) :
    IsCozero (closure U)ᶜ := by
  rw [h.cozero_iff cover, compl_compl]
  refine ⟨isClosed_closure.isOpen_compl, ?_⟩
  rcases ((h.cozero_iff cover).mp hu).2 with hc | hc
  · obtain ⟨K,hk,hc',hs⟩ := cover _ hc
    exact Or.inr (hk.mono (closure_minimal hs hc'.isClosed))
  exact Or.inl (hc.mono (compl_subset_compl.mpr subset_closure))

/-- Cozero complementation follows by taking exteriors. -/
theorem ClosedIntersection.cozero : CozeroComplementedSpace X := by
  constructor
  intro U hu
  refine ⟨_, h.exterior cover hu, disjoint_compl_right.mono_left subset_closure, ?_⟩
  intro x
  rw [closure_union]
  exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

end TopologyByExample.ChartOrdinal
