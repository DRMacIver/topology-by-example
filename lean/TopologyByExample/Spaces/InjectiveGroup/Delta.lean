/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Energy
import Mathlib.Tactic.Linarith

/-!
# Variation of the increments

Apply the squared-error identity to the signed difference of two cylinders.
The sum of the squared changes of the increments is bounded by the mean
absolute difference of the original functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

theorem error_initial {m : ℕ} {h g : Stream → ℝ} (hp : Prefix m h) (hq : Prefix m g)
    (hh : ∀ v, h v ∈ Icc 0 1) (hg : ∀ v, g v ∈ Icc 0 1) :
    error (fun v ↦ h v - g v) 0 ∈ Icc (-1) (avg (fun v ↦ |h v - g v|)) := by
  have ha := hp.map₂ hq (· - ·)
  have he : ∀ v, (proj 0 (fun w ↦ h w - g w) v) ^ 2 ∈ Icc 0 1 := by
    intro v
    rw [proj_sub]
    exact sq_diff_mem (proj_bounds hh _ _) (proj_bounds hg _ _)
  rw [error_eq ha]
  have hl := avg.bounds _ _ _ he
  constructor
  · have hm := avg.bounds (fun v ↦ (h v - g v) ^ 2) 0 1
      fun v ↦ sq_diff_mem (hh v) (hg v)
    linarith only [hl.2, hm.1]
  · refine (sub_le_self _ hl.1).trans ?_
    exact avg.mono (a := 0) (b := 1) (fun _ ↦ sq_nonneg _)
      (fun v ↦ abs_le_one (hh v) (hg v)) fun v ↦ sq_abs_le (hh v) (hg v)

theorem sum_inc_diff {m : ℕ} {h g : Stream → ℝ} (hp : Prefix m h) (hq : Prefix m g) :
    ∑ i ∈ Finset.range m, avg (fun v ↦ (increment h i v - increment g i v) ^ 2) =
      error (fun v ↦ h v - g v) 0 := by
  have ha := hp.map₂ hq (· - ·)
  have he (i : ℕ) := error_step ha i
  simp only [increment_sub] at he
  simp_rw [← he]
  rw [Finset.sum_range_sub', error_zero ha, sub_zero]

namespace Cylinder

variable {B : Base}

/-- Mean squared change in a single increment. -/
def variation (h g : Cylinder B) (n : ℕ) : ℝ :=
  B.total fun x ↦ (h.delta n x - g.delta n x) ^ 2

theorem sum_variation (h g : Cylinder B) {m : ℕ} (hp : h.length ≤ m) (hq : g.length ≤ m) :
    ∑ i ∈ Finset.range m, h.variation g i ≤ dist h g := by
  let D (u : B.X) := error (fun v ↦ h.row u v - g.row u v) 0
  have he : ∑ i ∈ Finset.range m, h.variation g i = B.mean D := by
    let s (i : ℕ) (u : B.X) := avg (fun v ↦
      (increment (h.row u) i v - increment (g.row u) i v) ^ 2)
    change ∑ i ∈ Finset.range m, B.mean (s i) = _
    rw [← B.mean.sum]
    exact B.mean.congr fun u ↦ sum_inc_diff ((h.row_prefix u).mono hp) ((g.row_prefix u).mono hq)
  rw [he, dist_rows]
  have hl (u : B.X) := error_initial ((h.row_prefix u).mono hp) ((g.row_prefix u).mono hq)
    (h.row_mem u) (g.row_mem u)
  exact B.mean.mono (a := -1) (b := 1) (fun u ↦ (hl u).1)
    (fun u ↦ (avg.bounds _ 0 1 fun v ↦
      ⟨abs_nonneg _, abs_le_one (h.row_mem u v) (g.row_mem u v)⟩).2) fun u ↦ (hl u).2

end Cylinder
end
end TopologyByExample.InjectiveGroup
