/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.Convex.Segment
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.UnitInterval

/-!
# A periodic triangular wave

The affine pieces implement the half-chevron step in the plane decomposition of
Carl R. Seaquist, Topology Proceedings 25 (2000), 277–284, §§2–3.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

noncomputable section

/-- A triangular wave of period 1/4 and amplitude 1. -/
def wave (t : ℝ) : ℝ := 2 * |Int.fract (4 * t) - 1 / 2|

/-- The values of the wave lie in the closed unit interval. -/
theorem wave_mem (t : ℝ) : wave t ∈ unitInterval := by
  unfold wave
  refine ⟨by positivity, ?_⟩
  have h : |Int.fract (4 * t) - 1 / 2| ≤ (1 : ℝ) / 2 := by
    rw [abs_le]
    constructor <;> linarith [Int.fract_nonneg (4 * t), Int.fract_lt_one (4 * t)]
  linarith

private theorem wave_lip_of_le {x y : ℝ} (hxy : x ≤ y) :
    |wave x - wave y| ≤ 8 * |x - y| := by
  rw [abs_sub_comm x y, abs_of_nonneg (sub_nonneg.mpr hxy)]
  rcases (Int.floor_mono (show 4 * x ≤ 4 * y by linarith)).eq_or_lt with he | hlt
  · have h := abs_abs_sub_abs_le (Int.fract (4 * x) - 1 / 2) (Int.fract (4 * y) - 1 / 2)
    have hh : Int.fract (4 * x) - 1 / 2 - (Int.fract (4 * y) - 1 / 2) = 4 * (x - y) := by
      unfold Int.fract
      rw [he]
      ring
    rw [hh, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 4), abs_sub_comm x y,
      abs_of_nonneg (sub_nonneg.mpr hxy)] at h
    unfold wave
    rw [← mul_sub, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
    linarith
  · have hstep : (⌊4 * x⌋ : ℝ) + 1 ≤ (⌊4 * y⌋ : ℝ) := by
      exact_mod_cast Int.add_one_le_iff.mpr hlt
    have hx : 2 * (Int.fract (4 * x) - 1 / 2) ≤ wave x :=
      mul_le_mul_of_nonneg_left (le_abs_self _) (by norm_num)
    have hy : 2 * -(Int.fract (4 * y) - 1 / 2) ≤ wave y :=
      mul_le_mul_of_nonneg_left (neg_le_abs _) (by norm_num)
    rw [abs_le]
    constructor <;> linarith [Int.floor_add_fract (4 * x), Int.floor_add_fract (4 * y),
      Int.fract_nonneg (4 * y), Int.fract_lt_one (4 * x), (wave_mem x).2, (wave_mem y).2]

/-- A uniform Lipschitz bound, including pairs in different periods. -/
theorem wave_lip (x y : ℝ) : |wave x - wave y| ≤ 8 * |x - y| := by
  rcases le_total x y with h | h
  · exact wave_lip_of_le h
  · rw [abs_sub_comm, abs_sub_comm x y]
    exact wave_lip_of_le h

/-- The periodic wave is continuous at its corners as well. -/
theorem wave_cont : Continuous wave := by
  refine Metric.continuous_iff.mpr fun x ε hε ↦ ⟨ε / 8, by positivity, fun y hy ↦ ?_⟩
  rw [Real.dist_eq] at hy ⊢
  linarith [wave_lip y x]

/-- A rising half period within the central part of the unit interval starting at `d`. -/
def start (d : ℝ) : ℝ := (⌈4 * d + 1 / 2⌉ : ℝ) / 4 + 1 / 8

/-- Every selected half period has a fixed margin on each side. -/
theorem start_bounds (d : ℝ) (s : unitInterval) :
    d + 1 / 4 ≤ start d + (s : ℝ) / 8 ∧ start d + (s : ℝ) / 8 ≤ d + 3 / 4 := by
  unfold start
  constructor <;> linarith [Int.le_ceil (4 * d + 1 / 2), Int.ceil_lt_add_one (4 * d + 1 / 2),
    s.prop.1, s.prop.2]

/-- The chosen half period traverses every phase linearly. -/
theorem wave_start (d : ℝ) (s : unitInterval) :
    wave (start d + (s : ℝ) / 8) = s := by
  let k := ⌈4 * d + 1 / 2⌉
  have h : 4 * (start d + (s : ℝ) / 8) = (1 / 2 + (s : ℝ) / 2) + k := by
    unfold start k
    ring
  rw [wave, h, Int.fract_add_intCast]
  rcases s.prop.2.eq_or_lt with hs | hs
  · rw [hs]
    norm_num
  · rw [Int.fract_eq_self.mpr ⟨by linarith [s.prop.1], by linarith⟩,
      abs_of_nonneg (by linarith [s.prop.1])]
    ring

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
