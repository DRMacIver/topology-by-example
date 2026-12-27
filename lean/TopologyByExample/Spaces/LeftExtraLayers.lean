/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraLayer

/-!
# Disjoint sets whose ordinary open supersets have common points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

/-- Arbitrarily long disjoint families supported by one set with
right gaps. Every choice of ordinary open neighbourhoods of the
members has a common point on the support. -/
theorem layers (n : ℕ) : ∃ (A : Set ℝ) (W : Fin n → Set ℝ),
    RightGaps A ∧ (∀ i, W i ⊆ A) ∧ Pairwise (fun i j ↦ Disjoint (W i) (W j)) ∧
    ∀ U : Fin n → Set ℝ, (∀ i, IsOpen (U i)) → (∀ i, W i ⊆ U i) →
      ∃ x ∈ A, ∀ i, x ∈ U i := by
  induction n with
  | zero =>
    exact ⟨{0}, Fin.elim0, RightGaps.singleton _, (fun i ↦ Fin.elim0 i), fun i ↦ Fin.elim0 i,
      fun _ _ _ ↦ ⟨0, rfl, fun i ↦ Fin.elim0 i⟩⟩
  | succ n ih =>
    obtain ⟨A, W, ha, hw, hd, h⟩ := ih
    obtain ⟨B, hb, hab, hc⟩ := ha.next_layer
    let W' : Fin (n + 1) → Set ℝ := Fin.cons B W
    have hz : W' 0 = B := rfl
    have hs (i : Fin n) : W' i.succ = W i := Fin.cons_succ _ _ _
    refine ⟨A ∪ B, W', ha.union hb, ?_, ?_, ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => rw [hz]; exact subset_union_right
      | succ i => rw [hs]; exact (hw i).trans subset_union_left
    · intro i j hij
      cases i using Fin.cases <;> cases j using Fin.cases
      · exact (hij rfl).elim
      · rw [hz, hs]; exact hab.symm.mono_right (hw _)
      · rw [hs, hz]; exact hab.mono_left (hw _)
      · rw [hs, hs]; exact hd (fun e ↦ hij (congrArg Fin.succ e))
    intro U ho hu
    obtain ⟨x, hx, hx'⟩ := h (fun i ↦ U i.succ) (fun _ ↦ ho _) (fun i ↦ hs i ▸ hu i.succ)
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hc hx) _
      (isOpen_iInter_of_finite fun i : Fin n ↦ ho i.succ) (mem_iInter.mpr hx')
    refine ⟨y, Or.inr hy', ?_⟩
    intro i
    cases i using Fin.cases with
    | zero => exact hu 0 (hz.symm ▸ hy')
    | succ i => exact mem_iInter.mp hy i

end TopologyByExample.LeftDeletion.Line
