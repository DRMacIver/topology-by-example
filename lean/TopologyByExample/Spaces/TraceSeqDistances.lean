/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqJets

/-!
# Recognising scales in a transformed Cantor set

Adjacent gaps dominate any fixed pair of local Lipschitz constants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- A two-sided distance test. -/
def Comparable (c d e : ℝ) : Prop := d ≤ c * e ∧ e ≤ c * d

variable {a b u v : Branch} {n m : ℕ}

theorem Comparable.mono {c c' d e : ℝ} (h : Comparable c d e) (hc : c ≤ c')
    (hd : 0 ≤ d) (he : 0 ≤ e) : Comparable c' d e :=
  ⟨h.1.trans (mul_le_mul_of_nonneg_right hc he), h.2.trans (mul_le_mul_of_nonneg_right hc hd)⟩

theorem Comparable.join {c c' d e f : ℝ} (h : Comparable c d e) (h' : Comparable c' d f)
    (hc : 0 ≤ c) (hc' : 0 ≤ c') : Comparable (c * c') e f := by
  constructor
  · rw [mul_assoc]
    exact h.2.trans (mul_le_mul_of_nonneg_left h'.1 hc)
  · rw [mul_comm c, mul_assoc]
    exact h'.2.trans (mul_le_mul_of_nonneg_left h.1 hc')

theorem Motion.ratios (g : Motion) (t : ℝ) :
    ∃ c > 0, ∀ᶠ y in 𝓝 t, Comparable c |g.val y - g.val t| |y - t| := by
  obtain ⟨c, hc⟩ := (g.property.1 t (mem_univ _)).differentiableAt.isBigO_sub.bound
  obtain ⟨d, hd⟩ :=
    (g.property.2 (g.val t) (mem_univ _)).differentiableAt.isBigO_sub.bound
  refine ⟨|c| + |d| + 1, by positivity, ?_⟩
  filter_upwards [hc, (g.val.continuous.tendsto t).eventually hd] with x hx hh
  simp only [Real.norm_eq_abs, Homeomorph.symm_apply_apply] at hx hh
  exact ⟨hx.trans (mul_le_mul_of_nonneg_right
      (by linarith [le_abs_self c, abs_nonneg d]) (abs_nonneg _)),
    hh.trans (mul_le_mul_of_nonneg_right
      (by linarith [le_abs_self d, abs_nonneg c]) (abs_nonneg _))⟩

theorem same_order {c : ℝ} (hc : 0 < c) :
    ∀ᶠ j in atTop, ∀ u a v b m, First u a j → First v b m →
      Comparable c |code u - code a| |code v - code b| → j = m := by
  obtain ⟨k, hk⟩ := eventually_atTop.1 (scale_small 1 (inv_pos.mpr hc))
  have step (j) (hj : k ≤ j) : c * (2 * scale (j + 1)) < scale j / 2 := by
    have h := hk j hj
    rwa [pow_one, inv_mul_eq_div, lt_div_iff₀ hc, mul_comm] at h
  filter_upwards [eventually_gt_atTop k] with j hj
  intro u a v b m hu hv he
  rcases lt_trichotomy j m with h | h | h
  · have hm := (near hv.1).trans (mul_le_mul_of_nonneg_left (scale_anti h) (by norm_num))
    exact ((step j hj.le).not_ge
      (hu.lower.trans (he.1.trans (mul_le_mul_of_nonneg_left hm hc.le)))).elim
  · exact h
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show j ≠ 0 by omega)
    have hs := div_le_div_of_nonneg_right (scale_anti (Nat.le_of_lt_succ h))
      (by norm_num : (0:ℝ) ≤ 2)
    exact ((step i (by omega)).not_ge
      (hs.trans (hv.lower.trans (he.2.trans (mul_le_mul_of_nonneg_left (near hu.1) hc.le))))).elim

/-- Recognise the first disagreement using all comparisons with distortion at most n+1. -/
def Recognize (n : ℕ) (g : Motion) (a u : Branch) : Prop :=
  ∀ j, First u a j → ∀ v b m, First v b m →
    Comparable (n + 1) |g.val (code u) - g.val (code a)| |code v - code b| → j = m

theorem recognize_near (n : ℕ) (g : Motion) (a : Branch) :
    ∀ᶠ u in 𝓝 a, Recognize n g a u := by
  obtain ⟨c, hc, he⟩ := g.ratios (code a)
  have hd : 0 < (n : ℝ) + 1 := by positivity
  filter_upwards [code_continuous.continuousAt.tendsto.eventually he,
    late (same_order (mul_pos hc hd)) a] with u h h'
  intro j hu v b m hv hm
  exact h' j hu _ _ _ _ _ hu hv (h.join hm hc.le hd.le)

end TopologyByExample.RankedTrace
