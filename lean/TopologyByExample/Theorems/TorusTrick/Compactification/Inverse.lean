/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusTrick.Compactification.Radii
import Mathlib.Tactic.Linarith

/-!
# Inverse formulas for radial compactification

At an image point the inverse weight is exactly the radial factor
of its preimage. Conversely, recovering the preimage gives the same
weight on the whole open ball.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FixedPointIndex.TorusTrick.Compactifier

variable (s : Compactifier) {V : Type*} [NormedAddCommGroup V]

theorem one_le_inv_weight {x : V} (hx : ‖x‖ < s.R) : 1 ≤ (s.weight x)⁻¹ :=
  (one_le_inv₀ (s.weight_pos hx)).mpr (s.weight_le x)

variable [NormedSpace ℝ V]

theorem weight_pack (x : V) : s.weight (s.pack x) = s.factor x := by
  rcases le_total ‖x‖ s.r with hx | hx
  · rw [s.pack_fixed hx, s.weight_fixed hx, factor, denom, max_eq_right (sub_nonpos.mpr hx),
      add_zero, div_self s.outer_pos.ne']
  have he := s.factor_mul x
  rw [denom, max_eq_left (sub_nonneg.mpr hx)] at he
  have hw : (s.R - ‖s.pack x‖) / (s.R - s.r) = s.factor x := by
    rw [div_eq_iff (sub_pos.mpr s.lt).ne', s.norm_pack]
    linarith
  rw [weight, hw, min_eq_right (s.factor_le x)]

theorem unpack_pack (x : V) : s.unpack (s.pack x) = x := by
  rw [unpack, s.weight_pack, pack, inv_smul_smul₀ (s.factor_pos x).ne']

theorem factor_unpack {x : V} (hx : ‖x‖ < s.R) : s.factor (s.unpack x) = s.weight x := by
  rcases le_total ‖x‖ s.r with hl | hl
  · rw [s.unpack_fixed hl, s.weight_fixed hl, factor, denom, max_eq_right (sub_nonpos.mpr hl),
      add_zero, div_self s.outer_pos.ne']
  have hp := s.weight_pos hx
  have he : s.weight x * (s.R - s.r) = s.R - ‖x‖ := by
    have hle : (s.R - ‖x‖) / (s.R - s.r) ≤ 1 :=
      (div_le_one (sub_pos.mpr s.lt)).mpr (by linarith)
    rw [weight, min_eq_right hle, div_mul_cancel₀ _ (sub_pos.mpr s.lt).ne']
  have hu : ‖s.unpack x‖ = (s.weight x)⁻¹ * ‖x‖ := by
    rw [unpack, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp)]
  have hu' : s.r ≤ ‖s.unpack x‖ := by
    rw [hu]
    exact hl.trans (le_mul_of_one_le_left (norm_nonneg _) (s.one_le_inv_weight hx))
  have hm : s.weight x * ‖s.unpack x‖ = ‖x‖ := by
    rw [hu, ← mul_assoc, mul_inv_cancel₀ hp.ne', one_mul]
  rw [factor, div_eq_iff (s.denom_pos _).ne', denom, max_eq_left (sub_nonneg.mpr hu')]
  linarith

theorem pack_unpack {x : V} (hx : ‖x‖ < s.R) : s.pack (s.unpack x) = x := by
  rw [pack, s.factor_unpack hx, unpack, smul_inv_smul₀ (s.weight_pos hx).ne']

end TopologyByExample.FixedPointIndex.TorusTrick.Compactifier
