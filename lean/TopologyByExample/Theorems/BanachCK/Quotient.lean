/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SequenceQuotient
public import TopologyByExample.Theorems.BanachCK.CubeQuotient
import TopologyByExample.Theorems.BanachCK.TensorDense
import TopologyByExample.Operators.OnePoint

/-!
# Quotients of spaces of vector-valued continuous functions

On an infinite locally compact Hausdorff space, the functions vanishing
at infinity with values in a nonzero real normed space map continuously
and linearly onto at least one of c₀ and ℓ². The scattered case gives
a split quotient onto c₀. The nonscattered case gives ℓ².

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped lp ZeroAtInfty

namespace TopologyByExample.BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]
  {X : Type*} [TopologicalSpace X]

/-- The scalar functions form a complemented subspace by pointwise
composition with a nonzero scalar functional. -/
theorem C0.hasComplementedEmbedding_scalar :
    HasComplementedEmbedding ℝ C₀(X, ℝ) C₀(X, E) := by
  obtain ⟨v, u, -, -, h⟩ := C0.exists_scalar_copy E
  refine ⟨⟨C0.elementaryCLM v, C0.postcompose u, ContinuousLinearMap.ext fun f ↦ ?_⟩⟩
  change C0.postcompose u (C0.elementary f v) = f
  rw [C0.postcompose_elementary, h, one_smul]

variable [T2Space X] [WeaklyLocallyCompactSpace X]

/-- On nonscattered locally compact Hausdorff spaces there is an ℓ² quotient.
The coefficient space need not be complete. -/
theorem C0.exists_l2_quotient_of_not_scattered (h : ¬ ScatteredSpace X) :
    ∃ q : C₀(X, E) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q := by
  obtain ⟨q, hq, h1, -⟩ := BanachCK.exists_l2_quotient_of_not_scattered
    (K := OnePoint X) (mt scatteredSpace_onePoint_iff.mp h)
  have hc (a : ℝ) : q (ContinuousMap.const _ a) = 0 := by
    have ha : ContinuousMap.const (OnePoint X) a = a • (1 : C(OnePoint X, ℝ)) :=
      ContinuousMap.ext fun _ ↦ (mul_one a).symm
    rw [ha, map_smul, h1, smul_zero]
  obtain ⟨c⟩ := C0.hasComplementedEmbedding_scalar (X := X) E
  exact ⟨(q.comp C0.zeroExtension.toContinuousLinearMap).comp c.proj,
    (C0.surjective_comp_zeroExtension hq hc).comp
      (show Surjective c.proj from fun f ↦ ⟨_, c.proj_embed f⟩)⟩

/-- A split scalar c₀ quotient in the scattered case. -/
theorem C0.hasComplementedEmbedding_c0_of_scattered [Infinite X] [ScatteredSpace X] :
    HasComplementedEmbedding ℝ C₀(ℕ, ℝ) C₀(X, E) := by
  have : Infinite (OnePoint X) := Infinite.of_injective _ OnePoint.coe_injective
  exact (C0.hasComplementedEmbedding_c0_of_sequence ℝ
    CompactHausdorff.hasNontrivialConvergentSequence_of_infinite_scattered).trans
      (C0.hasComplementedEmbedding_scalar E)

variable (X) [Infinite X]

/-- The functions vanishing at infinity on an infinite locally compact
Hausdorff space always admit either a c₀ quotient or an ℓ² quotient. -/
theorem C0.exists_c0_or_l2_quotient :
    (∃ q : C₀(X, E) →L[ℝ] C₀(ℕ, ℝ), Surjective q) ∨
      ∃ q : C₀(X, E) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q := by
  by_cases h : ScatteredSpace X
  · obtain ⟨c⟩ := C0.hasComplementedEmbedding_c0_of_scattered (X := X) E
    exact Or.inl ⟨c.proj, fun f ↦ ⟨_, c.proj_embed f⟩⟩
  exact Or.inr (C0.exists_l2_quotient_of_not_scattered E h)

omit [WeaklyLocallyCompactSpace X] in
/-- The corresponding quotient alternative for continuous functions on
an infinite compact Hausdorff space. -/
theorem exists_c0_or_l2_quotient [CompactSpace X] :
    (∃ q : C(X, E) →L[ℝ] C₀(ℕ, ℝ), Surjective q) ∨
      ∃ q : C(X, E) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q := by
  let e := vectorCompactEquivZeroAtInfty (K := X) E
  rcases C0.exists_c0_or_l2_quotient E X with ⟨q, hq⟩ | ⟨q, hq⟩
  · exact Or.inl ⟨q.comp e.toLinearIsometry.toContinuousLinearMap, hq.comp e.surjective⟩
  exact Or.inr ⟨q.comp e.toLinearIsometry.toContinuousLinearMap, hq.comp e.surjective⟩

end TopologyByExample.BanachCK
