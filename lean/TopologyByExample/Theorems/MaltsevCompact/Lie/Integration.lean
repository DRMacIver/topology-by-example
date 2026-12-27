/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.LogQuotient
public import TopologyByExample.Theorems.MaltsevCompact.Lie.LogIndependence

/-!
# Integrating a matrix action on the special unitary group

Evaluate the target exponential on any traceless Hermitian logarithm.
Independence of that choice makes the map continuous by the compact
quotient. A scalar has a logarithm diagonal in any prescribed basis, so
multiplication by the scalar is respected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Action

variable {S : Closed ι} {m : ℕ} (R : Action S m)

/-- Integrated map on special unitary matrices. -/
def integrate (U : specialUnitaryGroup (Fin (m + 1)) ℂ) : Mat ι :=
  rotation (R.ρ (LogData.quotient.surjective U).choose.matrix)

theorem integrate_eq (U : specialUnitaryGroup (Fin (m + 1)) ℂ)
    {X : Mat (Fin (m + 1))} (hx : X.IsHermitian) (ht : X.trace = 0)
    (he : U.val = rotation X) : R.integrate U = rotation (R.ρ X) := by
  let p := (LogData.quotient.surjective U).choose
  have hp : LogData.project p = U := (LogData.quotient.surjective U).choose_spec
  exact R.well_defined p.herm p.trace hx ht ((congrArg Subtype.val hp).trans he)

theorem continuous_integrate : Continuous R.integrate := by
  apply LogData.quotient.continuous_iff.mpr
  refine (continuous_rotation.comp (R.continuous.comp LogData.continuous_matrix)).congr ?_
  intro p
  exact (R.integrate_eq (LogData.project p) p.herm p.trace rfl).symm

theorem integrate_mem (U : specialUnitaryGroup (Fin (m + 1)) ℂ) : R.integrate U ∈ S :=
  R.rotation_in (LogData.quotient.surjective U).choose.herm

theorem integrate_scalar (U V : specialUnitaryGroup (Fin (m + 1)) ℂ)
    {Z : Mat (Fin (m + 1))} (hz : Z.IsHermitian) (ht : Z.trace = 0)
    {z : ℂ} (he : rotation Z = z • (1 : Mat (Fin (m + 1)))) (hv : V.val = z • U.val) :
    R.integrate V = rotation (R.ρ Z) * R.integrate U := by
  obtain ⟨P, a, hu, ha, _⟩ := special_log U
  obtain ⟨Q, d, hd⟩ := hermitian_spectrum hz
  let X := byUnitary P (realDiag a)
  let Y := byUnitary P (realDiag d)
  have hx : X.IsHermitian := byUnitary_hermitian _ (realDiag_herm _)
  have hy : Y.IsHermitian := byUnitary_hermitian _ (realDiag_herm _)
  have htr : X.trace = 0 := by
    unfold X
    rw [byUnitary_trace, realDiag_trace, ha, Complex.ofReal_zero]
  have htr' : Y.trace = 0 := by
    rw [hd, byUnitary_trace] at ht
    exact (byUnitary_trace P _).trans ht
  have h₁ : rotation Y = rotation Z := by
    have hb : Y = byUnitary (P * Q⁻¹) Z := by
      rw [hd, byUnitary_comp, byUnitary_symm]
      rfl
    rw [hb, rotation_byUnitary, he, byUnitary_smul, byUnitary_one]
  have hc : Commute Y X := (byUnitary_commute P).mpr (commute_diagonal _ _)
  have h₂ : V.val = rotation (Y + X) := by
    rw [hv, rotation_add hc, h₁, he, smul_mul_assoc, one_mul]
    exact congrArg (z • ·) hu
  have h₃ : (Y + X).trace = 0 := by rw [trace_add, htr, htr', add_zero]
  rw [R.integrate_eq V (hy.add hx) h₃ h₂, R.add hc,
    R.well_defined hy htr' hz ht h₁, R.integrate_eq U hx htr hu]

end Action

end TopologyByExample.MaltsevCompact.Lie
