/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.Linarith

/-!
# A radial map onto an open ball with a fixed core

Preserve the points of a smaller concentric ball. The change of scale
outside it uses a reciprocal affine function of the excess radius. The
inverse uses a scalar which vanishes at the outer boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.TorusTrick

/-- Two positive radii determining a radial compactification. -/
structure Compactifier where
  /-- Radius of the fixed core. -/
  r : ℝ
  /-- Radius of the image ball. -/
  R : ℝ
  /-- Positivity of the inner radius. -/
  pos : 0 < r
  /-- Positive width of the transition. -/
  lt : r < R

namespace Compactifier

variable (s : Compactifier) {V : Type*} [NormedAddCommGroup V]

theorem outer_pos : 0 < s.R := s.pos.trans s.lt

/-- Positive denominator of the radial factor. -/
def denom (x : V) : ℝ := s.R + max (‖x‖ - s.r) 0

/-- Scalar by which the input point is multiplied. -/
def factor (x : V) : ℝ := s.R / s.denom x

/-- Scalar by which the output point is divided to recover its preimage. -/
def weight (x : V) : ℝ := min 1 ((s.R - ‖x‖) / (s.R - s.r))

theorem denom_ge (x : V) : s.R ≤ s.denom x :=
  le_add_of_nonneg_right (le_max_right _ _)

theorem denom_pos (x : V) : 0 < s.denom x := s.outer_pos.trans_le (s.denom_ge x)

theorem norm_lt_denom (x : V) : ‖x‖ < s.denom x := by
  unfold denom
  linarith [s.lt, le_max_left (‖x‖ - s.r) 0]

theorem factor_pos (x : V) : 0 < s.factor x := div_pos s.outer_pos (s.denom_pos x)

theorem factor_le (x : V) : s.factor x ≤ 1 :=
  (div_le_one (s.denom_pos x)).mpr (s.denom_ge x)

theorem factor_mul (x : V) : s.factor x * s.denom x = s.R :=
  div_mul_cancel₀ _ (s.denom_pos x).ne'

theorem weight_le (x : V) : s.weight x ≤ 1 := min_le_left _ _

theorem weight_pos {x : V} (hx : ‖x‖ < s.R) : 0 < s.weight x :=
  lt_min zero_lt_one (div_pos (sub_pos.mpr hx) (sub_pos.mpr s.lt))

theorem weight_nonpos {x : V} (hx : s.R ≤ ‖x‖) : s.weight x ≤ 0 :=
  min_le_of_right_le (div_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr hx) (sub_nonneg.mpr s.lt.le))

theorem weight_fixed {x : V} (hx : ‖x‖ ≤ s.r) : s.weight x = 1 :=
  min_eq_left ((one_le_div (sub_pos.mpr s.lt)).mpr (by linarith))

theorem continuous_factor : Continuous (s.factor : V → ℝ) :=
  continuous_const.div (by unfold denom; fun_prop) (fun x ↦ (s.denom_pos x).ne')

theorem continuous_weight : Continuous (s.weight : V → ℝ) := by
  unfold weight
  fun_prop

variable [NormedSpace ℝ V]

/-- The radial map into the open ball. -/
def pack (x : V) : V := s.factor x • x

/-- The inverse of the radial map on the open ball. -/
def unpack (x : V) : V := (s.weight x)⁻¹ • x

theorem norm_pack (x : V) : ‖s.pack x‖ = s.factor x * ‖x‖ := by
  rw [pack, norm_smul, Real.norm_eq_abs, abs_of_pos (s.factor_pos x)]

theorem pack_lt (x : V) : ‖s.pack x‖ < s.R := by
  rw [s.norm_pack]
  exact (mul_lt_mul_of_pos_left (s.norm_lt_denom x) (s.factor_pos x)).trans_eq (s.factor_mul x)

theorem pack_fixed {x : V} (hx : ‖x‖ ≤ s.r) : s.pack x = x := by
  rw [pack, factor, denom, max_eq_right (sub_nonpos.mpr hx), add_zero, div_self s.outer_pos.ne',
    one_smul]

theorem unpack_fixed {x : V} (hx : ‖x‖ ≤ s.r) : s.unpack x = x := by
  rw [unpack, s.weight_fixed hx, inv_one, one_smul]

theorem continuous_pack : Continuous (s.pack : V → V) := s.continuous_factor.smul continuous_id

theorem continuousAt_unpack {x : V} (hx : ‖x‖ < s.R) : ContinuousAt s.unpack x :=
  (s.continuous_weight.continuousAt.inv₀ (s.weight_pos hx).ne').smul continuousAt_id

end Compactifier

end TopologyByExample.FixedPointIndex.TorusTrick
