/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLargeGDelta

/-!
# Disjoint countable dense sets in a Cantor copy

Successive countable dense choices leave every open set
uncountable and hence available at the next step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

theorem layers (m : ℕ) :
    ∃ D : Fin m → Set Cantor, (∀ i, (D i).Countable) ∧ (∀ i, Dense (D i)) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  induction m with
  | zero => exact ⟨Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i,
    fun i ↦ Fin.elim0 i⟩
  | succ m ih =>
    obtain ⟨D, hc, hd, hp⟩ := ih
    let S := ⋃ i, D i
    have hS := countable_iUnion hc
    have h : Dense Sᶜ := by
      refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
      by_contra h
      exact CountableDeletion.uncountable_open (X := Cantor)
        (fun ⟨x, hx⟩ ↦ not_isOpen_singleton x hx) V hv hn
        (hS.mono (fun x hx ↦ by_contra fun he ↦ h ⟨x, hx, he⟩))
    obtain ⟨B, hb, hs, he⟩ := exists_countable_dense_subset Sᶜ
    have hB : Dense B := fun x ↦ closure_minimal he isClosed_closure (h x)
    have hdisj (i : Fin m) : Disjoint B (D i) :=
      disjoint_left.mpr fun x hx hxi ↦ hs hx (mem_iUnion.mpr ⟨i, hxi⟩)
    refine ⟨Fin.cons B D, ?_, ?_, ?_⟩
    · exact Fin.forall_fin_succ.mpr ⟨hb, fun i ↦ by simpa using hc i⟩
    · exact Fin.forall_fin_succ.mpr ⟨hB, fun i ↦ by simpa using hd i⟩
    intro i j hij
    cases i using Fin.cases <;> cases j using Fin.cases
    · exact (hij rfl).elim
    · simpa using hdisj _
    · simpa using (hdisj _).symm
    · simpa using hp (fun h ↦ hij (congrArg Fin.succ h))

end TopologyByExample.ThinDeletion
