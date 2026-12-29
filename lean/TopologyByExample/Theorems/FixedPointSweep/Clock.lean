/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Event
public import TopologyByExample.Theorems.FixedPointLinearRow
import Mathlib.Tactic.Linarith

/-!
# Separating finitely many event times by a linear functional

Tilt the time labels by a small linear functional of the spatial
output. For two events in different positions only one value of
the functional on their difference is forbidden.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}

/-- Relabel time while keeping spatial coordinates. -/
def relabel (d : V m → ℝ) (z : E m) : E m := (z.1, z.2 + d z.1)

theorem separating_row {T : Set (E m)} (ht : T.Finite) {η : ℝ} (hη : 0 < η) :
    ∃ d : V m →L[ℝ] ℝ, ‖d‖ < η ∧ InjOn (fun z ↦ (relabel d z).2) T := by
  let J := {p ∈ T ×ˢ T | p.1.1 ≠ p.2.1}
  have hj : J.Finite := (ht.prod ht).sep _
  let := hj.to_subtype
  obtain ⟨d, hd, h⟩ := exists_small_row (fun p : J ↦ p.val.1.1 - p.val.2.1)
    (fun p ↦ p.val.2.2 - p.val.1.2) (fun p ↦ sub_ne_zero.mpr p.property.2) hη
  refine ⟨d, hd, ?_⟩
  intro z hz w hw he
  change z.2 + d z.1 = w.2 + d w.1 at he
  by_cases e : z.1 = w.1
  · rw [e] at he
    exact Prod.ext e (add_right_cancel he)
  apply False.elim
  apply h ⟨(z, w), ⟨hz, hw⟩, e⟩
  change d (z.1 - w.1) = w.2 - z.2
  rw [map_sub]
  linarith

theorem event_bound {k : ℕ} (hz : z ∈ events R P Q k) : ‖z.1‖ ≤ 1 / 4 := by
  obtain ⟨_, _, _, _, _, _, h⟩ := hz
  exact h.2

/-- Clip a time offset symmetrically. -/
def limitTime (a : ℝ) (t : ℝ) := max (-a) (min a t)

theorem limitTime_bound {a : ℝ} (ha : 0 < a) (t : ℝ) : |limitTime a t| ≤ a :=
  abs_le.mpr ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

theorem limitTime_eq {a : ℝ} (ha : 0 < a) {d : V m →L[ℝ] ℝ}
    (hd : ‖d‖ < a) (hx : ‖x‖ ≤ 1 / 4) : limitTime a (d x) = d x := by
  have h : |d x| ≤ a := by
    rw [← Real.norm_eq_abs]
    exact (d.le_opNorm x).trans ((mul_le_mul hd.le hx (norm_nonneg x) ha.le).trans
      (by linarith))
  rw [limitTime, min_eq_right (abs_le.mp h).2, max_eq_right (abs_le.mp h).1]

end TopologyByExample.FixedPointIndex.Sweep
