/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Bounded operators from finitely supported rows

Uniform bounds on the sums of absolute values of the entries make a matrix with
finite rows act continuously on bounded real functions with the supremum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

variable {α β : Type} [TopologicalSpace α]
  [TopologicalSpace β] [DiscreteTopology β]
  (a : β → α →₀ ℝ)
  (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C)

open BoundedContinuousFunction

omit [TopologicalSpace β] [DiscreteTopology β] in
theorem row_norm_bound (v : α →ᵇ ℝ) (i : β) :
    ‖∑ j ∈ (a i).support, a i j * v j‖ ≤ |h.choose| * ‖v‖ := by
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ j ∈ (a i).support, |a i j| * ‖v‖ := by
      refine Finset.sum_le_sum fun j _ => ?_
      rw [norm_mul, Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_left (v.norm_coe_le_norm j) (abs_nonneg _)
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right ((h.choose_spec i).trans (le_abs_self _)) (norm_nonneg _)

/-- The image of a bounded vector under a matrix with finite rows. -/
def rowAction (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C)
    (v : α →ᵇ ℝ) : β →ᵇ ℝ :=
  mkOfBound ⟨fun i => ∑ j ∈ (a i).support, a i j * v j, continuous_of_discreteTopology⟩
    (|h.choose| * ‖v‖ + |h.choose| * ‖v‖) fun i k =>
    (dist_le_norm_add_norm _ _).trans
      (add_le_add (row_norm_bound a h v i) (row_norm_bound a h v k))

/-- A row-finite matrix with uniformly bounded absolute row sums, as an operator. -/
def rows (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C) :
    (α →ᵇ ℝ) →L[ℝ] (β →ᵇ ℝ) := by
  let T : (α →ᵇ ℝ) →ₗ[ℝ] (β →ᵇ ℝ) :=
    { toFun := rowAction a h
      map_add' := fun v w => by
        ext i
        change (∑ j ∈ (a i).support, a i j * (v j + w j)) =
          (∑ j ∈ (a i).support, a i j * v j) + ∑ j ∈ (a i).support, a i j * w j
        simp only [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => by
        ext i
        change (∑ j ∈ (a i).support, a i j * (c * v j)) =
          c * ∑ j ∈ (a i).support, a i j * v j
        simp only [Finset.mul_sum, mul_left_comm c] }
  exact T.mkContinuous |h.choose| fun v =>
    (BoundedContinuousFunction.norm_le (mul_nonneg (abs_nonneg _) (norm_nonneg _))).mpr
      (row_norm_bound a h v)

theorem rows_apply (v : α →ᵇ ℝ) (i : β) :
    rows a h v i = ∑ j ∈ (a i).support, a i j * v j := rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
