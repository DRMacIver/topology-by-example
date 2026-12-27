/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.SchurOperators
public import TopologyByExample.Theorems.Banach.Operators.Transpose
public import TopologyByExample.Theorems.Banach.Reflexivity.Lp
import TopologyByExample.Theorems.Banach.Sequence.Separable
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Finite dimensions and quotients in the Schur property

The dual Schur property passes to quotients. In particular all
reflexive quotients are finite dimensional, excluding every ℓᵖ
quotient on an infinite index set with 1 < p < ∞.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Filter Topology
open scoped lp ENNReal

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Every finite-dimensional real normed space is Schur. -/
theorem hasSchurProperty_of_finiteDimensional [FiniteDimensional ℝ E] : HasSchurProperty E := by
  intro x h
  have : FiniteDimensional ℝ (WeakSpace ℝ E) :=
    FiniteDimensional.of_injective (toWeakSpace ℝ E).symm.toLinearMap
      (toWeakSpace ℝ E).symm.injective
  have hc := (toWeakSpace ℝ E).symm.toLinearMap.continuous_of_finiteDimensional
  have ht : Tendsto (toWeakSpace ℝ E ∘ x) atTop (𝓝 (toWeakSpace ℝ E 0)) :=
    tendsto_toWeakSpace_iff.mpr fun f ↦ by rw [map_zero]; exact h f
  exact (hc.tendsto _).comp ht

/-- The dual Schur property passes to complemented subspaces even without completeness. -/
theorem HasSchurProperty.dual_of_leftInverse (h : HasSchurProperty (StrongDual ℝ E))
    {i : F →L[ℝ] E} {p : E →L[ℝ] F} (hp : LeftInverse p i) :
    HasSchurProperty (StrongDual ℝ F) :=
  h.of_isEmbedding (i := transpose p)
    ((leftInverse_transpose hp).isEmbedding (transpose i).continuous (transpose p).continuous)

/-- The dual of a Banach quotient of a space with Schur dual is Schur. -/
theorem HasSchurProperty.dual_of_surjective [CompleteSpace E] [CompleteSpace F]
    (h : HasSchurProperty (StrongDual ℝ E)) {q : E →L[ℝ] F} (hq : Surjective q) :
    HasSchurProperty (StrongDual ℝ F) :=
  h.of_isEmbedding (i := transpose q) (isClosedEmbedding_transpose_of_surjective hq).isEmbedding

/-- In the reflexive class, the Schur property is equivalent to finite dimension. -/
theorem IsReflexive.hasSchurProperty_iff (h : IsReflexive E) :
    HasSchurProperty E ↔ FiniteDimensional ℝ E :=
  ⟨fun hs ↦ hs.finiteDimensional h, fun _ ↦ hasSchurProperty_of_finiteDimensional⟩

/-- No quotient onto ℓᵖ for 1 < p < ∞ when the dual has the Schur property. -/
theorem HasSchurProperty.not_surjective_lp [CompleteSpace E]
    (h : HasSchurProperty (StrongDual ℝ E)) {I : Type*} [Infinite I]
    {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : 1 < p) (hp' : p < ∞)
    (q : E →L[ℝ] ℓ^p(I, ℝ)) : ¬ Surjective q :=
  fun hq ↦ infiniteDimensional_lp (h.finiteDimensional_of_quotient hq
    (isReflexive_lp I hp hp'))

end TopologyByExample.Banach
