/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeylRelation
import all TopologyByExample.Theorems.Consolidated.TbeOp0322
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Instances.Matrix

/-!
# The Lie algebra of the universal covering group of `SL₂(ℝ)`

The one-parameter subgroups of the root pair of the covering group are part of a triple with the
relations of `sl₂`. The relations are checked in the matrix representation, whose differential is
injective.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Matrix
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {L : EscapeLength Cover} {D : Flat.Control L}

/-- The operators on the plane. -/
abbrev Op : Type := (Fin 2 → ℝ) →L[ℝ] (Fin 2 → ℝ)

/-- The operator of a matrix. -/
noncomputable def opOf (A : Matrix (Fin 2) (Fin 2) ℝ) : Op :=
  LinearMap.toContinuousLinearMap (Matrix.toLin' A)

theorem opOf_apply (A : Matrix (Fin 2) (Fin 2) ℝ) (v : Fin 2 → ℝ) : opOf A v = A *ᵥ v := rfl

theorem opOf_mul (A B : Matrix (Fin 2) (Fin 2) ℝ) : opOf (A * B) = opOf A * opOf B :=
  ContinuousLinearMap.ext fun v ↦ (Matrix.mulVec_mulVec v A B).symm

theorem opOf_sub (A B : Matrix (Fin 2) (Fin 2) ℝ) : opOf (A - B) = opOf A - opOf B :=
  ContinuousLinearMap.ext fun v ↦ Matrix.sub_mulVec A B v

theorem opOf_neg (A : Matrix (Fin 2) (Fin 2) ℝ) : opOf (-A) = -opOf A :=
  ContinuousLinearMap.ext fun v ↦ Matrix.neg_mulVec v A

theorem opOf_smul (c : ℝ) (A : Matrix (Fin 2) (Fin 2) ℝ) : opOf (c • A) = c • opOf A :=
  ContinuousLinearMap.ext fun v ↦ Matrix.smul_mulVec c A v

theorem opOf_injective : Injective opOf := fun _ _ h ↦
  Matrix.toLin'.injective (LinearMap.ext fun v ↦ congrArg (fun T : Op ↦ T v) h)

/-- The matrix representation of the covering group. -/
noncomputable def matRep : Cover →* Op where
  toFun g := opOf (Cover.base g : Matrix (Fin 2) (Fin 2) ℝ)
  map_one' := ContinuousLinearMap.ext fun v ↦ Matrix.one_mulVec v
  map_mul' _ _ := opOf_mul _ _

theorem continuous_matRep : Continuous matRep := by
  refine continuous_clm_apply.2 fun v ↦ ?_
  have h : Continuous fun g : Cover ↦ (Cover.base g : Matrix (Fin 2) (Fin 2) ℝ) :=
    continuous_subtypeVal.comp Cover.continuous_base
  exact h.matrix_mulVec continuous_const

theorem diff_matRep_injective {X : Lie D} (h : Lie.diff continuous_matRep X = 0) : X = 0 := by
  have h1 (t : ℝ) : Cover.base (X t) = Cover.base 1 := by
    have h2 := Lie.rep_eq continuous_matRep X t
    rw [h, smul_zero, NormedSpace.exp_zero, ← map_one matRep] at h2
    exact Subtype.ext (opOf_injective h2)
  refine OneParam.ext' fun t ↦ ?_
  exact Cover.lift_unique (f := X) (g := fun _ ↦ 1) X.continuous continuous_const h1 0
    (OneParam.map_zero X) t

variable (D) in
/-- The first root subgroup. -/
noncomputable def rootE : Lie D := ⟨Cover.x, Cover.continuous_x, Cover.x_add⟩

variable (D) in
/-- The second root subgroup. -/
noncomputable def rootF : Lie D := ⟨Cover.y, Cover.continuous_y, Cover.y_add⟩

theorem diff_rootE : Lie.diff continuous_matRep (rootE D) = opOf !![0, 1; 0, 0] := by
  refine Lie.diff_eq continuous_matRep ?_
  have h : (fun t ↦ matRep (rootE D t)) = fun t : ℝ ↦ (1 : Op) + t • opOf !![0, 1; 0, 0] := by
    funext t
    refine ContinuousLinearMap.ext fun v ↦ ?_
    change !![1, t; 0, 1] *ᵥ v = v + t • (!![0, 1; 0, 0] *ᵥ v)
    ext i
    fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [h]
  simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (opOf !![0, 1; 0, 0])).const_add (1 : Op)

theorem diff_rootF : Lie.diff continuous_matRep (rootF D) = opOf !![0, 0; 1, 0] := by
  refine Lie.diff_eq continuous_matRep ?_
  have h : (fun t ↦ matRep (rootF D t)) = fun t : ℝ ↦ (1 : Op) + t • opOf !![0, 0; 1, 0] := by
    funext t
    refine ContinuousLinearMap.ext fun v ↦ ?_
    change !![1, 0; t, 1] *ᵥ v = v + t • (!![0, 0; 1, 0] *ᵥ v)
    ext i
    fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, add_comm]
  rw [h]
  simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (opOf !![0, 0; 1, 0])).const_add (1 : Op)

variable (D) in
/-- The triple of the covering group. -/
theorem cover_triple : Levi.Triple ⁅rootE D, rootF D⁆ (rootE D) (rootF D) := by
  have hH : Lie.diff continuous_matRep ⁅rootE D, rootF D⁆ = opOf !![1, 0; 0, -1] := by
    rw [Lie.diff_bracket, diff_rootE, diff_rootF, ← opOf_mul, ← opOf_mul, ← opOf_sub]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> simp
  refine ⟨?_, ?_, rfl⟩
  · refine sub_eq_zero.1 (diff_matRep_injective (D := D) ?_)
    rw [← Lie.diffL_apply, map_sub, map_smul, Lie.diffL_apply, Lie.diffL_apply, Lie.diff_bracket,
      hH, diff_rootE, ← opOf_mul, ← opOf_mul, ← opOf_sub, ← opOf_smul, sub_eq_zero]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num
  · refine eq_neg_of_add_eq_zero_left (diff_matRep_injective (D := D) ?_)
    rw [← Lie.diffL_apply, map_add, map_smul, Lie.diffL_apply, Lie.diffL_apply, Lie.diff_bracket,
      hH, diff_rootF, ← opOf_mul, ← opOf_mul, ← opOf_sub, ← opOf_smul,
      add_eq_zero_iff_eq_neg, ← opOf_neg]
    congr 1
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num

end TopologyByExample.OpenProblems.Resolved.LieGroups
