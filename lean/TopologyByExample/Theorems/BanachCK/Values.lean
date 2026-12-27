/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Based
public import TopologyByExample.Theorems.BanachCK.TensorElementary
import TopologyByExample.Theorems.BanachCK.LocalAtoms

/-!
# Splitting off the value space in C₀

On a locally compact Hausdorff space each point admits a unit-norm
scalar function vanishing at infinity and taking value one there.
Multiplication by this function gives an isometric linear section
of vector evaluation at that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X E : Type*} [TopologicalSpace X] [T2Space X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Evaluation of a vector-valued function at a point. -/
def evalCLM (x : X) : C₀(X, E) →L[ℝ] E :=
  (ContinuousMap.evalCLM ℝ (x : OnePoint X)).comp zeroExtension.toContinuousLinearMap

/-- Evaluation recovers the value at the given point. -/
@[simp]
theorem evalCLM_apply (x : X) (f : C₀(X, E)) : evalCLM x f = f x := rfl

variable [WeaklyLocallyCompactSpace X]

/-- A norm-one function taking value one at the specified point. -/
theorem exists_norm_one_apply_one (x : X) : ∃ f : C₀(X, ℝ), ‖f‖ = 1 ∧ f x = 1 := by
  obtain ⟨g, h₀, h₁, hb⟩ := exists_cutoff
    (isOpen_compl_singleton (x := (∞ : OnePoint X))) (isCompact_singleton (x := (x : OnePoint X)))
    (singleton_subset_iff.mpr (by simp))
  have hz : g ∞ = 0 := h₀ _ (by simp)
  let f := based (𝕜 := ℝ) g
  have he (y : X) : f y = g y := by simp [f, hz]
  have hx : f x = 1 := (he x).trans (h₁ _ (mem_singleton _))
  refine ⟨f, le_antisymm ((norm_le zero_le_one).mpr fun y ↦ ?_) ?_, hx⟩
  · rw [he, Real.norm_eq_abs, abs_of_nonneg (hb y).1]
    exact (hb y).2
  simpa [hx] using norm_apply_le f x

/-- An isometric section to evaluation, with no completeness assumption. -/
theorem exists_eval_section (x : X) :
    ∃ i : E →ₗᵢ[ℝ] C₀(X, E), LeftInverse (evalCLM x) i := by
  obtain ⟨f, hf, hx⟩ := exists_norm_one_apply_one x
  refine ⟨{
    toFun := elementary f
    map_add' := fun u v ↦ ZeroAtInftyContinuousMap.ext fun y ↦ smul_add (f y) u v
    map_smul' := fun r v ↦ ZeroAtInftyContinuousMap.ext fun y ↦ smul_comm (f y) r v
    norm_map' := fun v ↦ (norm_elementary f v).trans (by rw [hf, one_mul]) }, fun v ↦ ?_⟩
  change f x • v = v
  rw [hx, one_smul]

/-- Evaluation is a quotient map with a bounded linear right inverse. -/
theorem surjective_evalCLM (x : X) : Surjective (evalCLM (E := E) x) := by
  obtain ⟨_, hi⟩ := exists_eval_section (E := E) x
  exact hi.surjective

/-- The value space is complemented for every nonempty domain. -/
theorem hasComplementedEmbedding_values [Nonempty X] :
    HasComplementedEmbedding ℝ E C₀(X, E) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i, hi⟩ := exists_eval_section (E := E) x
  exact ⟨⟨i.toContinuousLinearMap, evalCLM x, ContinuousLinearMap.ext hi⟩⟩

end TopologyByExample.BanachCK.C0
