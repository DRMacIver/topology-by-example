/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Variance
import Mathlib.Tactic.Linarith

/-!
# Bounding the error at a single rounding level

The mean square difference from a threshold of mean `p` is `p * (1 - p)`.
An exact pointwise identity for binary outputs then bounds the absolute
rounding error in terms of the projection error and a measure of fractionality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- Vanishes at the endpoints of the unit interval. -/
def defect (x : ℝ) : ℝ := x - x ^ 2

theorem defect_mem {x : ℝ} (hx : x ∈ Icc 0 1) : defect x ∈ Icc 0 1 := by
  unfold defect
  constructor <;> nlinarith [hx.1, hx.2]

theorem defect_lip {x y : ℝ} (hx : x ∈ Icc 0 1) (hy : y ∈ Icc 0 1) :
    defect x - defect y ≤ |x - y| := by
  unfold defect
  rcases le_total y x with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    nlinarith [hy.1]
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    nlinarith [hx.2, hy.2]

variable {m : ℕ} {h : Stream → ℝ}

theorem avg_sq_binary (hh : ∀ v, h v ∈ Icc 0 1) (n : ℕ) :
    avg (fun v ↦ (proj n h v - binary n h v) ^ 2) =
      avg (fun v ↦ defect (proj n h v)) := by
  have hb := binary_prefix n h
  have he := avg_mul_proj hb (proj_prefix n h)
  rw [proj_binary hh] at he
  have ha := avg_proj hb n
  rw [proj_binary hh] at ha
  have hs (v : Stream) : (proj n h v - binary n h v) ^ 2 =
      binary n h v + (proj n h v * proj n h v) - 2 * (proj n h v * binary n h v) := by
    rcases binary_zero_or_one n h v with h | h <;> rw [h] <;> ring
  simp only [hs, defect, sq, avg.sub, avg.add, avg.scale, he, ha]
  ring

theorem abs_binary_le {x p b : ℝ} (hx : x ∈ Icc 0 1) (hb : b = 0 ∨ b = 1) :
    |x - b| ≤ defect x + 2 * (x - p) ^ 2 + 2 * (p - b) ^ 2 := by
  have he : |x - b| = defect x + (x - b) ^ 2 := by
    rcases hb with rfl | rfl
    · rw [sub_zero, abs_of_nonneg hx.1, defect]
      ring
    · rw [abs_of_nonpos (sub_nonpos.mpr hx.2), defect]
      ring
  rw [he]
  nlinarith only [sq_nonneg (x - 2 * p + b)]

theorem binary_error (hh : ∀ v, h v ∈ Icc 0 1) (hp : Prefix m h) (n : ℕ) :
    avg (fun v ↦ |h v - binary n h v|) ≤
      3 * avg (fun v ↦ defect (h v)) + 4 * error h n := by
  have hs : avg (fun v ↦ |h v - binary n h v|) ≤
      avg (fun v ↦ defect (h v) + 2 * (h v - proj n h v) ^ 2 +
        2 * (proj n h v - binary n h v) ^ 2) := by
    refine avg.mono (a := 0) (b := 5) (fun _ ↦ abs_nonneg _) ?_ fun v ↦
      abs_binary_le (hh v) (binary_zero_or_one n h v)
    intro v
    linarith only [(defect_mem (hh v)).2, (sq_diff_mem (hh v) (proj_bounds hh n v)).2,
      (sq_diff_mem (proj_bounds hh n v) (binary_mem n h v)).2]
  rw [avg.add, avg.add, avg.scale, avg.scale, avg_sq_binary hh] at hs
  have he : avg (fun v ↦ defect (proj n h v)) = avg (fun v ↦ defect (h v)) + error h n := by
    simp only [defect, avg.sub, avg_proj hp, error_eq hp]
    ring
  rw [he] at hs
  unfold error at *
  linarith only [hs]

end
end TopologyByExample.InjectiveGroup
