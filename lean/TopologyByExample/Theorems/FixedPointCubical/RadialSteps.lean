/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Column

/-!
# Summing local differences on radial paths

For two nearby endpoints compare equally spaced subdivisions of
the radial segments. The local addition law is needed only on
small balls around the first segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Radial

open Metric Set Filter
open scoped Topology

variable {x y z : Pt} {k n : ℕ} {r : ℝ} {d : Pt → Pt → Bit} {U : Set Pt}

/-- The addition law on one neighbourhood. -/
def Law (d : Pt → Pt → Bit) (U : Set Pt) : Prop :=
  ∀ ⦃x y z : Pt⦄, x ∈ U → y ∈ U → z ∈ U → d x y + d y z = d x z

/-- The subdivision point after k of n steps. -/
def knot (n : ℕ) (x : Pt) (k : ℕ) : Pt := (k / (n : ℝ)) • x

/-- The sum along a partial radial subdivision. -/
def pathSum (d : Pt → Pt → Bit) (n : ℕ) (x : Pt) : ℕ → Bit
  | 0 => 0
  | k + 1 => pathSum d n x k + d (knot n x k) (knot n x (k + 1))

theorem Law.zero (h : Law d U) (hx : x ∈ U) : d x x = 0 :=
  (bit_double _).symm.trans (h hx hx hx) |>.symm

theorem knot_end (hn : 0 < n) (x : Pt) : knot n x n = x := by
  rw [knot, div_self (by positivity), one_smul]

theorem knot_bound (hn : 0 < n) (hk : k ≤ n) (x : Pt) : ‖knot n x k‖ ≤ ‖x‖ := by
  rw [knot, norm_smul, Real.norm_of_nonneg (by positivity)]
  exact mul_le_of_le_one_left (norm_nonneg _)
    ((div_le_one (by positivity : 0 < (n : ℝ))).mpr (by exact_mod_cast hk))

theorem knot_dist (hn : 0 < n) (hk : k ≤ n) (x y : Pt) :
    dist (knot n x k) (knot n y k) ≤ dist x y := by
  rw [dist_eq_norm, dist_eq_norm, knot, knot, ← smul_sub]
  exact knot_bound hn hk _

theorem step_dist (k n : ℕ) (x : Pt) :
    dist (knot n x (k + 1)) (knot n x k) = ‖x‖ / n := by
  rw [dist_eq_norm, knot, knot, ← sub_smul, ← sub_div, Nat.cast_add, Nat.cast_one,
    add_sub_cancel_left, norm_smul, Real.norm_of_nonneg (by positivity)]
  ring

theorem path_compare (hn : 0 < n) (hh : ‖x‖ / n < r / 2) (hy : dist y x < r / 2)
    (hl : ∀ z ∈ closedBall 0 ‖x‖, Law d (ball z r)) (hk : k ≤ n) :
    pathSum d n x k + d (knot n x k) (knot n y k) = pathSum d n y k := by
  have hr : 0 < r := by linarith [dist_nonneg (x := y) (y := x)]
  induction k with
  | zero =>
    have hz : (0 : Pt) ∈ closedBall 0 ‖x‖ := mem_closedBall_self (norm_nonneg _)
    simpa only [knot, Nat.cast_zero, zero_div, zero_smul, pathSum, zero_add]
      using (hl _ hz).zero (mem_ball_self hr)
  | succ k ih =>
    have hk' := Nat.le_of_succ_le hk
    have h := hl _ (mem_closedBall_zero_iff.mpr (knot_bound hn hk' x))
    have h₁ := mem_ball_self hr (x := knot n x k)
    have h₂ : knot n y k ∈ ball (knot n x k) r :=
      mem_ball.mpr ((knot_dist hn hk' y x).trans_lt (by linarith))
    have h₃ : knot n x (k + 1) ∈ ball (knot n x k) r := by
      rw [mem_ball, step_dist]
      linarith
    have h₄ : knot n y (k + 1) ∈ ball (knot n x k) r := by
      rw [mem_ball]
      linarith [knot_dist hn hk y x, step_dist k n x,
        dist_triangle (knot n y (k + 1)) (knot n x (k + 1)) (knot n x k)]
    rw [pathSum, pathSum, add_assoc, h h₁ h₃ h₄, ← h h₁ h₂ h₄, ← add_assoc, ih hk']

end TopologyByExample.FixedPointIndex.Cubical.Radial
