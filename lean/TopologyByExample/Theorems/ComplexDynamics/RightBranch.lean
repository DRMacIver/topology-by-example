/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
public import Mathlib.Analysis.Complex.SqrtDeriv

/-!
# A backward orbit in the right half-plane

For a quadratic with critical value in the closed left half-plane the positive square
root gives a global inverse branch on the open right half-plane. Each finite backward
orbit varies continuously in the critical value and the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function

namespace TopologyByExample

/-- The principal inverse, used on the right of the critical value. -/
def quadraticRightBranch (c w : ℂ) : ℂ := Complex.sqrt (w - c)

variable {c w : ℂ}

/-- The algebraic identity holds even off the domain of continuity. -/
theorem rightInverse_quadraticRightBranch (c : ℂ) :
    RightInverse (quadraticRightBranch c) (quadraticMap c) := by
  intro w
  change (Complex.sqrt (w - c)) ^ 2 + c = w
  rw [Complex.sqrt, Complex.cpow_ofNat_inv_pow, sub_add_cancel]

/-- The right inverse preserves the right half-plane when the critical
value is in the opposite closed half-plane. -/
theorem re_pos_quadraticRightBranch (hc : c.re ≤ 0) (hw : 0 < w.re) :
    0 < (quadraticRightBranch c w).re := by
  rw [quadraticRightBranch, Complex.sqrt, Complex.cpow_inv_two_re]
  exact Real.sqrt_pos.mpr (half_pos (add_pos_of_nonneg_of_pos (norm_nonneg _)
    (sub_pos.mpr (hc.trans_lt hw))))

/-- The whole backward orbit stays in the right half-plane. -/
theorem re_pos_iterate_quadraticRightBranch (hc : c.re ≤ 0) (hw : 0 < w.re) (n : ℕ) :
    0 < ((quadraticRightBranch c)^[n] w).re := by
  induction n with
  | zero => exact hw
  | succ n ih =>
    rw [iterate_succ_apply']
    exact re_pos_quadraticRightBranch hc ih

/-- Forward iteration undoes the last part of a backward orbit. -/
theorem iterate_quadraticMap_rightBranch (c w : ℂ) {i n : ℕ} (h : i ≤ n) :
    (quadraticMap c)^[i] ((quadraticRightBranch c)^[n] w) =
      (quadraticRightBranch c)^[n - i] w := by
  rw [← Nat.add_sub_of_le h, iterate_add_apply, Nat.add_sub_cancel_left]
  exact (rightInverse_quadraticRightBranch c).iterate i _

/-- Continuous dependence of a finite backward orbit on both data. -/
theorem continuous_iterate_quadraticRightBranch {X : Type*} [TopologicalSpace X] {c w : X → ℂ}
    (hc : Continuous c) (hw : Continuous w) (hc' : ∀ x, (c x).re ≤ 0)
    (hw' : ∀ x, 0 < (w x).re) (n : ℕ) :
    Continuous (fun x ↦ (quadraticRightBranch (c x))^[n] (w x)) := by
  induction n with
  | zero => exact hw
  | succ n ih =>
    simp only [iterate_succ_apply', quadraticRightBranch] at *
    refine continuous_iff_continuousAt.mpr fun x ↦
      (Complex.continuousAt_sqrt (Or.inl ?_)).comp (ih.sub hc).continuousAt
    exact sub_nonneg.mpr ((hc' x).trans
      (re_pos_iterate_quadraticRightBranch (hc' x) (hw' x) n).le)

end TopologyByExample
