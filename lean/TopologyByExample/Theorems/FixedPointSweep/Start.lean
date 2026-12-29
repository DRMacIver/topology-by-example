/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Route
public import TopologyByExample.Theorems.FixedPointSweep.Cutoff
import Mathlib.Tactic.Linarith

/-!
# The initial sweep across a central ball

Start with a translation of maximum norm one sixteenth, truncated in
space and time. Taking the lesser of the two cutoffs keeps the joint
maps piecewise affine.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- Progress of the initial translation. -/
def progress (p : E m) := min (clip (2 * p.2 - 1 / 2)) (cap p.1)

theorem progress_rules (m : ℕ) : Rules univ (progress (m := m)) :=
  let hi := Rules.identity (univ : Set (E m))
  (((Rules.mul 2 hi.snd).sub (Rules.const _ (1 / 2))).clip).minimum
    ((cap_rules m).after hi.fst)

theorem progress_start {t : ℝ} (h : t ≤ 1 / 4) (x : V m) : progress (x, t) = 0 := by
  have he : clip (2 * t - 1 / 2) = 0 :=
    max_eq_left ((min_le_right _ _).trans (by linarith))
  exact (congrArg (fun r ↦ min r (cap x)) he).trans (min_eq_left (cap_mem x).1)

theorem progress_end {t : ℝ} (h : 3 / 4 ≤ t) (x : V m) : progress (x, t) = cap x := by
  have he : clip (2 * t - 1 / 2) = 1 := by
    rw [clip, min_eq_left (show 1 ≤ 2 * t - 1 / 2 by linarith), max_eq_right zero_le_one]
  exact (congrArg (fun r ↦ min r (cap x)) he).trans (min_eq_right (cap_mem x).2)

theorem progress_le (x y : E m) : |progress x - progress y| ≤ 8 * dist x y := by
  have h := abs_le.mp ((cap_estimate x.1 y.1).trans
    (mul_le_mul_of_nonneg_left (show dist x.1 y.1 ≤ dist x y by
      rw [Prod.dist_eq]; exact le_max_left _ _) (by norm_num)))
  have h' : dist x.2 y.2 ≤ dist x y := by rw [Prod.dist_eq]; exact le_max_right _ _
  rw [Real.dist_eq, abs_le] at h'
  have hc := abs_le.mp ((clip_estimate (2 * x.2 - 1 / 2) (2 * y.2 - 1 / 2)).trans
    (by rw [abs_le]; constructor <;> linarith : _ ≤ 8 * dist x y))
  unfold progress
  rw [abs_le, min_def, min_def]
  split_ifs <;> constructor <;> linarith

theorem initial_shift {v : V m} (hv : ‖v‖ = 1 / 16) :
    ∃ e : E m ≃ₜ E m, ∀ z, e z = z + progress z • (v, (0 : ℝ)) := by
  apply perturb
  intro x y
  have hd : ‖(v, (0 : ℝ))‖ = 1 / 16 := by
    rw [Prod.norm_def, norm_zero, max_eq_left (norm_nonneg _), hv]
  rw [dist_eq_norm, ← sub_smul, norm_smul, hd, Real.norm_eq_abs]
  linarith [progress_le x y]

end TopologyByExample.FixedPointIndex.Sweep
