/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Subdivision
public import TopologyByExample.Spaces.OdSpace.Paths

/-!
# Real parametrisations of the traversals

On a full arm the last endpoint has radius two. On a previously
truncated arm it instead has radius one plus the old parameter. Lift
the traversals to continuous real functions to permit composition
without further reparametrisation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

open Set Topology TopologyByExample.OdSpace

variable {n : ℕ} {v : ℝ}

/-- Position of a subdivision vertex on the input arm of radius 1+v. -/
def position (n : ℕ) (v : ℝ) (k : ℕ) : ℝ :=
  if k = 2 * n + 2 then 1 + v else cut n k

@[simp] theorem position_first (n : ℕ) (v : ℝ) : position n v 0 = 0 := by
  simp [position]

@[simp] theorem position_last (n : ℕ) (v : ℝ) : position n v (2 * n + 2) = 1 + v := by
  simp [position]

private theorem segment_lift (i : Fin (n + 1)) (hv : v ∈ Icc 0 1) (s : Segment n) :
    Lift i s.arm (position n v s.start) (position n v s.finish) v (s.radius i v) := by
  cases s with
  | first =>
    rw [Segment.start, Segment.finish, position_first, position, ite_eq_right (by omega)]
    exact lift_first i hv
  | up q =>
    have h := lift_left i q.succ (Fin.succ_ne_zero q) hv
    rw [Fin.val_succ, show 2 * (q.val + 1) - 1 = 2 * q.val + 1 by omega] at h
    rw [Segment.start, Segment.finish, position, ite_eq_right (by omega), position,
      ite_eq_right (by omega)]
    exact h
  | down q =>
    have h := lift_right i q.succ (Fin.succ_ne_zero q) hv
    rw [Fin.val_succ, show 2 * (q.val + 1) + 1 = 2 * q.val + 3 by omega] at h
    rw [Segment.start, Segment.finish, position, ite_eq_right (by omega), position,
      ite_eq_right (by omega)]
    exact h
  | last =>
    rw [Segment.start, Segment.finish, position_last, position, ite_eq_right (by omega)]
    exact lift_last i hv

private theorem rescale {i j : Fin (n + 1)} {s t w : ℝ} (hw : 0 ≤ w)
    (h : Lift i j s t v w) : ∃ f : C(ℝ, ℝ), f 0 = s ∧ f (1 + w) = t ∧
      (∀ r, f r ∈ Icc 0 (1 + v)) ∧
      ∀ r ∈ Icc 0 (1 + w), bond (leg i (f r)) = leg j r := by
  obtain ⟨g, hg, h₀, h₁, hm, he⟩ := h
  have hp : 0 < 1 + w := by positivity
  let param (r : ℝ) : unitInterval := projIcc 0 1 zero_le_one (r / (1 + w))
  have hc : Continuous param := continuous_projIcc.comp (continuous_id.div_const _)
  have h0 : param 0 = 0 := by simp [param]
  have h1 : param (1 + w) = 1 := by simp [param, div_self hp.ne']
  refine ⟨⟨_, hg.comp hc⟩, (congrArg g h0).trans h₀, (congrArg g h1).trans h₁,
    fun _ ↦ hm _, fun r hr ↦ ?_⟩
  change bond (leg i (g (param r))) = _
  have hr' : r / (1 + w) ∈ Icc 0 1 :=
    ⟨div_nonneg hr.1 hp.le, (div_le_one hp).mpr hr.2⟩
  rw [he]
  simp only [param, projIcc_of_mem _ hr', div_mul_cancel₀ _ hp.ne']

/-- Reparametrise a single segment by output radius. -/
theorem traversal (i : Fin (n + 1)) (hv : v ∈ Icc 0 1) (s : Segment n) :
    ∃ f : C(ℝ, ℝ), f 0 = position n v s.start ∧ f (1 + s.radius i v) = position n v s.finish ∧
      (∀ r, f r ∈ Icc 0 (1 + v)) ∧
      ∀ r ∈ Icc 0 (1 + s.radius i v), bond (leg i (f r)) = leg s.arm r := by
  refine rescale ?_ (segment_lift i hv s)
  cases s with
  | first => exact zero_le_one
  | up | down => exact (peak_valid i).1
  | last => exact hv.1

end TopologyByExample.OdExpansion
