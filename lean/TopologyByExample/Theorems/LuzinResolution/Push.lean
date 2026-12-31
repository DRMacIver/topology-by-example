/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Lifts
public import TopologyByExample.Theorems.LuzinResolution.Cones
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FunProp

/-!
# Pushing the resolved prism off its axis

At positive time s we raise all heights below s² to s² and
change the signed displacement in proportion to the correction.
The resulting map retracts the space onto the remaining slab.
In a narrow cone the chosen coordinate is
preserved. Farther away the error is bounded by twice the time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {S : Set E}

/-- The additional height at time s. -/
noncomputable def rise (s : I) (p : Space E) : ℝ :=
  max 0 ((s : ℝ) ^ 2 - v p)

@[fun_prop] theorem continuous_rise :
    Continuous fun a : I × Space E ↦ rise a.1 a.2 := by
  unfold rise
  fun_prop

@[simp] theorem rise_zero (p : Space E) : rise 0 p = 0 := by
  simp [rise, nonneg_v p]

theorem rise_nonneg (s : I) (p : Space E) : 0 ≤ rise s p :=
  le_max_left _ _

theorem rise_le (s : I) (p : Space E) : rise s p ≤ (s : ℝ) ^ 2 :=
  max_le (sq_nonneg _) (sub_le_self _ (nonneg_v p))

namespace Correction

variable (A : Correction S)

theorem allowed (s : I) (p : Space E) :
    Good (t p, u p + rise s p * A.val (s, p), v p + rise s p) := by
  refine ⟨abs_t p, (abs_add_le _ _).trans (add_le_add (abs_u p) ?_), ?_⟩
  · rw [abs_mul, abs_of_nonneg (rise_nonneg _ _)]
    exact mul_le_of_le_one_right (rise_nonneg _ _) (A.bound _)
  · have h : (s : ℝ) ^ 2 ≤ 1 := by
      rw [sq]
      exact (mul_le_of_le_one_right s.property.1 s.property.2).trans s.property.2
    have h' : rise s p ≤ 1 - v p :=
      max_le (sub_nonneg.mpr (le_v p)) (sub_le_sub_right h _)
    change v p + rise s p ≤ 1
    linarith

/-- For positive time the prescribed base point has a unique lift. -/
noncomputable def push (s : I) (p : Space E) : Space E :=
  if s = 0 then p else up E _ (A.allowed s p)

@[simp] theorem push_zero (p : Space E) : A.push 0 p = p := by simp [push]

theorem t_push (s : I) (p : Space E) : t (A.push s p) = t p := by
  unfold push
  split <;> rfl

theorem u_push (s : I) (p : Space E) :
    u (A.push s p) = u p + rise s p * A.val (s, p) := by
  by_cases hs : s = 0
  · simp [hs]
  rw [push, ite_eq_right hs]
  rfl

theorem v_push (s : I) (p : Space E) : v (A.push s p) = v p + rise s p := by
  by_cases hs : s = 0
  · simp [hs]
  rw [push, ite_eq_right hs]
  rfl

/-- Every pushed point lies in the slab at height at least s². -/
theorem raised (s : I) (p : Space E) : (s : ℝ) ^ 2 ≤ v (A.push s p) := by
  rw [A.v_push, rise]
  linarith [le_max_right (0 : ℝ) ((s : ℝ) ^ 2 - v p)]

/-- Positive time moves all points away from the axis. -/
theorem positive (s : I) (hs : 0 < (s : ℝ)) (p : Space E) :
    0 < v (A.push s p) :=
  (sq_pos_of_pos hs).trans_le (A.raised s p)

/-- The push fixes the slab pointwise. -/
theorem fixed (s : I) (p : Space E) (hp : (s : ℝ) ^ 2 ≤ v p) : A.push s p = p := by
  rcases s.property.1.eq_or_lt with hs|hs
  · rw [show s = 0 from Subtype.ext hs.symm, A.push_zero]
  have hr : rise s p = 0 := max_eq_left (sub_nonpos.mpr hp)
  have hu : u (A.push s p) = u p := by rw [A.u_push, hr, zero_mul, add_zero]
  have hv : v (A.push s p) = v p := by rw [A.v_push, hr, add_zero]
  have hb : base (A.push s p) = base p := Prod.ext (A.t_push _ _) (Prod.ext hu hv)
  exact point_eq hb fun _ ↦ determined hb fun h ↦ (A.positive s hs p).ne' h.2

private theorem change_eq (s : I) (p : Space E) (x : E) :
    (v (A.push s p) + |t p - x|) * (z x (A.push s p) - z x p) =
      rise s p * (A.val (s, p) - z x p) := by
  have h := law x (A.push s p)
  rw [A.u_push, A.t_push] at h
  rw [mul_sub, h, A.v_push]
  linear_combination -(law x p)

/-- The uniform estimate near each selected site is what makes
the homotopy continuous at time zero. -/
theorem estimate {x : E} (hx : x ∈ S) :
    ∃ ε > 0, ∀ (s : I) (p : Space E), (s : ℝ) < ε →
      |z x (A.push s p) - z x p| ≤ 2 * (s : ℝ) := by
  obtain ⟨ε, he, hcore⟩ := A.agrees x hx
  refine ⟨ε, he, fun s p hsmall ↦ ?_⟩
  rcases s.property.1.eq_or_lt with hs | hs
  · have h : s = 0 := Subtype.ext hs.symm
    simp [h]
  have hd := add_pos_of_pos_of_nonneg (A.positive s hs p) (abs_nonneg (t p - x))
  refine le_of_mul_le_mul_left ?_ hd
  rw [← abs_of_pos hd, ← abs_mul, A.change_eq, abs_mul, abs_of_nonneg (rise_nonneg _ _),
    abs_of_pos hd]
  rcases le_or_gt |t p - x| (s : ℝ) with hc | hc
  · rw [hcore _ p hs hsmall hc, sub_self, abs_zero, mul_zero]
    exact mul_nonneg hd.le (by positivity)
  have hbound : |A.val (s, p) - z x p| ≤ 2 := by
    exact (abs_sub _ _).trans ((add_le_add (A.bound _) (abs_z _ _)).trans_eq (by norm_num))
  calc
    _ ≤ (s : ℝ) ^ 2 * 2 :=
      mul_le_mul (rise_le s p) hbound (abs_nonneg _) (sq_nonneg _)
    _ = (s : ℝ) * (2 * s) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (hc.le.trans (le_add_of_nonneg_left
      (nonneg_v _))) (by positivity)

end Correction

end TopologyByExample.LuzinResolution
