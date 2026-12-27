/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.ProductModel
public import TopologyByExample.Theorems.Banach.General.LevelProduct

/-!
# A Banach model of every real Fréchet space

A countable defining family of seminorms gives two cases. Either
all completions of the finite stages have finite dimension, or a
cofinal sequence has infinite dimension at each stage. In the second
case the ℓ² sum of these Banach spaces is already a model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open scoped lp

variable {X : Type u} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]

/-- Every infinite-dimensional real Fréchet space has an
infinite-dimensional Banach model in its own universe. -/
theorem infinite_banach_model (hi : ¬ FiniteDimensional ℝ X) :
    ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : NormedSpace ℝ E)
      (_ : CompleteSpace E), ¬ FiniteDimensional ℝ E ∧ Nonempty (X ≃ₜ E) := by
  rcases lines_or_banach_product hi with ⟨⟨e⟩⟩ | ⟨p, -, -, -, hj, ⟨e⟩⟩
  · have : SeparableSpace ℓ²(ℕ, ℝ) := separableSpace_lp (p := 2) (by norm_num)
    have h : ¬ FiniteDimensional ℝ ℓ²(ℕ, ℝ) := infiniteDimensional_lp
    exact ⟨ULift.{u} ℓ²(ℕ, ℝ), inferInstance, inferInstance, inferInstance,
      infiniteDimensional_ulift h, ⟨(e.toHomeomorph.trans (homeomorph_realPower h).some.symm).trans
        Homeomorph.ulift.symm⟩⟩
  have : ∀ i, Nontrivial (Level (p i)) := fun i ↦ Shrinking.nontrivial_of_infinite (hj i)
  obtain ⟨a⟩ := homeomorph_pi_lp (p := 2) hj (by norm_num)
  exact ⟨lp (fun n ↦ Level (p n)) 2, inferInstance, inferInstance, inferInstance,
    infiniteDimensional_lp, ⟨e.trans a⟩⟩

/-- Each real Fréchet space is homeomorphic to a real Banach space. -/
theorem frechet_banach_model (X : Type u) [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
    [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
    [IsCompletelyMetrizableSpace X] :
    ∃ (E : Type u) (_ : NormedAddCommGroup E) (_ : NormedSpace ℝ E)
      (_ : CompleteSpace E), Nonempty (X ≃ₜ E) := by
  by_cases hi : FiniteDimensional ℝ X
  · let e := (Module.finBasis ℝ X).equivFun.toContinuousLinearEquiv.toHomeomorph
    exact ⟨ULift.{u} (Fin (Module.finrank ℝ X) → ℝ), inferInstance, inferInstance,
      inferInstance, ⟨e.trans Homeomorph.ulift.symm⟩⟩
  obtain ⟨E, a, b, c, -, h⟩ := infinite_banach_model hi
  exact ⟨E, a, b, c, h⟩

end TopologyByExample.Banach
