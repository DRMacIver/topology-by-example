/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Rotation

/-!
# Trace-zero rotations are special unitary

A real turn of a Hermitian parameter is unitary. The determinant is
the scalar phase corresponding to the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

theorem period_star : star period = -period := by simp [period]

omit [Fintype ι] [DecidableEq ι] in
theorem skew_turn {A : Mat ι} (ha : A.IsHermitian) :
    (period • A)ᴴ = -(period • A) := by
  rw [conjTranspose_smul, period_star, ha.eq, neg_smul]

theorem rotation_adj {A : Mat ι} (ha : A.IsHermitian) :
    (rotation A)ᴴ = rotation (-A) := by
  rw [rotation, rotation,← Matrix.exp_conjTranspose, skew_turn ha, smul_neg]

theorem rotation_unitary {A : Mat ι} (ha : A.IsHermitian) :
    rotation A ∈ unitaryGroup ι ℂ := by
  apply Matrix.mem_unitaryGroup_iff.mpr
  rw [star_eq_conjTranspose, rotation_adj ha, rotation_neg]

theorem rotation_det {A : Mat ι} (ha : A.IsHermitian) :
    (rotation A).det = Complex.exp (period * A.trace) := by
  rw [rotation, det_exp (skew_turn ha), trace_smul, smul_eq_mul]

theorem rotation_special {A : Mat ι} (ha : A.IsHermitian) (ht : A.trace = 0) :
    rotation A ∈ specialUnitaryGroup ι ℂ :=
  Matrix.mem_specialUnitaryGroup_iff.mpr ⟨rotation_unitary ha, by
    rw [rotation_det ha, ht, mul_zero, Complex.exp_zero]⟩

end TopologyByExample.MaltsevCompact.Lie
