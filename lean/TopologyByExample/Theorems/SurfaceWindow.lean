/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
public import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.Linarith

/-!
# A smooth cutoff on an interval

The smooth cutoff rises from zero to one at the left end, stays
equal to one on the central interval, then decreases to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Real

/-- An interval with a smaller interval in its interior. -/
structure Window where
  /-- Left end. -/
  a : ℝ
  /-- Left end of the smaller interval. -/
  b : ℝ
  /-- Right end of the smaller interval. -/
  c : ℝ
  /-- Right end. -/
  d : ℝ
  /-- The smaller interval begins in the interior. -/
  ab : a < b
  /-- The smaller interval is nondegenerate. -/
  bc : b < c
  /-- The smaller interval ends in the interior. -/
  cd : c < d

namespace Window

variable (w : Window)

theorem ad : w.a < w.d := (w.ab.trans w.bc).trans w.cd

/-- The increasing transition. -/
def rise (t : ℝ) := smoothTransition ((t - w.a) / (w.b - w.a))

/-- The decreasing transition. -/
def fall (t : ℝ) := smoothTransition ((w.d - t) / (w.d - w.c))

/-- The smooth cutoff. -/
def weight (t : ℝ) := w.rise t * w.fall t

theorem smooth : ContDiff ℝ 2 w.weight :=
  (smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)).mul
    (smoothTransition.contDiff.comp ((contDiff_const.sub contDiff_id).div_const _))

theorem bounds (t : ℝ) : w.weight t ∈ Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg (smoothTransition.nonneg _) (smoothTransition.nonneg _),
    (mul_le_of_le_one_right (smoothTransition.nonneg _) (smoothTransition.le_one _)).trans
      (smoothTransition.le_one _)⟩

theorem rising : Monotone w.rise :=
  fun _ _ h ↦ smoothTransition.monotone
    (div_le_div_of_nonneg_right (sub_le_sub_right h _) (sub_nonneg.mpr w.ab.le))

theorem falling : Antitone w.fall :=
  fun _ _ h ↦ smoothTransition.monotone
    (div_le_div_of_nonneg_right (sub_le_sub_left h _) (sub_nonneg.mpr w.cd.le))

variable {w} {t : ℝ}

theorem zero_left (ht : t ≤ w.a) : w.weight t = 0 := by
  have h : w.rise t = 0 := smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (sub_nonneg.mpr w.ab.le))
  rw [weight, h, zero_mul]

theorem zero_right (ht : w.d ≤ t) : w.weight t = 0 := by
  have h : w.fall t = 0 := smoothTransition.zero_of_nonpos
    (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (sub_nonneg.mpr w.cd.le))
  rw [weight, h, mul_zero]

theorem left (ht : t ≤ w.c) : w.weight t = w.rise t := by
  have h : w.fall t = 1 := smoothTransition.one_of_one_le
    ((one_le_div (sub_pos.mpr w.cd)).mpr (sub_le_sub_left ht _))
  rw [weight, h, mul_one]

theorem right (ht : w.b ≤ t) : w.weight t = w.fall t := by
  have h : w.rise t = 1 := smoothTransition.one_of_one_le
    ((one_le_div (sub_pos.mpr w.ab)).mpr (sub_le_sub_right ht _))
  rw [weight, h, one_mul]

theorem middle (ht : t ∈ Icc w.b w.c) : w.weight t = 1 := by
  rw [left ht.2]
  exact smoothTransition.one_of_one_le
    ((one_le_div (sub_pos.mpr w.ab)).mpr (sub_le_sub_right ht.1 _))

theorem nonneg (ht : t ≤ w.b) : 0 ≤ deriv w.weight t := by
  have he : w.weight =ᶠ[𝓝 t] w.rise := by
    filter_upwards [gt_mem_nhds (ht.trans_lt w.bc)] with u hu
    exact left (le_of_lt hu)
  rw [he.deriv_eq]
  exact w.rising.deriv_nonneg

theorem nonpos (ht : w.c ≤ t) : deriv w.weight t ≤ 0 := by
  have he : w.weight =ᶠ[𝓝 t] w.fall := by
    filter_upwards [lt_mem_nhds (w.bc.trans_le ht)] with u hu
    exact right (le_of_lt hu)
  rw [he.deriv_eq]
  exact w.falling.deriv_nonpos

end Window

end TopologyByExample.FixedPointIndex.Surface
