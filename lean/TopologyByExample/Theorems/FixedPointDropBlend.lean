/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAxisMotion
public import TopologyByExample.Theorems.FixedPointDropProfile
import Mathlib.Tactic.Linarith

/-!
# A vertical drop with a cutoff on the base

A continuous weight interpolates between the identity and an
increasing downward shift. At full weight the prescribed height
moves strictly below zero. No vertical line moves upwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {E : Type} [MetricSpace E] [ProperSpace E] [Nonempty E]

/-- A downward motion with independently prescribed height and
cutoff weight on the base. -/
theorem drop_blend {A θ : E → ℝ} {M δ : ℝ} (ha : Continuous A)
    (hb : ∀ y, A y ∈ Icc 0 M) (ht : Continuous θ) (hw : ∀ y, θ y ∈ Icc 0 1) (hδ : 0 < δ) :
    ∃ H : Isotopy (ℝ × E), (∀ p, ∃ z ≤ p.1, H.map 1 p = (z, p.2)) ∧
      (∀ y, θ y = 1 → (H.map 1 (A y, y)).1 < 0) ∧
      ∀ t p, H.map t p ≠ p → 0 < θ p.2 ∧ -δ < p.1 ∧ p.1 < A p.2 + δ := by
  let f (p : ℝ × E) := p.1 + θ p.2 * (dropProfile δ (A p.2) p.1 - p.1)
  have ha' (y : E) : A y + 2 * δ ≠ 0 := ne_of_gt (by linarith [(hb y).1])
  have hf : Continuous f := by
    unfold f dropProfile
    fun_prop (disch := first | exact fun p ↦ ha' p.2 | exact fun _ ↦ hδ.ne')
  have hs (y : E) : StrictMono (fun z ↦ f (z, y)) :=
    strictMono_blend strictMono_id (dropProfile_strict hδ (hb y).1) ⟨θ y, hw y⟩
  have hbound (p) : |f p - p.1| ≤ M + 2 * δ := by
    unfold f
    rw [add_sub_cancel_left, abs_mul, abs_of_nonneg (hw p.2).1]
    exact (mul_le_of_le_one_left (abs_nonneg _) (hw p.2).2).trans
      ((dropProfile_bound hδ (hb p.2).1 _).trans (by linarith [(hb p.2).2]))
  obtain ⟨H, heq, hfix⟩ := axis_isotopy hf hs hbound
  refine ⟨H, fun p ↦ ⟨f p, ?_, heq p⟩, fun y hy ↦ ?_, fun t p hp ↦ ?_⟩
  · exact add_le_of_nonpos_right (mul_nonpos_of_nonneg_of_nonpos (hw p.2).1
      (sub_nonpos.mpr (dropProfile_le _ _ _)))
  · rw [heq]
    simpa [f, hy] using dropProfile_negative hδ (hb y).1
  have hne : f p ≠ p.1 := mt (hfix t p) hp
  refine ⟨(hw p.2).1.lt_of_ne ?_, lt_of_not_ge fun h ↦ hne ?_, lt_of_not_ge fun h ↦ hne ?_⟩
  · exact fun h ↦ hne (by simp [f, ← h])
  · simp [f, dropProfile_low hδ (hb p.2).1 h]
  simp [f, dropProfile_high hδ (hb p.2).1 h]

end TopologyByExample.FixedPointIndex.ChartStrip
