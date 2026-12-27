/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.UnitaryLog
import Mathlib.Tactic.Linarith

/-!
# A bounded traceless logarithm for special unitaries

Principal logarithms in turns have absolute value at most one.
Determinant one makes their sum an integer. Subtracting this sum
in one chosen coordinate gives sum zero with the same phases and a
uniform bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem correct_sum [Nonempty ι] (d : ι → ℝ) (hd : ∀ i, |d i| ≤ 1)
    (he : Complex.exp (period * ((∑ i, d i : ℝ) : ℂ)) = 1) :
    ∃ a : ι → ℝ, (∑ i, a i = 0) ∧ (∀ i, |a i| ≤ Fintype.card ι + (1 : ℝ)) ∧
      ∀ i, Complex.exp (period * (a i : ℂ)) = Complex.exp (period * (d i : ℂ)) := by
  classical
  obtain ⟨j⟩ := ‹Nonempty ι›
  let s := ∑ i, d i
  have hs : |s| ≤ (Fintype.card ι : ℝ) := by
    calc
      _ ≤ ∑ i, |d i| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _ : ι, (1 : ℝ) := Finset.sum_le_sum fun i _ ↦ hd i
      _ = _ := by simp
  refine ⟨fun i ↦ d i - if i = j then s else 0,?_, fun i ↦ ?_, fun i ↦ ?_⟩
  · simp [Finset.sum_sub_distrib, s]
  · have hb : |if i = j then s else 0| ≤ (Fintype.card ι : ℝ) := by
      split
      · exact hs
      · rw [abs_zero]
        positivity
    exact (abs_sub _ _).trans ((add_le_add (hd i) hb).trans_eq (add_comm _ _))
  · dsimp only
    split
    · rw [Complex.ofReal_sub, mul_sub, Complex.exp_sub, show Complex.exp (period * s) = 1 from he,
        div_one]
    · rw [sub_zero]

theorem special_log [Nonempty ι] (U : specialUnitaryGroup ι ℂ) :
    ∃ (P : unitaryGroup ι ℂ) (a : ι → ℝ),
      U.val = rotation (byUnitary P (realDiag a)) ∧ (∑ i, a i = 0) ∧
      ∀ i, |a i| ≤ Fintype.card ι + (1 : ℝ) := by
  obtain ⟨hu, ht⟩ := Matrix.mem_specialUnitaryGroup_iff.mp U.property
  obtain ⟨P, d, h, hd, _⟩ := unitary_turns ⟨U.val, hu⟩
  change U.val = rotation (byUnitary P (realDiag d)) at h
  rw [h, rotation_det (byUnitary_hermitian P (realDiag_herm d)), byUnitary_trace,
    realDiag_trace] at ht
  obtain ⟨a, ha, hb, he⟩ := correct_sum d hd ht
  refine ⟨P, a,?_, ha, hb⟩
  rw [h, rotation_byUnitary, rotation_byUnitary, realDiag, realDiag,
    rotation_diagonal, rotation_diagonal, funext he]

end TopologyByExample.MaltsevCompact.Lie
