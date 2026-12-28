/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Active
import Mathlib.Tactic.Linarith

/-!
# Inverse diagonal bounds by test vectors

A nonnegative test vector supported on the active set gives a lower
bound for an inverse diagonal entry. The bound is monotone under
enlargement of the active set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

variable [DecidableEq I]

/-- A lower bound for an inverse diagonal entry, with a test vector. -/
def Bound (s : Finset I) (i : I) (t : ℝ) : Prop :=
  ∃ x : I → ℝ, 0 ≤ x ∧ (∀ j ∉ s, x j = 0) ∧ D.C *ᵥ x ≤ Pi.single i 1 ∧ t ≤ x i

variable {D} {s u : Finset I} {i : I} {t : ℝ}

theorem Bound.mono (h : D.Bound s i t) (hs : s ⊆ u) : D.Bound u i t := by
  obtain ⟨x, hx, hz, he, ht⟩ := h
  exact ⟨x, hx, fun j hj ↦ hz j (mt (@hs j) hj), he, ht⟩

theorem Bound.lower (h : D.Bound s i t) :
    t ≤ (D.active s)⁻¹ i i := by
  obtain ⟨x, _, hz, he, ht'⟩ := h
  have ha : D.active s *ᵥ x ≤ Pi.single i 1 := by
    intro j
    by_cases hj : j ∈ s
    · rw [D.active_in hj]
      exact he j
    · rw [D.active_out hj, hz j hj, Pi.single_apply]
      split <;> norm_num
  have hb : x ≤ (D.active s)⁻¹ *ᵥ Pi.single i 1 := by
    apply D.active_le
    rw [mulVec_mulVec, mul_nonsing_inv _ (D.active_unit _), one_mulVec]
    exact ha
  rw [mulVec_single_one] at hb
  exact ht'.trans (hb i)

theorem Bound.det (h : D.Bound (insert i s) i t) (hi : i ∉ s) :
    |(D.active (insert i s)).det| * t ≤ |(D.active s).det| := by
  have h₁ := h.lower
  rw [← D.insert_det hi, abs_mul]
  exact mul_le_mul_of_nonneg_left (h₁.trans (le_abs_self _)) (abs_nonneg _)

theorem half (D : Diagram I) (hi : i ∈ s) : D.Bound s i (1 / 2) := by
  refine ⟨(1 / 2 : ℝ) • Pi.single i 1,?_,?_,?_,?_⟩
  · intro j
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply, Pi.zero_apply]
    split <;> norm_num
  · intro j hj
    have hn : j ≠ i := fun e ↦ hj (e.symm ▸ hi)
    simp [hn]
  · rw [mulVec_smul, mulVec_single_one]
    intro j
    simp only [Pi.smul_apply, smul_eq_mul, col_apply, Pi.single_apply]
    split
    · subst j
      rw [D.diag]
      norm_num
    · next h => exact mul_nonpos_of_nonneg_of_nonpos (by norm_num) (D.off _ _ h)
  · simp

theorem determinant_bound (D : Diagram I) (s : Finset I) :
    |(D.active s).det| ≤ 2 ^ s.card := by
  induction s using Finset.induction_on with
  | empty => simp [D.active_empty]
  | @insert i s hi ih =>
    rw [Finset.card_insert_of_notMem hi, pow_succ]
    have h := (D.half (Finset.mem_insert_self i s)).det hi
    linarith

end TopologyByExample.MaltsevCompact.Diagram
