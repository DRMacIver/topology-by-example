/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreRotation

/-!
# From constant coordinates to rotation invariance

Composing the Fourier isomorphism with the paired rotations gives a
continuous change of coordinates. It starts constant and ends by
absorbing cyclic translations. All these isomorphisms commute with
endomorphisms of the coefficient space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]

/-- Fourier change of basis followed by the three rotations. -/
def basis (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
    (t : I) (z : Circle) : (D → V) ≃L[ℂ] (J → V) :=
  (fourier V).trans (rotation V t z)

theorem basis_zero (z w : Circle) : basis V 0 z = basis V 0 w := by
  unfold basis
  rw [rotation_zero z w]

theorem basis_shift (z : Circle) (d : D) (v : D → V) :
    basis V 1 (phase d * z) (shift d v) = basis V 1 z v := by
  funext i
  simp only [basis,ContinuousLinearEquiv.trans_apply,rotation_one,weight_mul]
  rw [mul_comm,mul_smul,fourier_shift]

theorem basis_map (t : I) (z : Circle) (A : V →L[ℂ] V) (v : D → V) :
    basis V t z (A ∘ v) = A ∘ basis V t z v := by
  have h : fourier V (A ∘ v) = A ∘ fourier V v := funext (fourier_map A v)
  simp only [basis,ContinuousLinearEquiv.trans_apply,h,rotation_map]

theorem basis_map_inv (t : I) (z : Circle) (A : V →L[ℂ] V) (v : J → V) :
    (basis V t z).symm (A ∘ v) = A ∘ (basis V t z).symm v := by
  apply (basis V t z).injective
  rw [basis_map,ContinuousLinearEquiv.apply_symm_apply,ContinuousLinearEquiv.apply_symm_apply]

theorem continuous_basis (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] :
    Continuous fun p : I × Circle ↦ (basis V p.1 p.2).toContinuousLinearMap :=
  (continuous_rotation V).clm_comp
    (continuous_const (y := (fourier V).toContinuousLinearMap))

theorem continuous_basis_inv (V : Type) [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] :
    Continuous fun p : I × Circle ↦ (basis V p.1 p.2).symm.toContinuousLinearMap :=
  (continuous_const (y := (fourier V).symm.toContinuousLinearMap)).clm_comp
    (continuous_rotation_inv V)

end Moore

end TopologyByExample.MaltsevCompact.K
