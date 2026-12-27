/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionStaircase

/-!
# Reflection of the Cantor staircase and its compact trace

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

open CantorCofiniteArcs

/-- Reflection of the parameter reflects the value of the staircase. -/
theorem staircase_symmetry (x : ℝ) : cantorFun (1 - x) = 1 - cantorFun x := by
  let f (t : ℝ) := |cantorFun t + cantorFun (1 - t) - 1|
  obtain ⟨t, ht, he⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_isMaxOn
    (nonempty_Icc.mpr zero_le_one) (show ContinuousOn f _ from
      ((continuous_cantorFun.add (continuous_cantorFun.comp
        (continuous_const.sub continuous_id'))).sub continuous_const).abs.continuousOn)
  have half (u : ℝ) (h : u < 1 / 3) : f u = f (3 * u) / 2 := by
    dsimp [f]
    rw [cantorFun_of_le_third h.le, cantorFun_of_two_thirds_lt
      (show 2 / 3 < 1 - u by linarith), show 3 * (1 - u) - 2 = 1 - 3 * u by ring]
    rw [show cantorFun (3 * u) / 2 + (1 + cantorFun (1 - 3 * u)) / 2 - 1 =
      (cantorFun (3 * u) + cantorFun (1 - 3 * u) - 1) / 2 by ring, abs_div,
      abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  have h0 : f t ≤ 0 := by
    obtain ⟨hl, hr⟩ := ht
    by_cases h : t < 1 / 3
    · have ha : f (3 * t) ≤ f t := he (show 3 * t ∈ Icc (0 : ℝ) 1 from
        ⟨by linarith, by linarith⟩)
      linarith [half t h]
    by_cases k : 2 / 3 < t
    · have ha : f (3 * (1 - t)) ≤ f t := he (show 3 * (1 - t) ∈ Icc (0 : ℝ) 1 from
        ⟨by linarith, by linarith⟩)
      have heq : f (1 - t) = f t := by dsimp [f]; rw [sub_sub_cancel, add_comm]
      linarith [half (1 - t) (by linarith)]
    dsimp [f]
    rw [cantorFun_of_mem_Icc ⟨le_of_not_gt h, le_of_not_gt k⟩,
      cantorFun_of_mem_Icc (show 1 - t ∈ Icc (1 / 3 : ℝ) (2 / 3) from
        ⟨by linarith, by linarith⟩)]
    norm_num
  by_cases h : x ∈ Icc (0 : ℝ) 1
  · have he' : cantorFun x + cantorFun (1 - x) - 1 = 0 :=
      abs_nonpos_iff.mp (le_trans (he h) h0)
    linarith
  rcases not_and_or.mp (mt mem_Icc.mpr h) with h | h
  · rw [cantorFun_eq_zero (le_of_not_ge h), cantorFun_eq_one (by linarith), sub_zero]
  rw [cantorFun_eq_one (le_of_not_ge h), cantorFun_eq_zero (by linarith), sub_self]

theorem reflection {x : ℝ} (hx : x ∈ trace) : 1 - x ∈ trace := by
  refine closure_minimal (t := (fun x : ℝ ↦ 1 - x) ⁻¹' trace) ?_
    (compact_trace.isClosed.preimage (by fun_prop)) hx
  intro y hy
  apply subset_closure
  change Irrational (cantorFun (1 - y))
  rw [staircase_symmetry]
  simpa using (show Irrational (cantorFun y) from hy).natCast_sub 1

end TopologyByExample.LeftDeletion.Line
