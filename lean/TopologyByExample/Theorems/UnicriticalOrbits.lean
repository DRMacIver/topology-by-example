/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Dynamics.FixedPoints.Basic
import TopologyByExample.Theorems.FiniteOrbits

/-!
# Integrality of finite unicritical orbits

For a map x ↦ xᵈ + c of degree at least two, a point with a
finite orbit is integral over a base ring exactly when the parameter
is. The argument works over arbitrary commutative algebras.
Considering the same equation first in the starting point and then
in the parameter gives monic equations in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Polynomial

namespace TopologyByExample

namespace Unicritical

variable {R A : Type*} [CommRing R] [CommRing A] {d : ℕ}

/-- The orbit polynomial, with both the parameter and initial
point allowed to be polynomials. -/
def orbitPoly (d : ℕ) (c z : R[X]) : ℕ → R[X]
  | 0 => z
  | n + 1 => orbitPoly d c z n ^ d + c

/-- Algebraic evaluation commutes with the full forward orbit. -/
theorem aeval_orbitPoly [Algebra R A] (c z : R[X]) (n : ℕ) (x : A) :
    aeval x (orbitPoly d c z n) = (fun w ↦ w ^ d + aeval x c)^[n] (aeval x z) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [orbitPoly, map_add, map_pow, ih, iterate_succ_apply']

variable [Nontrivial R]

/-- Monicity and degree when the initial point is the variable. -/
theorem monic_orbitPoly_right (hd : 1 < d) (c : R) (n : ℕ) :
    (orbitPoly d (C c) X n).Monic ∧ (orbitPoly d (C c) X n).natDegree = d ^ n := by
  induction n with
  | zero => simp [orbitPoly]
  | succ n ih =>
    rw [orbitPoly]
    have he := ih.1.natDegree_pow d
    rw [ih.2, ← pow_succ'] at he
    refine ⟨(ih.1.pow d).add_of_left (degree_lt_degree ?_), natDegree_add_C.trans he⟩
    rw [natDegree_C, he]
    exact pow_pos (zero_lt_one.trans hd) _

/-- In the parameter variable monicity starts at the first iterate. -/
theorem monic_orbitPoly_left (hd : 1 < d) (z : R) (n : ℕ) :
    (orbitPoly d X (C z) (n + 1)).Monic ∧ (orbitPoly d X (C z) (n + 1)).natDegree = d ^ n := by
  induction n with
  | zero =>
    rw [orbitPoly, orbitPoly, ← C_pow, add_comm, pow_zero]
    exact ⟨monic_X_add_C _, natDegree_add_C.trans natDegree_X⟩
  | succ n ih =>
    rw [orbitPoly]
    have he := ih.1.natDegree_pow d
    rw [ih.2, ← pow_succ'] at he
    have hl : (X : R[X]).natDegree < (orbitPoly d X (C z) (n + 1) ^ d).natDegree := by
      rw [natDegree_X, he]
      exact one_lt_pow₀ hd (Nat.succ_ne_zero _)
    exact ⟨(ih.1.pow d).add_of_left (degree_lt_degree hl),
      (natDegree_add_eq_left_of_natDegree_lt hl).trans he⟩

/-- A coincidence of distinct iterates is monic in the parameter. -/
theorem monic_return_left (hd : 1 < d) (z : R) {m n : ℕ} (hm : m < n) :
    (orbitPoly d X (C z) n - orbitPoly d X (C z) m).Monic := by
  obtain _ | n := n
  · exact False.elim (Nat.not_lt_zero _ hm)
  obtain ⟨hf, hdeg⟩ := monic_orbitPoly_left hd z n
  apply hf.sub_of_left
  apply degree_lt_degree
  rw [hdeg]
  cases m with
  | zero => rw [orbitPoly, natDegree_C]; exact pow_pos (zero_lt_one.trans hd) _
  | succ m =>
    rw [(monic_orbitPoly_left hd z m).2]
    exact pow_lt_pow_right₀ hd (Nat.lt_of_succ_lt_succ hm)

/-- A coincidence of distinct iterates is monic in the starting point. -/
theorem monic_return_right (hd : 1 < d) (c : R) {m n : ℕ} (hm : m < n) :
    (orbitPoly d (C c) X n - orbitPoly d (C c) X m).Monic := by
  apply (monic_orbitPoly_right hd c n).1.sub_of_left
  apply degree_lt_degree
  rw [(monic_orbitPoly_right hd c m).2, (monic_orbitPoly_right hd c n).2]
  exact pow_lt_pow_right₀ hd hm

end Unicritical

open Unicritical

/-- For a preperiodic point of a unicritical map, the parameter
and the starting point are integral over exactly the same rings. -/
theorem isIntegral_iff_of_unicritical_return {R A : Type*} [CommRing R] [CommRing A]
    [Nontrivial A] [Algebra R A] {d m n : ℕ} (hd : 1 < d) (hm : m < n) {c z : A}
    (he : (fun w ↦ w ^ d + c)^[n] z = (fun w ↦ w ^ d + c)^[m] z) :
    IsIntegral R c ↔ IsIntegral R z := by
  constructor
  · intro hc
    let a : integralClosure R A := ⟨c, hc⟩
    refine isIntegral_trans (A := integralClosure R A) z ⟨_, monic_return_right hd a hm, ?_⟩
    rw [← aeval_def, map_sub, aeval_orbitPoly, aeval_orbitPoly, aeval_X, aeval_C, sub_eq_zero]
    exact he
  · intro hz
    let a : integralClosure R A := ⟨z, hz⟩
    refine isIntegral_trans (A := integralClosure R A) c ⟨_, monic_return_left hd a hm, ?_⟩
    rw [← aeval_def, map_sub, aeval_orbitPoly, aeval_orbitPoly, aeval_X, aeval_C, sub_eq_zero]
    exact he

/-- For a finite forward orbit integrality can be tested at any
starting point in place of the parameter. -/
theorem isIntegral_iff_of_finite_unicritical_orbit {R A : Type*} [CommRing R] [CommRing A]
    [Nontrivial A] [Algebra R A] {d : ℕ} (hd : 1 < d) {c z : A}
    (hf : (Set.range fun n : ℕ ↦ (fun w ↦ w ^ d + c)^[n] z).Finite) :
    IsIntegral R c ↔ IsIntegral R z := by
  obtain ⟨m, p, hp, he⟩ := not_injective_iterate_iff.mp (finite_range_iterate_iff.mp hf)
  apply isIntegral_iff_of_unicritical_return hd (show m < p + m by lia)
  rw [iterate_add_apply]
  exact he

end TopologyByExample
