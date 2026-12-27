/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
import TopologyByExample.Theorems.IncreasingIteration
import Mathlib.Tactic.LinearCombination

/-!
# Real preimages of the inner fixed point

Take the positive square root at each inverse step, starting from
the inner fixed point. For every real parameter below the first
period doubling these preimages lie in the Julia set and increase
strictly to the outer fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

/-- The positive real inverse branch on the ray starting at the critical value. -/
noncomputable def positiveQuadraticInverse (c x : ℝ) : ℝ := √(x - c)

/-- The preimages selected by the positive inverse branch, starting at
the other real fixed point. -/
noncomputable def realJuliaPreimage (c : ℝ) (n : ℕ) : ℝ :=
  (positiveQuadraticInverse c)^[n] (1 - realJuliaRadius c)

variable {c x : ℝ}

/-- The positive inverse branch is strictly increasing on its domain. -/
theorem strictMonoOn_positiveQuadraticInverse (c : ℝ) :
    StrictMonoOn (positiveQuadraticInverse c) (Ici c) :=
  fun _ hx _ _ h ↦ Real.sqrt_lt_sqrt (sub_nonneg.mpr hx) (sub_lt_sub_right h c)

/-- The inverse branch gives an actual preimage even at the critical value. -/
theorem quadraticMap_positiveInverse (hx : c ≤ x) :
    quadraticMap c (positiveQuadraticInverse c x) = x := by
  change (↑(√(x - c)) : ℂ) ^ 2 + c = x
  rw [← Complex.ofReal_pow, ← Complex.ofReal_add, Real.sq_sqrt (sub_nonneg.mpr hx),
    sub_add_cancel]

/-- The other real fixed point is above the critical value. -/
theorem le_inner_fixed (hc : c ≤ 1 / 4) : c ≤ 1 - realJuliaRadius c := by
  linarith only [realJuliaRadius_fixed hc, sq_nonneg (1 - realJuliaRadius c)]

/-- Convergence along the positive inverse branch. -/
theorem realJuliaPreimage_strictMono_tendsto (hc : c < -3 / 4) :
    StrictMono (realJuliaPreimage c) ∧
      (∀ n, realJuliaPreimage c n ∈ Ico (1 - realJuliaRadius c) (realJuliaRadius c)) ∧
      Tendsto (realJuliaPreimage c) atTop (𝓝 (realJuliaRadius c)) := by
  have hq : c ≤ 1 / 4 := by linarith
  have hβ := strictAntiOn_realJuliaRadius hq
    (show -3 / 4 ∈ Iic (1 / 4 : ℝ) from by norm_num) hc
  rw [realJuliaRadius_neg_three_quarters] at hβ
  have hb := realJuliaRadius_fixed hq
  refine iterate_tendsto_endpoint ((strictMonoOn_positiveQuadraticInverse c).mono ?_)
    (Real.continuous_sqrt.comp (continuous_id.sub continuous_const)) ?_ ?_ ?_ ?_
  · exact fun _ hz ↦ (le_inner_fixed hq).trans hz.1
  · linarith only [hβ]
  · exact lt_of_lt_of_le (by linarith only [hβ]) (Real.sqrt_nonneg _)
  · rw [positiveQuadraticInverse, show realJuliaRadius c - c = realJuliaRadius c ^ 2 by
      linarith only [hb], Real.sqrt_sq (realJuliaRadius_pos c).le]
  · intro z hz he
    have hs : z ^ 2 = z - c := by
      conv_lhs => rw [← he]
      exact Real.sq_sqrt (sub_nonneg.mpr ((le_inner_fixed hq).trans hz.1.le))
    have h : (z - realJuliaRadius c) * (z - (1 - realJuliaRadius c)) = 0 := by
      linear_combination hs - hb
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hz.1.ne'))

/-- Each step of this sequence is a preimage of its predecessor. -/
theorem quadraticMap_realJuliaPreimage (hc : c < -3 / 4) (n : ℕ) :
    quadraticMap c (realJuliaPreimage c (n + 1)) = realJuliaPreimage c n := by
  unfold realJuliaPreimage
  rw [iterate_succ_apply']
  exact quadraticMap_positiveInverse
    ((le_inner_fixed (by linarith : c ≤ 1 / 4)).trans
      ((realJuliaPreimage_strictMono_tendsto hc).2.1 n).1)

/-- An increasing sequence of Julia points in the open real span. -/
theorem realJuliaPreimage_mem (hc : c < -3 / 4) (n : ℕ) :
    realJuliaPreimage c n ∈ Ioo (-realJuliaRadius c) (realJuliaRadius c) ∧
    (realJuliaPreimage c n : ℂ) ∈ juliaSet c := by
  have h := (realJuliaPreimage_strictMono_tendsto hc).2.1 n
  refine ⟨⟨lt_of_lt_of_le (by linarith) h.1, h.2⟩, ?_⟩
  clear h
  induction n with
  | zero => exact inner_fixed_mem_juliaSet hc
  | succ n ih =>
    rw [← quadraticMap_mem_juliaSet_iff, quadraticMap_realJuliaPreimage hc]
    exact ih

end TopologyByExample
