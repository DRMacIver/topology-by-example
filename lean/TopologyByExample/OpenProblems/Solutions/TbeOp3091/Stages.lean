/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3091.Peaks

/-!
# Successive compatible distances with prescribed balls

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3091

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Metric

variable {X : Type} [MetricSpace X]

/-- A pseudodistance continuous at the diagonal for the original neighborhoods. -/
structure Distance (X : Type) [TopologicalSpace X] where
  /-- Distance between two points. -/
  d : X → X → ℝ
  /-- The diagonal has distance zero. -/
  self : ∀ x, d x x = 0
  /-- Symmetry. -/
  symm : ∀ x y, d x y = d y x
  /-- Triangle inequality. -/
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  /-- Small balls around a point are neighborhoods in the given topology. -/
  near : ∀ x ε, 0 < ε → ∀ᶠ y in 𝓝 x, d x y < ε

private def original (X : Type) [MetricSpace X] : Distance X where
  d := dist
  self := dist_self
  symm := dist_comm
  triangle := dist_triangle
  near x ε h := by
    filter_upwards [ball_mem_nhds x h] with y hy
    exact (dist_comm x y) ▸ mem_ball.mp hy

private theorem small_cover (D : Distance X) {r : ℝ} (hr : 0 < r) :
    ∃ C : ColoredCover X, ∀ i, ∀ x ∈ C.U i, ∀ y ∈ C.U i, D.d x y < r := by
  apply colored_cover_exists (fun U ↦ ∀ x ∈ U, ∀ y ∈ U, D.d x y < r)
    (fun sub h x hx y hy ↦ h x (sub hx) y (sub hy))
  intro z
  refine ⟨{x | D.d z x < r / 2}, D.near z _ (half_pos hr), ?_⟩
  intro x hx y hy
  change D.d z x < r / 2 at hx
  change D.d z y < r / 2 at hy
  have h := D.triangle x z y
  rw [D.symm x z] at h
  linarith

/-- Radius imposed at the indicated stage. -/
@[expose] def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- All stage radii are positive. -/
theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- Later corrections have strictly smaller amplitude. -/
theorem radius_succ (n : ℕ) : radius (n + 1) < radius n := by
  unfold radius
  apply one_div_lt_one_div_of_lt (by positivity)
  push_cast
  linarith

/-- The cover selected for a prescribed distance and stage. -/
def nextCover (D : Distance X) (n : ℕ) : ColoredCover X := (small_cover D (radius_pos n)).choose

private def augment (D : Distance X) (n : ℕ) : Distance X where
  d x y := max (D.d x y) (radius n * gauge (nextCover D n) x y)
  self x := by simp [D.self, (gauge_spec _).2.1]
  symm x y := by rw [D.symm x y, (gauge_spec _).2.2.1 x y]
  triangle x y z := by
    let C := nextCover D n
    let r := radius n
    change max (D.d x z) (r * gauge C x z) ≤
      max (D.d x y) (r * gauge C x y) + max (D.d y z) (r * gauge C y z)
    refine max_le ((D.triangle x y z).trans (add_le_add (le_max_left ..) (le_max_left ..))) ?_
    have h := mul_le_mul_of_nonneg_left ((gauge_spec C).2.2.2.1 x y z) (radius_pos n).le
    rw [mul_add] at h
    exact h.trans (add_le_add (le_max_right ..) (le_max_right ..))
  near x ε he := by
    have hr := radius_pos n
    filter_upwards [D.near x ε he, (gauge_spec (nextCover D n)).2.2.2.2 x _ (div_pos he hr)]
      with y hy hg
    exact max_lt hy ((lt_div_iff₀' hr).mp hg)

/-- Finite-stage distances, starting with the original metric. -/
def stage (X : Type) [MetricSpace X] : ℕ → Distance X
  | 0 => original X
  | n + 1 => augment (stage X n) n

/-- The stage-zero distance is the original metric. -/
theorem zero_distance (x y : X) : (stage X 0).d x y = dist x y := by
  simp [stage, original]

/-- A step superimposes a bounded family of distance coordinates by taking a maximum. -/
theorem succ_distance (n : ℕ) (x y : X) : (stage X (n + 1)).d x y =
    max ((stage X n).d x y) (radius n * gauge (nextCover (stage X n) n) x y) := by
  simp [stage, augment]

/-- The new distance is strictly below the stage radius throughout its chosen open set. -/
theorem stage_ball (n : ℕ) (i : (nextCover (stage X n) n).I) (x : X) :
    (stage X (n + 1)).d ((nextCover (stage X n) n).center i) x < radius n ↔
      x ∈ (nextCover (stage X n) n).U i := by
  let C := nextCover (stage X n) n
  rw [succ_distance, max_lt_iff]
  have hh : radius n * gauge C (C.center i) x < radius n ↔ x ∈ C.U i := by
    convert (mul_lt_mul_iff_right₀ (radius_pos n)).trans (gauge_ball C i x) using 1
    simp
  exact ⟨fun h ↦ hh.mp h.2, fun hx ↦ ⟨(small_cover (stage X n) (radius_pos n)).choose_spec
    i _ (C.center_mem i) x hx, hh.mpr hx⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3091

