/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FiniteDimension
public import TopologyByExample.Theorems.Banach.FrechetSpace

/-!
# Homeomorphism classification of separable real Fréchet and Banach spaces

The infinite-dimensional case of Anderson–Kadec combines with invariance
of finite dimension to give a complete criterion, including the zero space
and all finite-dimensional cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Module

namespace TopologyByExample.Banach

section

variable {X Y : Type*} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [AddCommGroup Y] [Module ℝ Y]
  [TopologicalSpace Y] [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y]

/-- The finite dimension, when present, is topologically determined. -/
theorem dimensions_of_homeomorph [T2Space X] [T2Space Y] (e : X ≃ₜ Y) :
    (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Y ∧ finrank ℝ X = finrank ℝ Y) ∨
      (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Y) := by
  by_cases hf : FiniteDimensional ℝ Y
  · obtain ⟨h, he⟩ := nonempty_homeomorph_iff_of_finiteDimensional.mp ⟨e⟩
    exact Or.inl ⟨h, hf, he⟩
  exact Or.inr ⟨fun _ ↦ hf (finiteDimensional_of_continuous_injective e.symm.continuous
    e.symm.injective).1, hf⟩

variable [LocallyConvexSpace ℝ X] [IsCompletelyMetrizableSpace X] [SeparableSpace X]
  [LocallyConvexSpace ℝ Y] [IsCompletelyMetrizableSpace Y] [SeparableSpace Y]

/-- Two separable real Fréchet spaces are homeomorphic exactly if they have
the same finite dimension or both have infinite dimension. -/
theorem frechet_homeomorph_iff :
    Nonempty (X ≃ₜ Y) ↔
      (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Y ∧ finrank ℝ X = finrank ℝ Y) ∨
        (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Y) := by
  refine ⟨fun ⟨e⟩ ↦ dimensions_of_homeomorph e, ?_⟩
  rintro (⟨hx, hy, he⟩ | ⟨hx, hy⟩)
  · exact nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨hx, he⟩
  exact frechet_andersonKadec hx hy

end

/-- Homeomorphism classification of all separable real Banach spaces. -/
theorem homeomorph_iff {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [SeparableSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [CompleteSpace F] [SeparableSpace F] :
    Nonempty (E ≃ₜ F) ↔
      (FiniteDimensional ℝ E ∧ FiniteDimensional ℝ F ∧ finrank ℝ E = finrank ℝ F) ∨
        (¬ FiniteDimensional ℝ E ∧ ¬ FiniteDimensional ℝ F) :=
  frechet_homeomorph_iff

end TopologyByExample.Banach
