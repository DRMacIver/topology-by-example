/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Tip

/-!
# Opening a vertical slit

The scale parameter controls how quickly heights rise near the upper
edge. At scale zero the old heights fill just the lower half of the
interval. Positive scales still give the full interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open Filter Topology

/-- Vertical rescaling for an old point of height t. -/
def scale (w t : ℝ) := t * ((1 + w / (w + (1 - t))) / 2)

variable {s w t : ℝ}

theorem scale_zero (t : ℝ) : scale 0 t = t / 2 := by simp [scale, div_eq_mul_inv]

theorem scale_prescribe (r : ℝ) (ht : t < 1) :
    scale (r * (1 - t)) t = t * tip r := by
  unfold scale tip
  rw [show r * (1 - t) + (1 - t) = (r + 1) * (1 - t) by ring,
    mul_div_mul_right _ _ (sub_pos.mpr ht).ne']

theorem scale_pos (hw : 0 ≤ w) (ht : t ∈ Band) : 0 < scale w t := by
  have hd : 0 < w + (1 - t) := add_pos_of_nonneg_of_pos hw (sub_pos.mpr ht.2)
  exact mul_pos ht.1 (div_pos (add_pos_of_pos_of_nonneg zero_lt_one
    (div_nonneg hw hd.le)) zero_lt_two)

theorem scale_lt (hw : 0 ≤ w) (ht : t ∈ Band) : scale w t < 1 := by
  have hd : 0 < w + (1 - t) := add_pos_of_nonneg_of_pos hw (sub_pos.mpr ht.2)
  have h : w / (w + (1 - t)) < 1 := (div_lt_one hd).mpr
    (lt_add_of_pos_right _ (sub_pos.mpr ht.2))
  exact lt_trans (mul_lt_of_lt_one_right ht.1 (by linarith :
    (1 + w / (w + (1 - t))) / 2 < 1)) ht.2

theorem scale_strict (hw : 0 ≤ w) (ht : 0 < t) (h : t < s) (hs : s < 1) :
    scale w t < scale w s := by
  have hd : 0 < w + (1 - s) := add_pos_of_nonneg_of_pos hw (sub_pos.mpr hs)
  have he : w / (w + (1 - t)) ≤ w / (w + (1 - s)) :=
    div_le_div_of_nonneg_left hw hd (by linarith)
  have hp : 0 < w + (1 - t) := by linarith
  exact mul_lt_mul_of_lt_of_le_of_pos_of_nonneg h (by linarith)
    (by linarith [div_nonneg hw hp.le]) (ht.trans h).le

theorem scale_onto (hw : 0 < w) (ht : t ∈ Band) : ∃ r ∈ Band, scale w r = t := by
  have hc : ContinuousOn (scale w) (Icc 0 1) := by
    unfold scale
    exact continuousOn_id.mul ((continuousOn_const.add
      (continuousOn_const.div (continuousOn_const.add (continuousOn_const.sub continuousOn_id))
        (fun x hx ↦ ne_of_gt (by dsimp; linarith [hx.2])))).div_const _)
  have h0 : scale w 0 = 0 := by simp [scale]
  have h1 : scale w 1 = 1 := by simp [scale, hw.ne']
  obtain ⟨r, hr, he⟩ := intermediate_value_Icc zero_le_one hc
    (show t ∈ Icc (scale w 0) (scale w 1) by rw [h0, h1]; exact ⟨ht.1.le, ht.2.le⟩)
  refine ⟨r, ⟨hr.1.lt_of_ne ?_, hr.2.lt_of_ne ?_⟩, he⟩
  · rintro rfl
    exact ht.1.ne (h0.symm.trans he)
  rintro rfl
  exact ht.2.ne (he.symm.trans h1)

end TopologyByExample.NormalSurface
