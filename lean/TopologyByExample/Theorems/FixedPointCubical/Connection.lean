/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.SlantChart
import Mathlib.Tactic.Linarith

/-!
# A piecewise affine transverse connection

Clamp the normalized axial coordinate to the unit interval to obtain
a constant shift on both tails and a straight interpolation in between.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

/-- Normalized first coordinate. -/
def fraction (l r t : ℝ) := (r - l)⁻¹ * (t - l)

/-- Truncation of the first coordinate. -/
def clip (l r t : ℝ) := max 0 (min 1 (fraction l r t))

/-- Connect the shifts over the specified interval. -/
def join (l r : ℝ) (p q : Shift) (t : ℝ) := p + clip l r t • (q - p)

theorem fraction_spec (hl : l < r) (t) :
    l + fraction l r t * (r - l) = t := by
  rw [fraction, mul_comm _ (r - l), mul_inv_cancel_left₀ (sub_ne_zero.mpr hl.ne'),
    add_sub_cancel]

theorem fraction_le (hl : l < r) (ht : t ≤ l) : fraction l r t ≤ 0 :=
  mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.mpr (sub_nonneg.mpr hl.le)) (sub_nonpos.mpr ht)

theorem fraction_ge (hl : l < r) (ht : r ≤ t) : 1 ≤ fraction l r t :=
  (le_inv_mul_iff₀ (sub_pos.mpr hl)).mpr (by linarith)

theorem fraction_mem (hl : l < r) (ht : t ∈ Icc l r) : fraction l r t ∈ Icc (0 : ℝ) 1 :=
  ⟨mul_nonneg (inv_nonneg.mpr (sub_nonneg.mpr hl.le)) (sub_nonneg.mpr ht.1),
    (inv_mul_le_iff₀ (sub_pos.mpr hl)).mpr (by linarith [ht.2])⟩

theorem join_continuous (l r p q) : Continuous (join l r p q) := by
  unfold join clip fraction
  fun_prop

theorem join_rules (l r p q) : Rules univ (join l r p q) := by
  have hf : Rules univ (fraction l r) :=
    ((Rules.identity _).sub (.const _ l)).mul (r - l)⁻¹
  have hc : Rules univ (clip l r) :=
    (Rules.const _ 0).maximum ((Rules.const _ 1).minimum hf)
  exact (Rules.const _ p).plus (hc.scale (q - p))

theorem join_left (hl : l < r) (ht : t ≤ l) (p q) : join l r p q t = p := by
  rw [join, clip, max_eq_left ((min_le_right _ _).trans (fraction_le hl ht)),
    zero_smul, add_zero]

theorem join_right (hl : l < r) (ht : r ≤ t) (p q) : join l r p q t = q := by
  rw [join, clip, min_eq_left (fraction_ge hl ht), max_eq_right zero_le_one, one_smul,
    add_sub_cancel]

theorem Bounded.joined (hp : Bounded β p) (hq : Bounded β q) (l r t) :
    Bounded β (join l r p q t) := by
  have ha : 0 ≤ clip l r t := le_max_left _ _
  have hb : clip l r t ≤ 1 := max_le zero_le_one (min_le_left _ _)
  have aux (x y : ℝ) (hx : x ∈ Icc 0 β) (hy : y ∈ Icc 0 β) :
      x + clip l r t * (y - x) ∈ Icc 0 β := by
    have he : x + clip l r t * (y - x) = (1 - clip l r t) * x + clip l r t * y := by ring
    rw [he]
    exact ⟨add_nonneg (mul_nonneg (sub_nonneg.mpr hb) hx.1) (mul_nonneg ha hy.1),
      by nlinarith [mul_le_mul_of_nonneg_left hx.2 (sub_nonneg.mpr hb),
        mul_le_mul_of_nonneg_left hy.2 ha]⟩
  exact ⟨aux _ _ hp.1 hq.1, aux _ _ hp.2 hq.2⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
