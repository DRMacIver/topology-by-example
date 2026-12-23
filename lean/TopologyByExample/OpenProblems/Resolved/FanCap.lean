/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAverage
import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Order.Interval.Set.UnorderedInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Continuous interval projections with a moving cutoff

At a positive reading y, the permitted nonnegative values u satisfy
d u / (1 + u) ≤ max (y - a) 0. Reflect this interval for a negative reading.
The interval can be unbounded. For the projection of a given t ≥ 0 it suffices
to look below t. Putting a positive lower bound on the denominator there
gives a continuous formula even at the transition to an unbounded interval.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.Carry

open FanAverage

private def clip (d r t : ℝ) : ℝ :=
  min t (r / max (d - r) (r / (1 + t)))

/-- Project onto the interval of the sign of y, of width controlled by a and d. -/
def cap (a d y z : ℝ) : ℝ :=
  clip d (max (y - a) 0) (max z 0) - clip d (max (-y - a) 0) (max (-z) 0)

variable {a d r t u : ℝ}

private theorem denominator_pos (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) :
    0 < max (d - r) (r / (1 + t)) := by
  rcases hr.eq_or_lt with h | h
  · rw [← h, sub_zero]
    exact hd.trans_le (le_max_left ..)
  · exact (div_pos h (by positivity : 0 < 1 + t)).trans_le (le_max_right ..)

private theorem continuous_clip {X : Type*} [TopologicalSpace X] {d r t : X → ℝ}
    (cd : Continuous d) (cr : Continuous r) (ct : Continuous t)
    (hd : ∀ x, 0 < d x) (hr : ∀ x, 0 ≤ r x) (ht : ∀ x, 0 ≤ t x) :
    Continuous (fun x ↦ clip (d x) (r x) (t x)) := by
  have hden : Continuous (fun x ↦ r x / (1 + t x)) :=
    cr.div (continuous_const.add ct) (fun x ↦ (add_pos_of_pos_of_nonneg one_pos (ht x)).ne')
  exact ct.min (cr.div ((cd.sub cr).max hden)
    (fun x ↦ (denominator_pos (hd x) (hr x) (ht x)).ne'))

theorem continuous_cap {X : Type*} [TopologicalSpace X] {a d y z : X → ℝ}
    (ca : Continuous a) (cd : Continuous d) (cy : Continuous y) (cz : Continuous z)
    (_ha : ∀ x, 0 ≤ a x) (hd : ∀ x, 0 < d x) :
    Continuous (fun x ↦ cap (a x) (d x) (y x) (z x)) := by
  refine (continuous_clip cd ((cy.sub ca).max continuous_const) (cz.max continuous_const)
    hd (fun _ ↦ le_max_right ..) (fun _ ↦ le_max_right ..)).sub ?_
  exact continuous_clip cd ((cy.neg.sub ca).max continuous_const) (cz.neg.max continuous_const)
    hd (fun _ ↦ le_max_right ..) (fun _ ↦ le_max_right ..)

private theorem clip_nonneg (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) :
    0 ≤ clip d r t :=
  le_min ht (div_nonneg hr (denominator_pos hd hr ht).le)

private theorem clip_le (d r t : ℝ) : clip d r t ≤ t :=
  min_le_left ..

private theorem le_clip (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) (hu : 0 ≤ u) :
    u ≤ clip d r t ↔ u ≤ t ∧ d * q u ≤ r := by
  rw [clip, le_min_iff, le_div_iff₀ (denominator_pos hd hr ht),
    mul_max_of_nonneg _ _ hu, max_le_iff, ← mul_div_assoc u r, div_le_iff₀ (by positivity),
    q, abs_of_nonneg hu, ← mul_div_assoc d u, div_le_iff₀ (by positivity)]
  constructor
  · rintro ⟨h, h₁, -⟩
    exact ⟨h, by linarith⟩
  · rintro ⟨h, h₁⟩
    exact ⟨h, by linarith, by linarith [mul_le_mul_of_nonneg_right h hr]⟩

private theorem clip_bound (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) :
    d * q (clip d r t) ≤ r :=
  ((le_clip hd hr ht (clip_nonneg hd hr ht)).mp le_rfl).2

private theorem clip_fix (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t)
    (h : d * q t ≤ r) : clip d r t = t :=
  le_antisymm (clip_le ..) ((le_clip hd hr ht ht).mpr ⟨le_rfl, h⟩)

private theorem clip_mono (hd : 0 < d) (ht : 0 ≤ t) {s : ℝ}
    (hr : 0 ≤ r) (h : r ≤ s) : clip d r t ≤ clip d s t :=
  (le_clip hd (hr.trans h) ht (clip_nonneg hd hr ht)).mpr
    ⟨clip_le .., (clip_bound hd hr ht).trans h⟩

private theorem clip_mono_input (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) (htu : t ≤ u) :
    clip d r t ≤ clip d r u :=
  (le_clip hd hr (ht.trans htu) (clip_nonneg hd hr ht)).mpr
    ⟨(clip_le ..).trans htu, clip_bound hd hr ht⟩

theorem cap_mono_input (hd : 0 < d) (a y : ℝ) : Monotone (cap a d y) := by
  intro z w h
  exact sub_le_sub
    (clip_mono_input hd (le_max_right ..) (le_max_right ..) (max_le_max h le_rfl))
    (clip_mono_input hd (le_max_right ..) (le_max_right ..) (max_le_max (neg_le_neg h) le_rfl))

private theorem clip_dist (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t) (hu : 0 ≤ u) :
    |clip d r t - clip d r u| ≤ |t - u| := by
  rcases le_or_gt d r with h | h
  · have eq (v : ℝ) (hv : 0 ≤ v) : clip d r v = v :=
      clip_fix hd hr hv ((mul_le_of_le_one_right hd.le (q_le_one v)).trans h)
    rw [eq t ht, eq u hu]
  have eq (v : ℝ) (hv : 0 ≤ v) : clip d r v = min v (r / (d - r)) := by
    have hiff (w : ℝ) (hw : 0 ≤ w) : d * q w ≤ r ↔ w ≤ r / (d - r) := by
      rw [q, abs_of_nonneg hw, ← mul_div_assoc, div_le_iff₀ (by positivity),
        le_div_iff₀ (sub_pos.mpr h)]
      constructor <;> intro hj <;> linarith
    apply le_antisymm
    · exact le_min (clip_le ..)
        ((hiff _ (clip_nonneg hd hr hv)).mp (clip_bound hd hr hv))
    · apply (le_clip hd hr hv (le_min hv (div_nonneg hr (sub_pos.mpr h).le))).mpr
      exact ⟨min_le_left .., (hiff _ (le_min hv (div_nonneg hr (sub_pos.mpr h).le))).mpr
        (min_le_right ..)⟩
  rw [eq t ht, eq u hu]
  simpa only [sub_self, abs_zero, max_eq_left (abs_nonneg (t - u))] using
    abs_min_sub_min_le_max t (r / (d - r)) u (r / (d - r))

private theorem clip_zero_left (d : ℝ) (ht : 0 ≤ t) : clip d 0 t = 0 := by
  simp only [clip, zero_div, min_eq_right ht]

private theorem clip_zero_right (hd : 0 < d) (hr : 0 ≤ r) : clip d r 0 = 0 :=
  le_antisymm (clip_le ..) (clip_nonneg hd hr le_rfl)

private theorem cap_nonneg_side (ha : 0 ≤ a) {y : ℝ} (hy : 0 ≤ y) (d z : ℝ) :
    cap a d y z = clip d (max (y - a) 0) (max z 0) := by
  rw [cap, max_eq_right (show -y - a ≤ 0 by linarith),
    clip_zero_left d (le_max_right _ _), sub_zero]

private theorem cap_nonpos_side (ha : 0 ≤ a) {y : ℝ} (hy : y ≤ 0) (d z : ℝ) :
    cap a d y z = -clip d (max (-y - a) 0) (max (-z) 0) := by
  rw [cap, max_eq_right (show y - a ≤ 0 by linarith),
    clip_zero_left d (le_max_right _ _), zero_sub]

theorem cap_zero (_ha : 0 ≤ a) (hd : 0 < d) (y : ℝ) : cap a d y 0 = 0 := by
  rw [cap, neg_zero, max_self, clip_zero_right hd (le_max_right ..),
    clip_zero_right hd (le_max_right ..), sub_zero]

theorem cap_small (_ha : 0 ≤ a) (_hd : 0 < d) {y : ℝ} (hy : |y| ≤ a) (z : ℝ) :
    cap a d y z = 0 := by
  obtain ⟨hl, hu⟩ := abs_le.mp hy
  rw [cap, max_eq_right (sub_nonpos.mpr hu), max_eq_right (show -y - a ≤ 0 by linarith),
    clip_zero_left d (le_max_right ..), clip_zero_left d (le_max_right ..), sub_zero]

theorem cap_mono (_ha : 0 ≤ a) (hd : 0 < d) (z : ℝ) :
    Monotone (fun y ↦ cap a d y z) := by
  intro y y' h
  exact sub_le_sub
    (clip_mono hd (le_max_right ..) (le_max_right ..) (max_le_max (sub_le_sub_right h a) le_rfl))
    (clip_mono hd (le_max_right ..) (le_max_right ..)
      (max_le_max (sub_le_sub_right (neg_le_neg h) a) le_rfl))

theorem cap_dist (ha : 0 ≤ a) (hd : 0 < d) (y z w : ℝ) :
    |cap a d y z - cap a d y w| ≤ |z - w| := by
  rcases le_total 0 y with h | h
  · rw [cap_nonneg_side ha h, cap_nonneg_side ha h]
    exact (clip_dist hd (le_max_right ..) (le_max_right ..) (le_max_right ..)).trans
      (abs_max_sub_max_le_abs z w 0)
  · rw [cap_nonpos_side ha h, cap_nonpos_side ha h, neg_sub_neg, abs_sub_comm]
    refine (clip_dist hd (le_max_right ..) (le_max_right ..) (le_max_right ..)).trans ?_
    simpa only [neg_sub_neg, abs_sub_comm w z] using abs_max_sub_max_le_abs (-z) (-w) 0

theorem cap_sign (ha : 0 ≤ a) (hd : 0 < d) (y z : ℝ) :
    0 ≤ y * cap a d y z := by
  rcases le_total 0 y with h | h
  · rw [cap_nonneg_side ha h]
    exact mul_nonneg h (clip_nonneg hd (le_max_right ..) (le_max_right ..))
  · rw [cap_nonpos_side ha h]
    exact mul_nonneg_of_nonpos_of_nonpos h
      (neg_nonpos.mpr (clip_nonneg hd (le_max_right ..) (le_max_right ..)))

private theorem cap_pos_input {z : ℝ} (hd : 0 < d) (hz : 0 ≤ z) (a y : ℝ) :
    cap a d y z = clip d (max (y - a) 0) z := by
  rw [cap, max_eq_left hz, max_eq_right (neg_nonpos.mpr hz),
    clip_zero_right hd (le_max_right ..), sub_zero]

private theorem cap_neg_input {z : ℝ} (hd : 0 < d) (hz : z ≤ 0) (a y : ℝ) :
    cap a d y z = -clip d (max (-y - a) 0) (-z) := by
  rw [cap, max_eq_right hz, max_eq_left (neg_nonneg.mpr hz),
    clip_zero_right hd (le_max_right ..), zero_sub]

theorem cap_mem (_ha : 0 ≤ a) (hd : 0 < d) (y z : ℝ) :
    cap a d y z ∈ uIcc 0 z := by
  rcases le_total 0 z with h | h
  · rw [cap_pos_input hd h]
    exact mem_uIcc_of_le (clip_nonneg hd (le_max_right ..) h) (clip_le ..)
  · rw [cap_neg_input hd h]
    exact mem_uIcc_of_ge (le_neg.mpr (clip_le ..))
      (neg_nonpos.mpr (clip_nonneg hd (le_max_right ..) (neg_nonneg.mpr h)))

private theorem q_neg (t : ℝ) : q (-t) = q t := by
  simp only [q, abs_neg]

theorem cap_bound (ha : 0 ≤ a) (hd : 0 < d) (y z : ℝ) :
    d * q (cap a d y z) ≤ |y| := by
  rcases le_total 0 z with h | h
  · rw [cap_pos_input hd h]
    exact (clip_bound hd (le_max_right ..) h).trans
      (max_le ((sub_le_self y ha).trans (le_abs_self y)) (abs_nonneg y))
  · rw [cap_neg_input hd h, q_neg]
    exact (clip_bound hd (le_max_right ..) (neg_nonneg.mpr h)).trans
      (max_le ((sub_le_self (-y) ha).trans (neg_le_abs y)) (abs_nonneg y))

theorem cap_fix (ha : 0 ≤ a) (hd : 0 < d) {y z : ℝ}
    (hs : 0 ≤ y * z) (h : a + d * q z ≤ |y|) : cap a d y z = z := by
  rcases lt_trichotomy 0 z with hz | hz | hz
  · have hy : 0 ≤ y := by
      by_contra! hn
      exact (mul_neg_of_neg_of_pos hn hz).not_ge hs
    rw [abs_of_nonneg hy] at h
    rw [cap_pos_input hd hz.le]
    exact clip_fix hd (le_max_right ..) hz.le
      ((show d * q z ≤ y - a by linarith).trans (le_max_left ..))
  · rw [← hz, cap_zero ha hd]
  · have hy : y ≤ 0 := by
      by_contra! hn
      exact (mul_neg_of_pos_of_neg hn hz).not_ge hs
    rw [abs_of_nonpos hy] at h
    rw [cap_neg_input hd hz.le]
    have hz' : d * q (-z) ≤ max (-y - a) 0 := by
      rw [q_neg]
      exact (show d * q z ≤ -y - a by linarith).trans (le_max_left ..)
    rw [clip_fix hd (le_max_right ..) (neg_nonneg.mpr hz.le) hz', neg_neg]

private theorem clip_sandwich (hd : 0 < d) (hr : 0 ≤ r) (ht : 0 ≤ t)
    (hu : 0 ≤ u) (h : u ≤ clip d r t) : clip d r u = u :=
  clip_fix hd hr hu ((le_clip hd hr ht hu).mp h).2

theorem cap_sandwich (ha : 0 ≤ a) (hd : 0 < d) (y w : ℝ) {v : ℝ}
    (hv : v ∈ uIcc 0 (cap a d y w)) : cap a d y v = v := by
  rcases le_total 0 y with hy | hy
  · rw [cap_nonneg_side ha hy] at hv
    rw [uIcc_of_le (clip_nonneg hd (le_max_right ..) (le_max_right ..))] at hv
    rw [cap_pos_input hd hv.1]
    exact clip_sandwich hd (le_max_right ..) (le_max_right ..) hv.1 hv.2
  · rw [cap_nonpos_side ha hy] at hv
    rw [uIcc_of_ge (neg_nonpos.mpr (clip_nonneg hd (le_max_right ..) (le_max_right ..)))] at hv
    rw [cap_neg_input hd hv.2, clip_sandwich hd (le_max_right ..) (le_max_right ..)
      (neg_nonneg.mpr hv.2) (neg_le.mp hv.1), neg_neg]

end TopologyByExample.OpenProblems.Solutions.Carry
