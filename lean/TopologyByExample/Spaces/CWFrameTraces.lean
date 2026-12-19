/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Trace
public import TopologyByExample.Spaces.CWFrameVectors
import TopologyByExample.Spaces.CWFrameSparse
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The traces of the two actions on homology

In degree two, the trace of the matrix on the four directions counts
the action on their one relation as well. Subtracting its multiplier
gives the trace on the three independent classes. In degree four the
squares of the diagonal entries give the trace directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.CWFrame

variable {V W : Type} [AddCommGroup V] [Module ℚ V] [AddCommGroup W] [Module ℚ W]

private theorem weighted_relation (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (A : V →ₗ[ℚ] V)
    (v : Fin 4 → V) (hv : ∀ i, e (v i) = vector i) (D : Fin 4 → Fin 4 → ℤ)
    (ha : ∀ i, e (A (v i)) = ![(D 0 i : ℚ) - D 2 i, (D 1 i : ℚ) - D 2 i,
      (D 3 i : ℚ) - 2 * D 2 i]) (j : Fin 4) :
    ∑ i, weight i * D j i = weight j * ∑ i, weight i * D 2 i := by
  have h : v 0 + v 1 + v 2 + (2 : ℚ) • v 3 = 0 := by
    apply e.injective
    simp only [map_add, map_smul, hv, map_zero]
    funext i
    fin_cases i <;> norm_num [vector]
  have hA := congrArg (fun x ↦ e (A x)) h
  simp only [map_add, map_smul, ha, map_zero] at hA
  have h₀ := congrFun hA 0
  have h₁ := congrFun hA 1
  have h₂ := congrFun hA 2
  simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul, Matrix.cons_val] at h₀ h₁ h₂
  apply Int.cast_injective (α := ℚ)
  fin_cases j <;> norm_num [Fin.sum_univ_four, weight]
  · linear_combination h₀
  · linear_combination h₁
  · linear_combination h₂

private theorem trace_three (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (A : V →ₗ[ℚ] V)
    (v : Fin 4 → V) (hv : ∀ i, e (v i) = vector i) (D : Fin 4 → Fin 4 → ℤ)
    (ha : ∀ i, e (A (v i)) = ![(D 0 i : ℚ) - D 2 i, (D 1 i : ℚ) - D 2 i,
      (D 3 i : ℚ) - 2 * D 2 i]) :
    LinearMap.trace ℚ V A = (D 0 0 : ℚ) - D 2 0 + (D 1 1 - (D 2 1 : ℚ)) +
      (D 3 3 - 2 * (D 2 3 : ℚ)) := by
  have coord (i : Fin 3) : Module.Basis.ofEquivFun e i = v (![0, 1, 3] i) := by
    apply e.injective
    rw [Module.Basis.coe_ofEquivFun, e.apply_symm_apply, hv]
    funext j
    fin_cases i <;> fin_cases j <;> norm_num [vector, Pi.single_apply]
  rw [LinearMap.trace_eq_matrix_trace ℚ (Module.Basis.ofEquivFun e)]
  simp only [Matrix.trace, Matrix.diag, LinearMap.toMatrix_apply,
    Module.Basis.ofEquivFun_repr_apply, coord, ha, Fin.sum_univ_three, Matrix.cons_val]

/-- The traces of the two actions and the constant term have nonzero sum. -/
public theorem traces_nonzero (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (b : Module.Basis (Fin 4) ℚ W)
    (A : V →ₗ[ℚ] V) (B : W →ₗ[ℚ] W) (v : Fin 4 → V) (hv : ∀ i, e (v i) = vector i)
    (D : Fin 4 → Fin 4 → ℤ) (hs : ∀ i j k, D j i ≠ 0 → D k i ≠ 0 → j = k)
    (ha : ∀ i, e (A (v i)) = ![(D 0 i : ℚ) - D 2 i, (D 1 i : ℚ) - D 2 i,
      (D 3 i : ℚ) - 2 * D 2 i]) (hb : ∀ i j, b.repr (B (b i)) j = (D j i : ℚ) ^ 2) :
    1 + LinearMap.trace ℚ V A + LinearMap.trace ℚ W B ≠ 0 := by
  have hB : LinearMap.trace ℚ W B = ∑ i, (D i i : ℚ) ^ 2 := by
    rw [LinearMap.trace_eq_matrix_trace ℚ b]
    simp only [Matrix.trace, Matrix.diag, LinearMap.toMatrix_apply, hb]
  rw [trace_three e A v hv D ha, hB]
  have h := sparse_nonzero D _ hs (weighted_relation e A v hv D ha)
  refine ne_of_eq_of_ne ?_ ((Int.cast_ne_zero (α := ℚ)).mpr h)
  norm_num [Fin.sum_univ_four, weight]
  ring

end TopologyByExample.CWFrame
