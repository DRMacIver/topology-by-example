/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpGamma

/-!
# Continuous functions on a sum

Restriction to the two summands is a homeomorphism for pointwise convergence. Thus the
Gerlits–Nagy property of a sum tests the Fréchet–Urysohn property of a product of two
real function spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous map on a sum amounts to a continuous map on each summand. -/
def sumHomeomorph : PointwiseFunctionSpace (X ⊕ Y) Z ≃ₜ
    PointwiseFunctionSpace X Z × PointwiseFunctionSpace Y Z where
  toFun f :=
    (⟨⟨f.toFun ∘ Sum.inl, f.toContinuousMap.continuous.comp continuous_inl⟩⟩,
     ⟨⟨f.toFun ∘ Sum.inr, f.toContinuousMap.continuous.comp continuous_inr⟩⟩)
  invFun p := ⟨⟨Sum.elim p.1.toFun p.2.toFun,
    continuous_sum_dom.mpr ⟨p.1.toContinuousMap.continuous, p.2.toContinuousMap.continuous⟩⟩⟩
  left_inv f := isEmbedding_toFun.injective (funext fun x ↦ by cases x <;> rfl)
  right_inv _ := rfl
  continuous_toFun := Continuous.prodMk
    (continuous_induced_rng.mpr (continuous_pi fun x ↦ continuous_eval (Sum.inl x)))
    (continuous_induced_rng.mpr (continuous_pi fun y ↦ continuous_eval (Sum.inr y)))
  continuous_invFun := by
    refine continuous_induced_rng.mpr (continuous_pi ?_)
    rintro (x | y)
    · exact (continuous_eval x).comp continuous_fst
    · exact (continuous_eval y).comp continuous_snd

open SelectionPrinciples

/-- The Gerlits–Nagy criterion for a product of two real pointwise function spaces. -/
theorem frechet_prod_iff_gerlitsNagy_sum [T35Space X] [T35Space Y] :
    FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ × PointwiseFunctionSpace Y ℝ) ↔
      GerlitsNagy (X ⊕ Y) := by
  rw [← frechet_iff_gerlitsNagy]
  constructor
  · intro h
    exact sumHomeomorph.isInducing.frechetUrysohnSpace
  · intro h
    exact sumHomeomorph.symm.isInducing.frechetUrysohnSpace

end TopologyByExample.PointwiseFunctionSpace
