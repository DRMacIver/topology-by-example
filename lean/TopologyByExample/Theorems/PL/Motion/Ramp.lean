/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Order.Hom.Set
import Mathlib.Algebra.Order.Group.MinMax
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Sliding along an interval with a bound on the displacement

The height above the nearer end, truncated at a prescribed ceiling,
is a nonnegative function of Lipschitz constant one. Shift by a fraction
of this height. The slide tapers to zero at the ends, also when the
interval degenerates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL

/-- The lesser of a ceiling and the distance to the exterior, clipped at zero. -/
def ramp (a b d x : ℝ) : ℝ := max 0 (min d (min (x - a) (b - x)))

theorem ramp_nonneg (a b d x : ℝ) : 0 ≤ ramp a b d x := le_max_left _ _

theorem ramp_pos {a b d x : ℝ} : 0 < ramp a b d x ↔ 0 < d ∧ a < x ∧ x < b := by
  simp [ramp, lt_min_iff, sub_pos]

theorem ramp_le (a b x : ℝ) {d : ℝ} (hd : 0 ≤ d) : ramp a b d x ≤ d :=
  max_le hd (min_le_left _ _)

theorem ramp_zero {a b d x : ℝ} (h : d ≤ 0 ∨ x ≤ a ∨ b ≤ x) : ramp a b d x = 0 := by
  refine le_antisymm (not_lt.mp fun hp ↦ ?_) (ramp_nonneg ..)
  obtain ⟨hd, ha, hb⟩ := ramp_pos.mp hp
  exact h.elim hd.not_ge fun hx ↦ hx.elim ha.not_ge hb.not_ge

theorem abs_ramp_sub_ramp_le (a b d x y : ℝ) :
    |ramp a b d x - ramp a b d y| ≤ |x - y| := by
  refine (abs_max_sub_max_le_max ..).trans (max_le ?_
    ((abs_min_sub_min_le_max ..).trans (max_le ?_ ((abs_min_sub_min_le_max ..).trans ?_))))
  · simp
  · simp
  · rw [sub_sub_sub_cancel_right, sub_sub_sub_cancel_left, abs_sub_comm y x, max_self]

/-- A slide whose displacement is proportional to the height of the ramp. -/
def slide (a b d k x : ℝ) : ℝ := x + k * ramp a b d x

@[fun_prop]
theorem continuous_slide {Z : Type*} [TopologicalSpace Z] {a b d k x : Z → ℝ}
    (ha : Continuous a) (hb : Continuous b) (hd : Continuous d) (hk : Continuous k)
    (hx : Continuous x) :
    Continuous fun z ↦ slide (a z) (b z) (d z) (k z) (x z) :=
  hx.add (hk.mul (continuous_const.max (hd.min ((hx.sub ha).min (hb.sub hx)))))

theorem slide_eq {a b d x : ℝ} (k : ℝ) (h : d ≤ 0 ∨ x ≤ a ∨ b ≤ x) :
    slide a b d k x = x := by rw [slide, ramp_zero h, mul_zero, add_zero]

theorem slide_strictMono (a b d : ℝ) {k : ℝ} (hk : |k| < 1) :
    StrictMono (slide a b d k) := by
  intro x y hxy
  have h : |k * (ramp a b d x - ramp a b d y)| < y - x := by
    rw [abs_mul]
    refine (mul_le_mul_of_nonneg_left (abs_ramp_sub_ramp_le ..) (abs_nonneg k)).trans_lt ?_
    rw [abs_of_neg (sub_neg.mpr hxy), neg_sub]
    exact mul_lt_of_lt_one_left (sub_pos.mpr hxy) hk
  rw [mul_sub] at h
  unfold slide
  linarith only [(abs_lt.mp h).2]

theorem slide_surjective (a b d k : ℝ) : Surjective (slide a b d k) := by
  intro y
  by_cases hy : y ∈ Icc a b
  · have hc : Continuous (slide a b d k) := by fun_prop
    have hm : y ∈ Icc (slide a b d k a) (slide a b d k b) := by
      rw [slide_eq k (.inr (.inl le_rfl)), slide_eq k (.inr (.inr le_rfl))]
      exact hy
    obtain ⟨x, -, hx⟩ := intermediate_value_Icc (hy.1.trans hy.2) hc.continuousOn hm
    exact ⟨x, hx⟩
  · exact ⟨y, slide_eq k (.inr (or_iff_not_imp_left.mpr fun h ↦
      le_of_not_gt fun h' ↦ hy ⟨(lt_of_not_ge h).le, h'.le⟩))⟩

end TopologyByExample.PL
