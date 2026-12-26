/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Convergence
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Reindexing and currying ℓᵖ sums without changing coordinates

The nonnegative series of p-th powers of coordinate norms can be
reindexed or summed in stages. At fixed exponent these operations give
linear isometries, preserving the actual coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ENNReal lp

namespace TopologyByExample.Banach

variable {ι κ V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)

omit [NormedSpace ℝ V] in
/-- Reindexing preserves p-summability. -/
theorem mem_reindexed (hp : p ≠ ∞) (e : κ ≃ ι) (x : ℓ^p(ι, V)) :
    Memℓp (fun i ↦ x (e i)) p :=
  memℓp_gen (((lp.memℓp x).summable (toReal_pos_of_ne_top hp)).comp_injective e.injective)

/-- Reindex by precomposition, preserving the linear and metric structures. -/
def lpReindexIsometry (e : κ ≃ ι) : ℓ^p(ι, V) ≃ₗᵢ[ℝ] ℓ^p(κ, V) where
  toFun x := ⟨fun i ↦ x (e i), mem_reindexed hp e x⟩
  invFun y := ⟨fun j ↦ y (e.symm j), mem_reindexed hp e.symm y⟩
  left_inv x := lp.ext (funext fun i ↦ congrArg x (e.apply_symm_apply i))
  right_inv y := lp.ext (funext fun j ↦ congrArg y (e.symm_apply_apply j))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' x := by
    have hp' := toReal_pos_of_ne_top hp
    rw [lp.norm_eq_tsum_rpow hp', lp.norm_eq_tsum_rpow hp']
    exact congrArg (fun t : ℝ ↦ t ^ (1 / p.toReal))
      (e.tsum_eq (fun i ↦ ‖x i‖ ^ p.toReal))

@[simp]
theorem lpReindexIsometry_apply (e : κ ≃ ι) (x : ℓ^p(ι, V)) (i : κ) :
    lpReindexIsometry hp e x i = x (e i) := rfl

/-- A family of ℓᵖ vectors can be combined into one ℓᵖ vector over the
product index precisely when its norms are p-summable. -/
def lpFlatten (x : ℓ^p(κ, ℓ^p(ι, V))) : ℓ^p(κ × ι, V) :=
  ⟨fun ij ↦ x ij.1 ij.2, by
    have hp' := toReal_pos_of_ne_top hp
    refine memℓp_gen ((summable_prod_of_nonneg (fun _ ↦
      Real.rpow_nonneg (norm_nonneg _) _)).mpr ⟨fun i ↦ ?_, ?_⟩)
    · exact (lp.memℓp (x i)).summable hp'
    simpa only [← lp.norm_rpow_eq_tsum hp'] using (lp.memℓp x).summable hp'⟩

omit [NormedSpace ℝ V] in
/-- The total norm is unchanged on flattening. -/
@[simp]
theorem norm_lpFlatten (x : ℓ^p(κ, ℓ^p(ι, V))) : ‖lpFlatten hp x‖ = ‖x‖ := by
  have hp' := toReal_pos_of_ne_top hp
  rw [lp.norm_eq_tsum_rpow hp', lp.norm_eq_tsum_rpow hp',
    ((lp.memℓp (lpFlatten hp x)).summable hp').tsum_prod]
  change (∑' i, ∑' j, ‖x i j‖ ^ p.toReal) ^ _ = _
  simp only [← lp.norm_rpow_eq_tsum hp']

/-- Split an ℓᵖ vector on the product index into rows. -/
def lpRows (x : ℓ^p(κ × ι, V)) : ℓ^p(κ, ℓ^p(ι, V)) := by
  have hp' := toReal_pos_of_ne_top hp
  have h := (summable_prod_of_nonneg (fun _ ↦ Real.rpow_nonneg (norm_nonneg _) _)).mp
    ((lp.memℓp x).summable hp')
  let row (i : κ) : ℓ^p(ι, V) := ⟨fun j ↦ x (i, j), memℓp_gen (h.1 i)⟩
  refine ⟨row, memℓp_gen ?_⟩
  simp only [lp.norm_rpow_eq_tsum hp']
  exact h.2

/-- Fubini's theorem for equal-exponent ℓᵖ sums as a linear isometry. -/
def lpFubini : ℓ^p(κ, ℓ^p(ι, V)) ≃ₗᵢ[ℝ] ℓ^p(κ × ι, V) where
  toFun := lpFlatten hp
  invFun := lpRows hp
  left_inv _ := lp.ext (funext fun _ ↦ lp.ext (funext fun _ ↦ rfl))
  right_inv _ := lp.ext (funext fun _ ↦ rfl)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' := norm_lpFlatten hp

@[simp]
theorem lpFubini_apply (x : ℓ^p(κ, ℓ^p(ι, V))) (i : κ) (j : ι) :
    lpFubini hp x (i, j) = x i j := rfl

@[simp]
theorem lpFubini_symm_apply (x : ℓ^p(κ × ι, V)) (i : κ) (j : ι) :
    (lpFubini hp).symm x i j = x (i, j) := rfl

end TopologyByExample.Banach
