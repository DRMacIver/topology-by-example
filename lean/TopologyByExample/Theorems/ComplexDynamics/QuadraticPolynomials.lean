/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticDynamics
public import TopologyByExample.Theorems.SpecialisedResultants
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Quadratic iterates as polynomials in two variables

The universal iterate has coefficients in a polynomial ring in
the parameter. Monicity and the exact degree hold before
specialisation. A prescribed return and multiplier are detected
by one polynomial in the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Polynomial

namespace TopologyByExample

/-- Iterate of `z ↦ z² + c` in the polynomial variable, with
parameter `c` in the coefficient ring. -/
def quadraticIteratePoly {R : Type*} [CommRing R] (c : R) : ℕ → R[X]
  | 0 => X
  | n + 1 => quadraticIteratePoly c n ^ 2 + C c

variable {R : Type*} [CommRing R]

/-- The exact degree and leading coefficient of the iterate. -/
theorem monic_quadraticIteratePoly_natDegree [Nontrivial R] (c : R) (n : ℕ) :
    (quadraticIteratePoly c n).Monic ∧ (quadraticIteratePoly c n).natDegree = 2 ^ n := by
  induction n with
  | zero => simp [quadraticIteratePoly]
  | succ n ih =>
    rw [quadraticIteratePoly]
    have he := ih.1.natDegree_pow 2
    rw [ih.2, ← pow_succ'] at he
    refine ⟨(ih.1.pow 2).add_of_left (degree_lt_degree ?_), natDegree_add_C.trans he⟩
    rw [natDegree_C, he]
    exact pow_pos two_pos _

/-- A return equation of positive length is monic. -/
theorem monic_quadratic_return [Nontrivial R] (c : R) {p : ℕ} (hp : 0 < p) :
    (quadraticIteratePoly c p - X).Monic := by
  obtain ⟨hm, hd⟩ := monic_quadraticIteratePoly_natDegree c p
  refine hm.sub_of_left (degree_lt_degree ?_)
  rw [hd, natDegree_X]
  exact one_lt_pow₀ one_lt_two hp.ne'

/-- Coefficient change commutes with iteration. -/
theorem map_quadraticIteratePoly {S : Type*} [CommRing S] (φ : R →+* S) (c : R) (n : ℕ) :
    (quadraticIteratePoly c n).map φ = quadraticIteratePoly (φ c) n := by
  induction n with
  | zero => simp [quadraticIteratePoly]
  | succ n ih => simp only [quadraticIteratePoly, Polynomial.map_add, Polynomial.map_pow,
      ih, map_C]

/-- Recover the actual iterates by evaluation. -/
theorem eval_quadraticIteratePoly (c : R) (n : ℕ) (z : R) :
    (quadraticIteratePoly c n).eval z = (fun w ↦ w ^ 2 + c)^[n] z := by
  induction n with
  | zero => simp [quadraticIteratePoly]
  | succ n ih => rw [quadraticIteratePoly, eval_add, eval_pow, eval_C, ih, iterate_succ_apply']

/-- Specialising the formal derivative gives the multiplier function. -/
theorem eval_derivative_quadraticIteratePoly (c : ℂ) (n : ℕ) (z : ℂ) :
    (quadraticIteratePoly c n).derivative.eval z = deriv ((quadraticMap c)^[n]) z := by
  rw [← Polynomial.deriv]
  simp only [eval_quadraticIteratePoly]
  rfl

/-- The one-variable polynomial detecting a periodic point with
a given multiplier of the return map. -/
def quadraticMultiplierPoly (p : ℕ) (μ : R) : R[X] :=
  resultant (quadraticIteratePoly X p - X) ((quadraticIteratePoly X p).derivative - C (C μ))

/-- The specialised bivariate equations have a common root exactly
at parameters carrying the given cycle. -/
theorem exists_common_root_quadratic_iff [Algebra R ℂ] (p : ℕ) (μ : R) (c : ℂ) :
    (∃ z, ((quadraticIteratePoly X p - X).map (aeval c : R[X] →ₐ[R] ℂ).toRingHom).eval z = 0 ∧
      (((quadraticIteratePoly X p).derivative - C (C μ)).map
        (aeval c).toRingHom).eval z = 0) ↔
      ∃ z, IsPeriodicPt (quadraticMap c) p z ∧
        deriv ((quadraticMap c)^[p]) z = algebraMap R ℂ μ := by
  simp only [Polynomial.map_sub, map_X, ← derivative_map, map_quadraticIteratePoly,
    map_C, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom, aeval_X, aeval_C, eval_sub,
    eval_X, eval_C, sub_eq_zero, eval_derivative_quadraticIteratePoly, eval_quadraticIteratePoly]
  rfl

/-- Exactness of the multiplier polynomial, including collisions
between marked periodic points. -/
theorem aeval_quadraticMultiplierPoly_eq_zero_iff [Nontrivial R] [Algebra R ℂ]
    {p : ℕ} (hp : 0 < p) (μ : R) (c : ℂ) :
    aeval c (quadraticMultiplierPoly p μ) = 0 ↔ ∃ z, IsPeriodicPt (quadraticMap c) p z ∧
      deriv ((quadraticMap c)^[p]) z = algebraMap R ℂ μ :=
  (map_resultant_eq_zero_iff (monic_quadratic_return (X : R[X]) hp)
    ((quadraticIteratePoly X p).derivative - C (C μ))
    (aeval c : R[X] →ₐ[R] ℂ).toRingHom).trans
    (exists_common_root_quadratic_iff p μ c)

end TopologyByExample
