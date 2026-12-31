/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integration
public import TopologyByExample.Theorems.SpecialTwo.Shape

/-!
# Exponentiating two elementary intertwining identities

The defining action and conjugation both arise by exponentiating
linear equations. Composing with an intertwining operator and solving
the resulting equation identifies the full special unitary action.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}


theorem intertwine_exp {κ : Type} [Fintype κ] [DecidableEq κ]
    (T : Mat κ →ₗ[ℂ] Mat ι) (A : Mat κ) (B : Mat ι)
    (h : ∀ X, ⁅B, T X⁆ = T ⁅A, X⁆) (X : Mat κ) :
    T (exp A * X * exp (-A)) = exp B * T X * exp (-B) := by
  let f := T ∘ orbit A X
  have hd (z : ℂ) : HasDerivAt f ⁅B, f z⁆ z := by
    rw [show f z = T (orbit A X z) from rfl, h]
    exact T.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt z (orbit_deriv A X z)
  simpa only [f, Function.comp_apply, orbit, one_smul, zero_smul, exp_zero, one_mul, mul_one]
    using solve_orbit B hd

open SpecialTwo

theorem intertwine_vector_exp (T : Col →ₗ[ℂ] Mat ι) (A : Mat₂) (B : Mat ι)
    (h : ∀ w, ⁅B, T w⁆ = T (A *ᵥ w)) (w : Col) :
    T (exp A *ᵥ w) = exp B * T w * exp (-B) := by
  let U : Mat₂ →ₗ[ℂ] Mat ι :=
    { toFun X := T (X *ᵥ w)
      map_add' X Y := by rw [add_mulVec, map_add]
      map_smul' z X := by rw [smul_mulVec, map_smul]; rfl }
  let f := fun z : ℂ ↦ U (exp (z • A))
  have hd (z : ℂ) : HasDerivAt f ⁅B, f z⁆ z := by
    rw [show f z = T (exp (z • A) *ᵥ w) from rfl, h, mulVec_mulVec]
    exact U.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt z (hasDerivAt_exp_smul_const' A z)
  simpa only [f, U, LinearMap.coe_mk, AddHom.coe_mk, one_smul, zero_smul, exp_zero, one_mulVec]
    using solve_orbit B hd

namespace Action

variable (R : Action S 1)

theorem integrate_log (g : SU) :
    ∃ X : Mat₂, X.trace = 0 ∧ g.val = exp X ∧ g.valᴴ = exp (-X) ∧
      R.integrate g = exp (R.ρ X) ∧ (R.integrate g)ᴴ = exp (-R.ρ X) := by
  obtain ⟨p, hp⟩ := LogData.quotient.surjective g
  have he : g.val = rotation p.matrix := congrArg Subtype.val hp.symm
  refine ⟨period • p.matrix, ?_, he, ?_, ?_, ?_⟩
  · rw [trace_smul, p.trace, smul_zero]
  · rw [he, rotation_adj p.herm, rotation, smul_neg]
  · rw [R.integrate_eq g p.herm p.trace he, rotation, map_smul]
  · rw [R.integrate_eq g p.herm p.trace he, rotation_adj (R.hermitian p.herm),
      rotation, smul_neg, map_smul]

theorem integrate_one : R.integrate 1 = 1 := by
  rw [R.integrate_eq 1 isHermitian_zero (trace_zero _ _) rotation_zero.symm,
    map_zero, rotation_zero]

theorem integrate_matrix (T : Mat₂ →ₗ[ℂ] Mat ι)
    (h : ∀ X Y, ⁅R.ρ X, T Y⁆ = T ⁅X, Y⁆) (g : SU) (Y : Mat₂) :
    T (g.val * Y * g.valᴴ) = R.integrate g * T Y * (R.integrate g)ᴴ := by
  obtain ⟨X, _, hg, hg', he, he'⟩ := R.integrate_log g
  rw [hg', hg, he', he]
  exact intertwine_exp T X (R.ρ X) (h X) Y

theorem integrate_vector (T : Col →ₗ[ℂ] Mat ι)
    (h : ∀ X : Mat₂, X.trace = 0 → ∀ w, ⁅R.ρ X, T w⁆ = T (X *ᵥ w))
    (g : SU) (w : Col) :
    T (g.val *ᵥ w) = R.integrate g * T w * (R.integrate g)ᴴ := by
  obtain ⟨X, ht, hg, _, he, he'⟩ := R.integrate_log g
  rw [hg, he', he]
  exact intertwine_vector_exp T X (R.ρ X) (h X ht) w

theorem integrate_fixed {Y : Mat ι} (h : ∀ X, ⁅R.ρ X, Y⁆ = 0) (g : SU) :
    R.integrate g * Y * (R.integrate g)ᴴ = Y := by
  obtain ⟨X, _, _, _, he, he'⟩ := R.integrate_log g
  have hc : Commute (R.ρ X) Y := sub_eq_zero.mp (h X)
  rw [he', he, hc.exp_left.eq, mul_assoc, exp_mul_neg, mul_one]

end Action

end TopologyByExample.MaltsevCompact.Lie
