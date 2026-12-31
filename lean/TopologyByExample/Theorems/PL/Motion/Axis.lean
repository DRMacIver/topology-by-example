/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Ramp
import Mathlib.Tactic.Linarith

/-!
# Unfolding a line through two consecutive vertices

Keep the two signed vertex weights on a diamond of given radius. The
region where at least one weight is positive unfolds to a real interval.
Its two end segments continue the original edge past its vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.PL.Edge

/-- Distance along the extended edge, measured from the lower vertex. -/
def travel (l r : ℝ) : ℝ := r - 2 * min l 0

/-- The sum of the ordinary vertex weights as a function of position. -/
def depth (b u : ℝ) : ℝ := min b (min (b + u) (2 * b - u))

theorem le_depth {a b u : ℝ} :
    a ≤ depth b u ↔ a ≤ b ∧ a - b ≤ u ∧ u ≤ 2 * b - a := by
  rw [depth, le_min_iff, le_min_iff]
  constructor
  · rintro ⟨h, h', h''⟩
    exact ⟨h, by linarith, by linarith⟩
  · rintro ⟨h, h', h''⟩
    exact ⟨h, by linarith, by linarith⟩

private theorem depth_left {b u : ℝ} (hb : 0 ≤ b) (hu : u ≤ 0) :
    depth b u = b + u := by
  rw [depth, min_eq_left (show b + u ≤ 2 * b - u by linarith),
    min_eq_right (show b + u ≤ b by linarith)]

private theorem depth_middle {b u : ℝ} (hl : 0 ≤ u) (hr : u ≤ b) : depth b u = b :=
  min_eq_left (le_min (by linarith) (by linarith))

private theorem depth_right {b u : ℝ} (hb : 0 ≤ b) (hu : b ≤ u) :
    depth b u = 2 * b - u := by
  rw [depth, min_eq_right (show 2 * b - u ≤ b + u by linarith),
    min_eq_right (show 2 * b - u ≤ b by linarith)]

/-- The position and the total available mass recover both signed weights. -/
theorem unfold_travel {b l r : ℝ} (hm : |l| + |r| = b) (hp : 0 < max l 0 + max r 0) :
    depth b (travel l r) = max l 0 + max r 0 ∧
      b - |travel l r| = l ∧ b - |b - travel l r| = r := by
  have hb : 0 ≤ b := (add_nonneg (abs_nonneg _) (abs_nonneg _)).trans_eq hm
  rcases le_total 0 l with hl | hl
  · rw [abs_of_nonneg hl] at hm
    rw [travel, min_eq_right hl, mul_zero, sub_zero, max_eq_left hl]
    rcases le_total 0 r with hr | hr
    · rw [abs_of_nonneg hr] at hm
      rw [depth_middle hr (by linarith), abs_of_nonneg hr,
        abs_of_nonneg (show 0 ≤ b - r by linarith), max_eq_left hr]
      exact ⟨hm.symm, by linarith, by linarith⟩
    · rw [abs_of_nonpos hr] at hm
      rw [depth_left hb hr, abs_of_nonpos hr, abs_of_nonneg (show 0 ≤ b - r by linarith),
        max_eq_right hr]
      exact ⟨by linarith, by linarith, by linarith⟩
  · have hr : 0 < r := by
      by_contra! h
      rw [max_eq_right hl, max_eq_right h, add_zero] at hp
      exact hp.false
    rw [abs_of_nonpos hl, abs_of_pos hr] at hm
    rw [travel, min_eq_left hl, max_eq_right hl, max_eq_left hr.le,
      depth_right hb (by linarith), abs_of_nonneg (show 0 ≤ r - 2 * l by linarith),
      abs_of_nonpos (show b - (r - 2 * l) ≤ 0 by linarith)]
    exact ⟨by linarith, by linarith, by linarith⟩

/-- Every position of positive depth can be folded back to signed weights. -/
theorem exists_weights {b u : ℝ} (h : 0 < depth b u) :
    ∃ l r, |l| + |r| = b ∧ max l 0 + max r 0 = depth b u ∧ travel l r = u := by
  obtain ⟨hb, hl, hr⟩ := le_depth.mp h.le
  rcases le_total u 0 with hu | hu
  · have hx : 0 ≤ b + u := by linarith
    refine ⟨b + u, u, ?_⟩
    rw [depth_left hb hu, abs_of_nonneg hx, abs_of_nonpos hu, max_eq_left hx, max_eq_right hu,
      travel, min_eq_right hx]
    exact ⟨by linarith, by linarith, by linarith⟩
  rcases le_total u b with hu' | hu'
  · have hx : 0 ≤ b - u := by linarith
    refine ⟨b - u, u, ?_⟩
    rw [depth_middle hu hu', abs_of_nonneg hx, abs_of_nonneg hu, max_eq_left hx, max_eq_left hu,
      travel, min_eq_right hx]
    exact ⟨by linarith, by linarith, by linarith⟩
  · have hx : b - u ≤ 0 := by linarith
    have hy : 0 ≤ 2 * b - u := by linarith
    refine ⟨b - u, 2 * b - u, ?_⟩
    rw [depth_right hb hu', abs_of_nonpos hx, abs_of_nonneg hy, max_eq_right hx, max_eq_left hy,
      travel, min_eq_left hx]
    exact ⟨by linarith, by linarith, by linarith⟩

theorem travel_left {b l r : ℝ} (hm : |l| + |r| = b) (hl : 0 < l) (hr : r ≤ 0) :
    travel l r = l - b := by
  rw [travel, min_eq_right hl.le]
  rw [abs_of_pos hl, abs_of_nonpos hr] at hm
  linarith only [hm]

theorem travel_right {b l r : ℝ} (hm : |l| + |r| = b) (hl : l ≤ 0) (hr : 0 < r) :
    travel l r = 2 * b - r := by
  rw [travel, min_eq_left hl]
  rw [abs_of_nonpos hl, abs_of_pos hr] at hm
  linarith only [hm]

theorem travel_middle {l : ℝ} (hl : 0 < l) (r : ℝ) : travel l r = r := by
  rw [travel, min_eq_right hl.le, mul_zero, sub_zero]

end TopologyByExample.PL.Edge
