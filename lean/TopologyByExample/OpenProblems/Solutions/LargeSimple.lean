/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.RingTheory.Localization.FractionRing
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Analysis.Real.Cardinality

/-!
# A simple group of cardinality greater than the continuum

Use the projective special linear group of degree two over a rational function field
with one variable for each subset of the real line. Upper triangular unipotent matrices
embed the underlying field into the projective group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Cardinal Matrix Matrix.SpecialLinearGroup
open scoped MatrixGroups

namespace TopologyByExample.OpenProblems.Solutions

/-- There is a simple group in the base universe of size strictly greater than the continuum. -/
theorem exists_large_simple_group : ∃ (D : Type) (_ : Group D), IsSimpleGroup D ∧ 𝔠 < #D := by
  classical
  let R := MvPolynomial (Set ℝ) ℚ
  let F := FractionRing R
  have : CharZero R :=
    charZero_of_injective_ringHom (MvPolynomial.C_injective (σ := Set ℝ) (R := ℚ))
  have : CharZero F := IsFractionRing.charZero_of_isFractionRing R
  let t (a : F) : SL(2, F) := SpecialLinearGroup.transvection
    (show (0 : Fin 2) ≠ 1 by decide) a
  let u (a : F) : PSL(2, F) := QuotientGroup.mk (t a)
  have hu : Function.Injective u := by
    intro a b hab
    have he : u (a + -b) = 1 := by
      change QuotientGroup.mk (SpecialLinearGroup.transvection _ (a + -b)) = 1
      rw [SpecialLinearGroup.transvection_add]
      change u a * u (-b) = 1
      rw [hab]
      change QuotientGroup.mk (t b * t (-b)) = 1
      rw [show t b * t (-b) = 1 from SpecialLinearGroup.transvection_mul_neg _ _]
      rfl
    have hz := (SpecialLinearGroup.transvection_mem_center_iff _ _).mp
      ((QuotientGroup.eq_one_iff _).mp he)
    exact eq_of_sub_eq_zero (by simpa [sub_eq_add_neg] using hz)
  let v : Set ℝ → F := fun s ↦ algebraMap R F (MvPolynomial.X s)
  have hv : Function.Injective v :=
    (IsFractionRing.injective R F).comp MvPolynomial.X_injective
  refine ⟨PSL(2, F), inferInstance, Matrix.ProjectiveSpecialLinearGroup.rank_two_simple'
    ⟨2, by norm_num, by norm_num⟩, ?_⟩
  calc
    𝔠 < #(Set ℝ) := by rw [mk_set, mk_real]; exact cantor _
    _ ≤ #PSL(2, F) := mk_le_of_injective (hu.comp hv)
end TopologyByExample.OpenProblems.Solutions
