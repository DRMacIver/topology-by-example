/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.MatrixAction
public import TopologyByExample.Theorems.MaltsevCompact.Lie.SpecialRotation
public import Mathlib.Analysis.Calculus.MeanValue

/-!
# Lie maps intertwine exponential conjugation

An exponential orbit satisfies a linear differential equation given
by the commutator. Conjugating any solution by the inverse exponential
makes it constant. A linear bracket-preserving map sends this equation
to the corresponding equation for its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- The orbit under an exponential one-parameter subgroup. -/
def orbit (A X : Mat ι) (z : ℂ) := exp (z • A) * X * exp (z • -A)

theorem orbit_deriv (A X : Mat ι) (z : ℂ) :
    HasDerivAt (orbit A X) ⁅A, orbit A X z⁆ z := by
  have h := ((hasDerivAt_exp_smul_const' A z).mul_const X).mul
    (hasDerivAt_exp_smul_const (-A) z)
  simpa only [orbit, Ring.lie_def, mul_assoc, mul_neg, sub_eq_add_neg] using! h

theorem solve_orbit (A : Mat ι) {f : ℂ → Mat ι}
    (h : ∀ z, HasDerivAt f ⁅A, f z⁆ z) : f 1 = exp A * f 0 * exp (-A) := by
  let g := fun z : ℂ ↦ exp (z • -A) * f z * exp (z • A)
  have hg (z : ℂ) : HasDerivAt g 0 z := by
    have he := ((hasDerivAt_exp_smul_const (-A) z).mul (h z)).mul
      (hasDerivAt_exp_smul_const' A z)
    simp only [Ring.lie_def, add_mul, mul_sub, sub_mul, mul_neg, neg_mul, mul_assoc] at he
    convert! he using 1
    · exact funext fun z ↦ mul_assoc _ _ _
    · simp only [Pi.mul_apply, mul_assoc]
      abel
  have e := is_const_of_deriv_eq_zero (fun z ↦ (hg z).differentiableAt)
    (fun z ↦ (hg z).deriv) 1 0
  simp only [g, zero_smul, one_smul, exp_zero, one_mul, mul_one] at e
  rw [← e,← mul_assoc,← mul_assoc, exp_mul_neg, one_mul, mul_assoc, exp_mul_neg, mul_one]

namespace Action

variable {S : Closed ι} {m : ℕ} (R : Action S m)

theorem exponential (A X : Mat (Fin (m + 1))) :
    R.ρ (exp A * X * exp (-A)) = exp (R.ρ A) * R.ρ X * exp (-R.ρ A) := by
  let f := R.ρ ∘ orbit A X
  have h (z : ℂ) : HasDerivAt f ⁅R.ρ A, f z⁆ z := by
    have he := R.ρ.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt z (orbit_deriv A X z)
    rw [show f z = R.ρ (orbit A X z) from rfl,← R.comm]
    exact he
  simpa only [f, Function.comp_apply, orbit, one_smul, zero_smul, exp_zero, one_mul, mul_one]
    using solve_orbit (R.ρ A) h

theorem conjugate {A : Mat (Fin (m + 1))} (ha : A.IsHermitian)
    (X : Mat (Fin (m + 1))) :
    R.ρ (rotation A * X * (rotation A)ᴴ) =
      rotation (R.ρ A) * R.ρ X * (rotation (R.ρ A))ᴴ := by
  rw [rotation_adj ha, rotation_adj (R.hermitian ha), rotation, rotation, rotation, rotation,
    smul_neg, smul_neg, R.exponential, map_smul]

end Action

end TopologyByExample.MaltsevCompact.Lie
