/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Topology.Algebra.Module.Basic

/-!
# Dimension and separability of sums of normed spaces

The closed span of single-coordinate vectors is the whole sum for finite
exponents. Single-coordinate vectors remain linearly independent for the
supremum norm.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped ENNReal

namespace TopologyByExample.Banach

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
  {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- A countable sum with finite exponent of separable normed spaces
is separable. -/
theorem separableSpace_lp [Countable ι] [∀ i, SeparableSpace (E i)] (hp : p ≠ ⊤) :
    SeparableSpace (lp E p) := by
  classical
  let S := ⋃ i, range (lp.singleContinuousLinearMap ℝ E p i)
  have hs : IsSeparable S := isSeparable_iUnion.mpr fun i ↦
    isSeparable_range (lp.singleContinuousLinearMap ℝ E p i).continuous
  have hd : Dense (Submodule.span ℝ S : Set (lp E p)) := by
    intro x
    apply mem_closure_of_tendsto (lp.hasSum_single hp x)
    filter_upwards with s
    exact Submodule.sum_mem _ fun i _ ↦ Submodule.subset_span <|
      mem_iUnion.mpr ⟨i, x i, rfl⟩
  exact hd.isSeparable_iff.mp hs.span

/-- One nonzero vector in each coordinate gives a linearly independent
family in the sum, for all exponents from one through infinity. -/
theorem linearIndependent_lp_single [DecidableEq ι]
    (p : ℝ≥0∞) [Fact (1 ≤ p)] {v : ∀ i, E i} (hv : ∀ i, v i ≠ 0) :
    LinearIndependent ℝ (fun i ↦ lp.single (E := E) p i (v i)) := by
  refine linearIndependent_iff'.mpr fun s c h i hi ↦ ?_
  have he := congrArg (lp.evalₗ (𝕜 := ℝ) E p i) h
  rw [map_sum, Finset.sum_eq_single_of_mem i hi, map_smul, map_zero, lp.evalₗ_apply,
    lp.single_apply_self] at he
  · exact (smul_eq_zero.mp he).resolve_right (hv i)
  · intro j _ hj
    rw [map_smul, lp.evalₗ_apply, lp.single_apply_ne _ _ _ (Ne.symm hj), smul_zero]

/-- An infinite sum of nonzero real normed spaces has infinite dimension. -/
theorem infiniteDimensional_lp [Infinite ι] [∀ i, Nontrivial (E i)] :
    ¬ FiniteDimensional ℝ (lp E p) := by
  classical
  choose v hv using fun i ↦ exists_ne (0 : E i)
  intro h
  exact Module.Finite.not_linearIndependent_of_infinite _ (linearIndependent_lp_single p hv)

end TopologyByExample.Banach
