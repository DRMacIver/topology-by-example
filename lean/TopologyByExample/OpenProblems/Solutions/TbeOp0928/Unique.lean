/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Section

/-!
# Uniqueness of the selected interval

At a common endpoint of two adjacent blocks, both descriptions give
the same graph interval. At the limiting triod the barycentric weights
determine all three deficits, and every arm has positive length.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

private theorem seam_eq {h t u s v : unitInterval} {k : ℕ} {a b : A}
    (hd : fits h (code k t u) a) (he : fits h (code (k + 1) s v) b)
    (ht : mix (code k t u) = 1) (hs : mix (code (k + 1) s v) = 0) : a = b := by
  obtain ⟨rfl, rfl⟩ := avg_one (block k).val.1 t u (z_pos (Nat.cast_nonneg k)) ht
  obtain ⟨rfl, rfl⟩ := avg_zero (block (k + 1)).val.1 s v
    (z_pos (Nat.cast_nonneg (k + 1))) hs
  apply pts_ext
  rw [(fits_segment hd).eq_image, (fits_segment he).eq_image]
  have hp := h.property.1
  have hq := h.property.2
  congr 2 <;> norm_num [left, right]
  · rw [min_eq_right (by linarith), min_eq_left (by linarith)]
    ring
  · rw [max_eq_right (by linarith), max_eq_left (by linarith)]
    ring

/-- A direction and radius specify a unique subcontinuum, independently of
the chosen code for the direction. -/
theorem fits_unique {h : unitInterval} {d e : Code} {a b : A}
    (hd : fits h d a) (he : fits h e b) (hc : Coincide d e) : a = b := by
  rcases hc with ⟨hr, hr', hb⟩ | ⟨k, l, t, u, s, v, rfl, rfl, hm⟩
  · apply limit_ext
    · rw [hd.2.1, hr, zero_div]
    · rw [he.2.1, hr', zero_div]
    · rw [hd.2.2.2, he.2.2.2, hb]
    · intro i
      rw [hd.2.2.2]
      have hp : 0 ≤ (h : ℝ) / 4 := div_nonneg h.property.1 (by norm_num)
      exact (mul_le_of_le_one_right hp (bary_mem d i).2).trans_lt (by linarith [h.property.2])
  · rcases blocks_eq hm with ⟨rfl, hts⟩ | ⟨rfl, ht, hs⟩ | ⟨rfl, ht, hs⟩
    · obtain ⟨rfl, rfl⟩ := path_unique (div_nonneg h.property.1 (by norm_num : (0 : ℝ) ≤ 8))
        (r := (block k).val.1) (t := t) (u := u) (t' := s) (u' := v)
        (z_pos (Nat.cast_nonneg k)) hd.1 he.1 hts
      exact pts_ext ((fits_segment hd).eq_image.trans (fits_segment he).eq_image.symm)
    · exact seam_eq hd he ht hs
    · exact (seam_eq he hd hs ht).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
