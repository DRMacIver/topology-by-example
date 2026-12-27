/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Coordinates
public import TopologyByExample.Theorems.Banach.Sequence.Cubes
public import TopologyByExample.Theorems.Banach.BasicGroups
public import TopologyByExample.Theorems.Banach.BasicPowers

/-!
# Powers of separable Fréchet spaces

The products in this file carry the product topology. Infinite Cartesian
powers of nonzero separable Fréchet spaces depend only on the cardinal of
the index set. For infinite-dimensional spaces, a product with any
separable Fréchet space can be absorbed, as can a nonzero countable number
of copies of the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

section Frechet

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [LocallyConvexSpace ℝ E]
  [SeparableSpace E] [IsCompletelyMetrizableSpace E]
  [AddCommGroup F] [Module ℝ F] [TopologicalSpace F]
  [IsTopologicalAddGroup F] [ContinuousSMul ℝ F] [LocallyConvexSpace ℝ F]
  [SeparableSpace F] [IsCompletelyMetrizableSpace F]

/-- A separable infinite-dimensional Fréchet space absorbs every separable
Fréchet space as a Cartesian factor. -/
theorem homeomorph_prod (hi : ¬ FiniteDimensional ℝ E) :
    Nonempty ((E × F) ≃ₜ E) :=
  frechet_andersonKadec (fun _ ↦ hi (FiniteDimensional.of_injective (LinearMap.inl ℝ E F)
    (fun _ _ he ↦ congrArg Prod.fst he))) hi

/-- Every infinite-dimensional separable Fréchet space is homeomorphic to
its square. -/
theorem homeomorph_square (hi : ¬ FiniteDimensional ℝ E) : Nonempty ((E × E) ≃ₜ E) :=
  homeomorph_prod hi

/-- Finite and countably infinite powers of a separable infinite-dimensional
Fréchet space are homeomorphic to the space itself, including the cube. -/
theorem homeomorph_power (hi : ¬ FiniteDimensional ℝ E) (ι : Type*) [Countable ι] [Nonempty ι] :
    Nonempty ((ι → E) ≃ₜ E) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨e⟩ := homeomorph_realPower_pi (E := fun _ : ι ↦ E) (.inl ⟨i, hi⟩)
  exact ⟨e.trans (frechet_homeomorph_realPower hi).some.symm⟩

/-- Any infinite power of a nonzero separable Fréchet space is homeomorphic
to the same power of the line. This includes finite-dimensional factors. -/
theorem homeomorph_infinitePower (E : Type*) [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]
    [LocallyConvexSpace ℝ E] [SeparableSpace E] [IsCompletelyMetrizableSpace E]
    [Nontrivial E] (ι : Type*) [Infinite ι] : Nonempty ((ι → E) ≃ₜ (ι → ℝ)) :=
  homeomorph_realPower_infinite_pi (fun _ : ι ↦ E)

/-- The same infinite power gives homeomorphic products even when the two
nonzero separable Fréchet spaces have different finite dimensions. -/
theorem homeomorph_infinitePowers [Nontrivial E] [Nontrivial F] (ι : Type*) [Infinite ι] :
    Nonempty ((ι → E) ≃ₜ (ι → F)) := by
  obtain ⟨e⟩ := homeomorph_infinitePower E ι
  obtain ⟨f⟩ := homeomorph_infinitePower F ι
  exact ⟨e.trans f.symm⟩

end Frechet

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E] [CompleteSpace E]

/-- Every Cartesian power of a separable infinite-dimensional Banach
space is basically homogeneous, with no cardinality bound on the power. -/
theorem basicallyHomogeneous_power (hi : ¬ FiniteDimensional ℝ E) (ι : Type*) :
    BasicallyHomogeneous (ι → E) :=
  (BasicallyHomogeneous.of_seminormed ℝ E).power (homeomorph_square hi).some.symm ι

end TopologyByExample.Banach
