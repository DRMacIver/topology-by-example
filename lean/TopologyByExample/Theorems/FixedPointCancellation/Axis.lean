/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Side
public import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
public import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The expanding axis has contribution minus one

Model the germ sending the first coordinate to its double and
annihilating the others by the clipped interval map with slope two.
The two extra endpoint contributions give the desired sign.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open scoped unitInterval

variable {n : ℕ} {X : Type} [MetricSpace X] {e : D n → X}

/-- Point on the distinguished axis. -/
def axisPoint (n : ℕ) (s : ℝ) : D n := ((s, 0), 0)

@[simp] theorem axis_zero (n : ℕ) : axisPoint n 0 = 0 := rfl

theorem axis_mem (n : ℕ) (t : I) : axisPoint n (t.val - 1 / 2) ∈ closedBall 0 1 := by
  simp only [mem_closedBall_zero_iff, axisPoint, Prod.norm_def, norm_zero, max_le_iff,
    Real.norm_eq_abs, abs_le]
  have h := t.property
  exact ⟨⟨⟨by linarith [h.1], by linarith [h.2]⟩, zero_le_one⟩, zero_le_one⟩

/-- The expanding interval centred at the origin of a chart. -/
def axisInterval (he : IsOpenEmbedding e) : IntervalModel X where
  path := ⟨fun t ↦ e (axisPoint n (t.val - 1 / 2)), by
    apply he.continuous.comp
    unfold axisPoint; fun_prop⟩
  scalar := ⟨fun t ↦ 2 * t.val - 1 / 2, by fun_prop⟩
  ends := Or.inr (by norm_num)

theorem axis_locus (he : IsOpenEmbedding e) : (axisInterval he).locus = {e 0} := by
  apply Set.Subset.antisymm
  · rintro _ ⟨t, ht, rfl⟩
    change 2 * t.val - 1 / 2 = t.val at ht
    change e (axisPoint n (t.val - 1 / 2)) = e 0
    rw [show t.val - 1 / 2 = 0 by linarith, axis_zero]
  · apply singleton_subset_iff.mpr
    refine ⟨⟨1 / 2, by norm_num, by norm_num⟩, ?_, ?_⟩
    · change (2 : ℝ) * (1 / 2) - 1 / 2 = 1 / 2
      norm_num
    change e (axisPoint n (1 / 2 - 1 / 2)) = _
    rw [sub_self, axis_zero]

theorem axis_charge [CompactSpace X] [CWComplexSpace X] (J : Lefschetz.Index X)
    (he : IsOpenEmbedding e) {f : C(X, X)}
    (hf : ∀ᶠ y in 𝓝 0, f (e y) = e (axisPoint n (2 * y.1.1))) :
    J.eval {e 0} f = -1 := by
  obtain ⟨w, hw⟩ := inverse_on_compact he (isCompact_closedBall (0 : D n) 1)
  let c : C(X, ℝ) := ⟨fun x ↦ 2 * (w x).1.1 + 1 / 2, by fun_prop⟩
  have hm : (axisInterval he).Realized f := by
    refine ⟨c, fun t ↦ ?_, ?_⟩
    · change 2 * (w (e (axisPoint n (t.val - 1 / 2)))).1.1 + 1 / 2 = 2 * t.val - 1 / 2
      rw [hw _ (axis_mem n t)]
      change 2 * (t.val - 1 / 2) + 1 / 2 = _
      ring
    · rw [axis_locus]
      rintro _ rfl
      rw [← he.map_nhds_eq, Filter.EventuallyEq, Filter.eventually_map]
      have ht : ∀ᶠ y : D n in 𝓝 0, (2 * y.1.1 + 1 / 2 : ℝ) ∈ Ioo 0 1 := by
        have h : Continuous fun y : D n ↦ 2 * y.1.1 + 1 / 2 := by fun_prop
        exact h.continuousAt.eventually (isOpen_Ioo.eventually_mem (by norm_num))
      filter_upwards [ht, hf, closedBall_mem_nhds (0 : D n) zero_lt_one] with y hy h hy'
      change f (e y) = e (axisPoint n ((clamp (2 * (w (e y)).1.1 + 1 / 2)).val - 1 / 2))
      have hi : (clamp (2 * y.1.1 + 1 / 2)).val = 2 * y.1.1 + 1 / 2 :=
        congrArg Subtype.val (clamp_val ⟨_, hy.1.le, hy.2.le⟩)
      rw [hw _ hy', hi, add_sub_cancel_right, h]
  have h := hm.index J
  have h₀ : (axisInterval he).scalar 0 < 0 := by
    change (2 : ℝ) * 0 - 1 / 2 < 0
    norm_num
  rwa [axis_locus, IntervalModel.weight, ite_eq_left h₀, Int.cast_neg, Int.cast_one] at h

end TopologyByExample.FixedPointIndex.Cancellation
