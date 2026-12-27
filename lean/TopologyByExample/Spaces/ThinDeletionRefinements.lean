/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore

/-!
# Refinements of order one on selected pieces

A closed discrete set needs one refinement. An open set in a
Gδ space needs a countable sequence of refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

variable {X : Type} [TopologicalSpace X] {U : Set (Set X)}
  (ho : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = univ)

include ho hc in
theorem order_one_deleted {D : Set X} (hd : ∀ A ⊆ D, IsClosed A) :
    ∃ R : Set (Set X), OpenRefinement U R ∧ ∀ x ∈ D, {V ∈ R | x ∈ V}.Subsingleton := by
  choose A ha hx using Refinements.member hc
  let W (x : X) := A x \ (D \ {x})
  refine ⟨range W, ⟨?_, ?_, ?_⟩, ?_⟩
  · exact forall_mem_range.mpr fun x ↦ (ho _ (ha x)).sdiff (hd _ sdiff_subset)
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, hx x, fun h ↦ h.2 rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, ha x, sdiff_subset⟩
  · rintro x hxd _ ⟨⟨a, rfl⟩, hxa⟩ _ ⟨⟨b, rfl⟩, hxb⟩
    have h (z : X) (hz : x ∈ W z) : x = z := by_contra fun hn ↦ hz.2 ⟨hxd, hn⟩
    exact congrArg W ((h _ hxa).symm.trans (h _ hxb))

include ho hc in
theorem order_one_open [GDeltaSpace X] {A : Set X} (ha : A ∈ U) :
    ∃ R : ℕ → Set (Set X), (∀ n, OpenRefinement U (R n)) ∧
      ∀ x ∈ A, ∃ n, {V ∈ R n | x ∈ V}.Subsingleton := by
  obtain ⟨G, hg, he⟩ := (GDeltaSpace.out (ho _ ha).isClosed_compl).eq_iInter_nat
  let R (n : ℕ) := insert A ((fun V ↦ V ∩ G n) '' U)
  refine ⟨R, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨V, hv, rfl⟩)
    · exact ho _ ha
    exact (ho _ hv).inter (hg n)
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ A
    · exact ⟨A, Or.inl rfl, hx⟩
    obtain ⟨V, hv, hxv⟩ := Refinements.member hc x
    exact ⟨_, Or.inr ⟨V, hv, rfl⟩, hxv, mem_iInter.mp (he.le hx) n⟩
  · rintro _ (rfl | ⟨V, hv, rfl⟩)
    · exact ⟨_, ha, Subset.rfl⟩
    exact ⟨_, hv, inter_subset_left⟩
  · intro x hx
    have h : ¬∀ n, x ∈ G n := fun H ↦ he.ge (mem_iInter.mpr H) hx
    obtain ⟨n, hn⟩ := not_forall.mp h
    have hA : ∀ V ∈ R n, x ∈ V → V = A := by
      rintro _ (rfl | ⟨V, -, rfl⟩) hv
      · rfl
      exact (hn hv.2).elim
    exact ⟨n, fun _ h _ k ↦ (hA _ h.1 h.2).trans (hA _ k.1 k.2).symm⟩

end TopologyByExample.ThinDeletion
