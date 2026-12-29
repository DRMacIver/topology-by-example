/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Mix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Interpolation along a radial collar

The parameter of the inner rectangle is t. In the collar at radius r
the boundary parameter is t/r. These identities compare two ways
of writing the same convex combination of three points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {t r s : ℝ}

/-- Proportion of a radial segment in the dual factor of the collar. -/
def collarWeight (t r : ℝ) := (r - t) / (1 - t)

theorem collar_weight (ht : t < 1) (hr : r ∈ Ioc t 1) :
    collarWeight t r ∈ Ioc (0 : ℝ) 1 :=
  ⟨div_pos (sub_pos.mpr hr.1) (sub_pos.mpr ht),
    (div_le_one (sub_pos.mpr ht)).mpr (sub_le_sub hr.2 le_rfl)⟩

theorem mix_collar (ht : t ∈ Ioo (0 : ℝ) 1) (hr : r ∈ Ioc t 1) (x y c : V m) :
    mix t x (mix (collarWeight t r) y c) = mix r (mix (t / r) x y) c := by
  have h := sub_pos.mpr ht.2
  have h' := ht.1.trans hr.1
  funext i
  simp only [mix_apply, collarWeight]
  field_simp
  ring

theorem collar_param (ht : t ∈ Ioo (0 : ℝ) 1) (hs : s ∈ Ioc (0 : ℝ) 1) :
    ∃ r ∈ Ioc t 1, collarWeight t r = s := by
  have h := sub_pos.mpr ht.2
  exact ⟨t + (1 - t) * s, ⟨lt_add_of_pos_right _ (mul_pos h hs.1),
    by linarith [mul_le_mul_of_nonneg_left hs.2 h.le]⟩,
    by rw [collarWeight, add_sub_cancel_left, mul_div_cancel_left₀ _ h.ne']⟩

theorem collar_ratio (ht : 0 < t) (hr : r ∈ Ioc t 1) : t / r ∈ Ioo (0 : ℝ) 1 :=
  ⟨div_pos ht (ht.trans hr.1), (div_lt_one (ht.trans hr.1)).mpr hr.1⟩

end TopologyByExample.FixedPointIndex.Sweep
