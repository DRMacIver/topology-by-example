/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Base

/-!
# Splitting an ordinal sequence on cofinal tests

For each of at most ℵ₁ cofinal tests, choose a point of the test above all previously
reserved successors. The set of successors is cofinal and misses all of the chosen points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PengWuPowers

open Cardinal Order

private theorem split_sequence (A : OmegaOne → Set OmegaOne) :
    ∃ P : Set OmegaOne, ¬BddAbove P ∧ ∀ i, ¬BddAbove (A i) → ∃ x ∈ A i, x ∉ P := by
  have step (i γ) : ∃ x : OmegaOne, γ < x ∧ (¬BddAbove (A i) → x ∈ A i) := by
    by_cases hi : BddAbove (A i)
    · exact ⟨succ γ, lt_succ _, fun h ↦ (h hi).elim⟩
    obtain ⟨x, hx, hγ⟩ := not_bddAbove_iff.mp hi γ
    exact ⟨x, hγ, fun _ ↦ hx⟩
  choose q hq hm using step
  let f : OmegaOne → OmegaOne := wellFounded_lt.fix fun i rec ↦
    q i (max i (sSup {x | ∃ j, ∃ h : j < i, x = succ (rec j h)}))
  let S (i : OmegaOne) : Set OmegaOne := {x | ∃ j, ∃ _ : j < i, x = succ (f j)}
  have he (i : OmegaOne) : f i = q i (max i (sSup (S i))) := WellFounded.fix_eq _ _ _
  have hg (i : OmegaOne) : max i (sSup (S i)) < f i := (hq _ _).trans_eq (he i).symm
  have hlt (i j : OmegaOne) (h : i < j) : succ (f i) < f j := by
    have hb : BddAbove (S j) := by
      apply OmegaOne.bddAbove_of_countable
      refine ((OmegaOne.countable_Iio j).image (succ ∘ f)).mono ?_
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨k, hk, rfl⟩
    exact (le_csSup hb (show succ (f i) ∈ S j from ⟨i, h, rfl⟩)).trans_lt
      ((le_max_right _ _).trans_lt (hg j))
  refine ⟨range (succ ∘ f), ?_, fun i hi ↦ ⟨f i, ?_, ?_⟩⟩
  · refine not_bddAbove_iff.mpr fun i ↦ ⟨_, mem_range_self i, ?_⟩
    exact ((le_max_left _ _).trans_lt (hg i)).trans (lt_succ _)
  · rw [he i]
    exact hm _ _ hi
  · rintro ⟨j, hj⟩
    change succ (f j) = f i at hj
    rcases lt_trichotomy j i with h | rfl | h
    · exact (hlt _ _ h).ne hj
    · exact (lt_succ _).ne hj.symm
    · exact ((lt_succ _).trans ((hlt _ _ h).trans (lt_succ _))).ne hj.symm

theorem split_tests (A : OmegaOne → ℕ → Set OmegaOne) :
    ∃ P : Set OmegaOne, ¬BddAbove P ∧ ∀ γ m, ¬BddAbove (A γ m) → ∃ x ∈ A γ m, x ∉ P := by
  have h : #(OmegaOne × ℕ) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_eq_aleph0]
    exact mul_le_of_le (aleph0_le_aleph 1) le_rfl (aleph0_le_aleph _)
  obtain ⟨e⟩ := h
  let S := Function.extend e (Function.uncurry A) (fun _ ↦ ∅)
  obtain ⟨P, hp, hs⟩ := split_sequence S
  refine ⟨P, hp, fun γ m ↦ ?_⟩
  have he : S (e (γ, m)) = A γ m := e.injective.extend_apply _ _ _
  rw [← he]
  exact hs _

end TopologyByExample.PengWuPowers
