/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Raising a graph on vertical lines

Clip two increasing affine functions at the identity and at a
translation tapering off transversely. The displacement is bounded
by the requested height increment even where the available margin
shrinks to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

variable {l r d w z : ℝ}

/-- On a vertical line with transverse coordinate w, raise height l to
r on the central line and do nothing outside a margin of width d. -/
def raise (l r d w z : ℝ) : ℝ :=
  max z (min (z + (r - l) - (r - l) / d * |w|)
    (min (z + (r - l) / d * (z - l + d)) (r + d / (r - l + d) * (z - l))))

theorem raise_eq (h : l = r) (d w z : ℝ) : raise l r d w z = z := by
  refine max_eq_left ((min_le_left _ _).trans ?_)
  simp [h]

theorem raise_bound (h : l ≤ r) (hd : 0 ≤ d) (w z : ℝ) :
    z ≤ raise l r d w z ∧ raise l r d w z ≤ z + (r - l) := by
  have hq := div_nonneg (sub_nonneg.mpr h) hd
  exact ⟨le_max_left _ _, max_le (le_add_of_nonneg_right (sub_nonneg.mpr h))
    ((min_le_left _ _).trans (sub_le_self _ (mul_nonneg hq (abs_nonneg w))))⟩

theorem raise_strict (h : l ≤ r) (hd : l < r → 0 < d) (w : ℝ) :
    StrictMono (raise l r d w) := by
  rcases h.eq_or_lt with he | ht
  · exact fun _ _ hx ↦ by rwa [raise_eq he, raise_eq he]
  have hp := hd ht
  have hq := div_pos (sub_pos.mpr ht) hp
  have hq' := div_pos hp (add_pos (sub_pos.mpr ht) hp)
  intro x y hxy
  refine max_lt_max hxy (min_lt_min (by linarith only [hxy]) (min_lt_min ?_ ?_))
  · exact add_lt_add hxy (mul_lt_mul_of_pos_left (by linarith only [hxy]) hq)
  exact add_lt_add_right (mul_lt_mul_of_pos_left (by linarith only [hxy]) hq') _

theorem raise_center (h : l ≤ r) (hd : l < r → 0 < d) : raise l r d 0 l = r := by
  rcases h.eq_or_lt with he | ht
  · exact (raise_eq he _ _ _).trans he
  simp only [raise, abs_zero, mul_zero, sub_zero, sub_self, zero_add, add_zero]
  rw [div_mul_cancel₀ _ (hd ht).ne', add_sub_cancel, min_self, min_self, max_eq_right h]

theorem raise_support (h : l ≤ r) (hd : l < r → 0 < d) (hm : raise l r d w z ≠ z) :
    |w| < d ∧ l - d < z ∧ z < r + d := by
  have ht := h.lt_of_ne fun he ↦ hm (raise_eq he _ _ _)
  have hp := hd ht
  have hq := div_pos (sub_pos.mpr ht) hp
  have hh := (lt_max_iff.mp ((le_max_left _ _).lt_of_ne hm.symm)).resolve_left (lt_irrefl _)
  simp only [lt_min_iff] at hh
  obtain ⟨ha, hb, hc⟩ := hh
  refine ⟨?_, ?_, ?_⟩
  · by_contra! hw
    have he := mul_le_mul_of_nonneg_left hw hq.le
    rw [div_mul_cancel₀ _ hp.ne'] at he
    linarith only [ha, he]
  · by_contra! hz
    have hu : z - l + d ≤ 0 := by linarith only [hz]
    exact hb.not_ge (add_le_of_nonpos_right (mul_nonpos_of_nonneg_of_nonpos hq.le hu))
  by_contra! hz
  have hn := add_pos (sub_pos.mpr ht) hp
  have hk : d / (r - l + d) ≤ 1 := (div_le_one hn).mpr (by linarith only [ht])
  have hx := mul_le_of_le_one_left (sub_nonneg.mpr hz) hk
  have he := div_mul_cancel₀ d hn.ne'
  linarith only [hc, hx, he]

end TopologyByExample.FixedPointIndex.Crossing
