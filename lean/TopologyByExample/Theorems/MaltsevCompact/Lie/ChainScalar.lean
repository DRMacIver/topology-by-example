/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainParameter
public import TopologyByExample.Theorems.MaltsevCompact.Lie.SpecialRotation

/-!
# An integral chain parameter exponentiates to a scalar

Consecutive diagonal entries of the parameter have equal phases,
since their difference is integral. The determinant-one condition
bounds the order of the resulting scalar by the dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {m : ℕ} (F : Family T (Fin m)) (hc : F.Chain)

include hc

theorem phase_step (a : Fin m → ℝ) (ha : F.Integral (F.sum a)) (i : Fin m) :
    Complex.exp (period * Standard.value a i.val) =
      Complex.exp (period * Standard.value a (i.val + 1)) := by
  have e := (ha i).exp
  rw [← F.param_step hc, mul_sub, Complex.exp_sub] at e
  exact (div_eq_one_iff_eq (Complex.exp_ne_zero _)).mp e

theorem phase_eq (a : Fin m → ℝ) (ha : F.Integral (F.sum a)) {k : ℕ} (hk : k ≤ m) :
    Complex.exp (period * Standard.value a k) = Complex.exp (period * Standard.value a 0) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    exact (F.phase_step hc a ha ⟨k, hk⟩).symm.trans (ih (by omega))

theorem scalar_parameter (a : Fin m → ℝ) (ha : F.Integral (F.sum a)) :
    ∃ z : Circle, z ^ (m + 1) = 1 ∧
      rotation (Standard.param a) = (z : ℂ) • (1 : Mat (Fin (m + 1))) := by
  let z := Complex.exp (period * Standard.value a 0)
  have he : rotation (Standard.param a) = z • (1 : Mat (Fin (m + 1))) := by
    rw [Standard.param_eq, rotation_diagonal,← diagonal_one,← diagonal_smul]
    apply congrArg Matrix.diagonal
    funext i
    rw [F.phase_eq hc a ha (by omega : i.val ≤ m), Pi.smul_apply, smul_eq_mul, mul_one]
  have hz : z ^ (m + 1) = 1 := by
    have ht := rotation_det (Standard.param_herm a)
    rw [he, det_smul, Fintype.card_fin, det_one, mul_one, Standard.param_trace, mul_zero,
      Complex.exp_zero] at ht
    exact ht
  let w : Circle := ⟨z, mem_sphere_zero_iff_norm.mpr
    (Complex.norm_eq_one_of_pow_eq_one hz (Nat.succ_ne_zero _))⟩
  refine ⟨w, Subtype.ext ?_, he⟩
  rw [Circle.coe_pow, Circle.coe_one]
  exact hz

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
