/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.ChainAction
public import TopologyByExample.Theorems.MaltsevCompact.Lie.DiagonalPeriod

/-!
# The standard diagonal parameter for chain coordinates

The same real coefficients that express a parameter on a unit chain
give a traceless Hermitian matrix in the standard action. Its diagonal
differences are the root values from the original chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Standard

variable {m : ℕ}

/-- The standard matrix in simple-coroot coordinates. -/
def param (a : Fin m → ℝ) := ∑ i, (a i : ℂ) • coroot m i.val

/-- The diagonal values of the standard parameter. -/
def value (a : Fin m → ℝ) (k : ℕ) := ∑ i, (a i : ℂ) * mark i.val k

theorem coroot_eq (i : Fin m) :
    coroot m i.val = Matrix.diagonal (fun j : Fin (m + 1) ↦ mark i.val j.val) := by
  ext j k
  have h (a : ℕ) (ha : a ≤ m) (b : Fin (m + 1)) :
      idx m a = b ↔ a = b.val := by rw [Fin.ext_iff, idx_val ha]
  by_cases hj : j = k
  · subst k
    simp only [coroot, Matrix.sub_apply, mu, single_apply, h _ (by omega : i.val ≤ m),
      h _ (by omega : i.val + 1 ≤ m), and_self, diagonal_apply_eq, mark]
    split_ifs <;> first | omega | norm_num
  · rw [diagonal_apply_ne _ hj]
    simp only [coroot, Matrix.sub_apply, mu, single_apply]
    split_ifs <;> first | (exfalso; grind) | simp

theorem param_eq (a : Fin m → ℝ) :
    param a = Matrix.diagonal (fun j : Fin (m + 1) ↦ value a j.val) := by
  ext j k
  rw [param, Matrix.sum_apply]
  by_cases hj : j = k
  · subst k
    simp only [Matrix.smul_apply, coroot_eq, diagonal_apply_eq, smul_eq_mul, value]
  · simp only [Matrix.smul_apply, coroot_eq, diagonal_apply_ne _ hj, smul_zero,
      Finset.sum_const_zero]

theorem param_herm (a : Fin m → ℝ) : (param a).IsHermitian := by
  rw [IsHermitian, param, conjTranspose_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  have h : (coroot m i.val)ᴴ = coroot m i.val := (chain m).h_adj i.isLt
  rw [conjTranspose_smul, h]
  simp

theorem param_trace (a : Fin m → ℝ) : (param a).trace = 0 := by
  simp only [param, trace_sum, trace_smul, coroot, trace_sub, mu, trace_single_eq_same,
    sub_self, smul_zero, Finset.sum_const_zero]

end Standard

namespace Cartan.Family

variable {S : Closed ι} {T : Cartan S} {m : ℕ} (F : Family T (Fin m)) (hc : F.Chain)

theorem param_action (a : Fin m → ℝ) :
    (F.action hc).ρ (Standard.param a) = (F.sum a).val := by
  rw [Standard.param, map_sum, sum, Submodule.coe_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [map_smul, F.action_coroot, Submodule.coe_smul_of_tower, real_smul]

include hc in
theorem param_step (a : Fin m → ℝ) (i : Fin m) :
    Standard.value a i.val - Standard.value a (i.val + 1) = (F.α i (F.sum a) : ℂ) := by
  rw [Standard.value, Standard.value,← Finset.sum_sub_distrib,← F.mulVec]
  simp only [Matrix.mulVec, dotProduct, Complex.ofReal_sum, Complex.ofReal_mul]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  rw [← mul_sub,← wt, wt_single, hc]
  have he : Diagram.chain j.val i.val = Diagram.chain i.val j.val := by
    unfold Diagram.chain
    split_ifs <;> first | omega | rfl
  rw [he, mul_comm]

end Cartan.Family

end TopologyByExample.MaltsevCompact.Lie
