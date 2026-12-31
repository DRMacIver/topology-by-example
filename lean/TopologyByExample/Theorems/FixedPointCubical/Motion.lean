/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Invert
public import TopologyByExample.Theorems.FixedPointCubical.Fine
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.Positivity

/-!
# Small Lipschitz motions in sheet coordinates

A bounded displacement field evaluated in the three real
coordinates has a unique nearby lift along the sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}

/-- A bounded Lipschitz displacement field on the sheets. -/
structure VectorField (w : X → Pt) : Prop where
  bound (x : X) : ‖w x‖ ≤ 1
  lip : ∃ k > 0, ∀ x y, dist (w x) (w y) ≤ k * dist x y

/-- Lift the coordinate perturbation at a fixed time. -/
def move (π : X → Pt) (w : X → Pt) (t : ℝ) (x : X) : X :=
  pick π x (π x + t • w x)

theorem VectorField.bound_dist (h : VectorField w) (ht : 0 < t) (x : X) (a : Pt) :
    dist (a + t • w x) a ≤ t := by
  rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos ht]
  exact mul_le_of_le_one_right ht.le (h.bound x)

theorem VectorField.at_chart (h : VectorField w) (hc : ChartAt π x r)
    (ht : 0 < t) (hr : t < r) :
    π (move π w t x) = π x + t • w x ∧ dist (move π w t x) x ≤ t := by
  have he := h.bound_dist ht x (π x)
  obtain ⟨ha, hb⟩ := hc.pick_spec (mem_ball.mpr (he.trans_lt hr))
  exact ⟨ha, hb.trans_le he⟩

theorem scale_lip (hl : ∀ x y, dist (w x) (w y) ≤ k * dist x y)
    (ht : 0 < t) (x y : X) : dist (t • w x) (t • w y) ≤ (t * k) * dist x y := by
  rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos ht, ← dist_eq_norm,
    mul_assoc]
  exact mul_le_mul_of_nonneg_left (hl x y) ht.le

theorem VectorField.motion_near (h : VectorField w) (hc : ChartAt π x r)
    (ht : 0 < t) (hr : 2 * t < r) :
    ∀ᶠ y in 𝓝 x, move π w t y = pick π x (π y + t • w (pick π x (π y))) := by
  filter_upwards [ball_mem_nhds x ht] with y hy
  rw [mem_ball] at hy
  have hu := hc.within (half_pos hc.pos) (show dist y x + r / 2 ≤ r by linarith)
  obtain ⟨he, hd⟩ := h.at_chart hu ht (by linarith)
  have hv : move π w t y ∈ ball x r := mem_ball.mpr
    (by linarith [dist_triangle (move π w t y) y x])
  rw [hc.pick_apply (mem_ball.mpr (show dist y x < r by linarith)), ← he, hc.pick_apply hv]

end TopologyByExample.FixedPointIndex.Cubical
