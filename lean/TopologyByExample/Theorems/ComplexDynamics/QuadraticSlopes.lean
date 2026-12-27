/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# The holomorphic two-point slope of a quadratic iterate

The divided difference of an iterate is a product of sums of orbit
points. This expression extends across the diagonal and is jointly
holomorphic in the parameter and both arguments. On the diagonal
it is the derivative and detects visits to the critical point.
The same product controls attraction near centres and lifting over
postcritical values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- The derivative of a centred monic quadratic. -/
theorem hasDerivAt_quadraticMap (c z : ℂ) :
    HasDerivAt (quadraticMap c) (2 * z) z := by
  change HasDerivAt (fun x : ℂ ↦ x ^ 2 + c) (2 * z) z
  simpa using ((hasDerivAt_id' z).pow 2).add_const c

/-- The two-point difference quotient of a quadratic iterate, continuously
extended over the diagonal. The factors are the sums of corresponding
points in the two orbits. -/
noncomputable def quadraticSlope (c x y : ℂ) : ℕ → ℂ
  | 0 => 1
  | n + 1 => quadraticSlope c (quadraticMap c x) (quadraticMap c y) n * (x + y)

/-- Joint holomorphy in the parameter and the two arguments. -/
theorem differentiable_quadraticSlope (n : ℕ) :
    Differentiable ℂ (fun t : ℂ × ℂ × ℂ ↦ quadraticSlope t.1 t.2.1 t.2.2 n) := by
  induction n with
  | zero => exact differentiable_const _
  | succ n ih =>
    have h : Differentiable ℂ (fun t : ℂ × ℂ × ℂ ↦ (t.1, quadraticMap t.1 t.2.1,
        quadraticMap t.1 t.2.2)) := by
      simp only [quadraticMap, MLC.f]
      fun_prop
    exact (ih.comp h).mul (differentiable_snd.fst.add differentiable_snd.snd)

/-- Joint continuity in the parameter and the two arguments. -/
theorem continuous_quadraticSlope (n : ℕ) :
    Continuous (fun t : ℂ × ℂ × ℂ ↦ quadraticSlope t.1 t.2.1 t.2.2 n) :=
  (differentiable_quadraticSlope n).continuous

/-- The exact factorisation of the difference of two iterates. -/
theorem sub_iterate_quadraticMap (c x y : ℂ) (n : ℕ) :
    (quadraticMap c)^[n] x - (quadraticMap c)^[n] y = quadraticSlope c x y n * (x - y) := by
  induction n generalizing x y with
  | zero => simp [quadraticSlope]
  | succ n ih =>
    rw [iterate_succ_apply, iterate_succ_apply, ih, quadraticSlope, mul_assoc]
    congr 1
    simp only [quadraticMap, MLC.f]
    ring

/-- The derivative of any positive iterate at the critical point vanishes. -/
theorem quadraticSlope_zero (c : ℂ) {p : ℕ} (hp : 0 < p) :
    quadraticSlope c 0 0 p = 0 := by
  cases p with
  | zero => exact (lt_irrefl 0 hp).elim
  | succ p => simp [quadraticSlope]

/-- On the diagonal the slope is the dynamical derivative. -/
theorem hasDerivAt_quadraticSlope (c z : ℂ) (p : ℕ) :
    HasDerivAt ((quadraticMap c)^[p]) (quadraticSlope c z z p) z := by
  induction p generalizing z with
  | zero => exact hasDerivAt_id z
  | succ p ih =>
    rw [iterate_succ, quadraticSlope, ← two_mul]
    exact (ih (quadraticMap c z)).comp z (hasDerivAt_quadraticMap c z)

/-- A zero of the derivative of an iterate is exactly a point which
visits the critical point before the end of the iteration. -/
theorem quadraticSlope_self_ne_zero_iff (c z : ℂ) (n : ℕ) :
    quadraticSlope c z z n ≠ 0 ↔ ∀ j < n, (quadraticMap c)^[j] z ≠ 0 := by
  induction n generalizing z with
  | zero => exact ⟨fun _ j hj ↦ (Nat.not_lt_zero j hj).elim, fun _ ↦ one_ne_zero⟩
  | succ n ih =>
    rw [quadraticSlope, ← two_mul, mul_ne_zero_iff, ih, mul_ne_zero_iff]
    constructor
    · rintro ⟨h, -, hz⟩ (_ | j) hj
      · exact hz
      · exact h j (Nat.lt_of_succ_lt_succ hj)
    · intro h
      exact ⟨fun j hj ↦ h (j + 1) (Nat.succ_lt_succ hj), two_ne_zero, h 0 (Nat.succ_pos n)⟩

/-- The derivative of an iterate evaluated along a holomorphic graph
is holomorphic in the parameter. -/
theorem differentiableOn_quadraticSlope {U : Set ℂ} {g : ℂ → ℂ}
    (hg : DifferentiableOn ℂ g U) (p : ℕ) :
    DifferentiableOn ℂ (fun c ↦ quadraticSlope c (g c) (g c) p) U :=
  (differentiable_quadraticSlope p).comp_differentiableOn
    (differentiableOn_id.prodMk (hg.prodMk hg))

/-- A regularly marked point has a nonvanishing difference factor. -/
theorem exists_difference_factor_of_regular {c a : ℂ} {n : ℕ}
    (h : ∀ j < n, (quadraticMap c)^[j] a ≠ 0) :
    ∃ D : ℂ → ℂ, Differentiable ℂ D ∧ D a ≠ 0 ∧ ∀ z,
      (quadraticMap c)^[n] z - (quadraticMap c)^[n] a = (z - a) * D z := by
  refine ⟨fun z ↦ quadraticSlope c z a n, ?_,
    (quadraticSlope_self_ne_zero_iff c a n).mpr h, fun z ↦ ?_⟩
  · exact (differentiable_quadraticSlope n).comp
      ((differentiable_const c).prodMk (differentiable_id.prodMk (differentiable_const a)))
  · exact (sub_iterate_quadraticMap c z a n).trans (mul_comm _ _)

end TopologyByExample
