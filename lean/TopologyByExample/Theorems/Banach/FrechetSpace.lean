/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Frechet.FiniteLevels
public import TopologyByExample.Theorems.Banach.Frechet.InfiniteLevel
public import TopologyByExample.Theorems.Banach.Extension
import TopologyByExample.Theorems.Banach.Frechet.Completeness

/-!
# The homeomorphism type of infinite-dimensional separable Fréchet spaces

A countable family of increasing seminorms realizes the space as a
closed subspace of the product of its Banach completions. If all levels
are finite-dimensional, linear coordinates suffice. Otherwise discard
the first few levels and use the theorem on near-homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Banach

open Frechet

/-- A complete Hausdorff separable real locally convex space with a
countable base at zero and infinite dimension is homeomorphic to ℝ^ℕ. -/
theorem frechet_homeomorph_realPower_of_complete {X : Type*} [AddCommGroup X] [Module ℝ X]
    [UniformSpace X] [IsUniformAddGroup X] [T2Space X] [ContinuousSMul ℝ X]
    [LocallyConvexSpace ℝ X] [CompleteSpace X] [FirstCountableTopology X] [SeparableSpace X]
    (hi : ¬ FiniteDimensional ℝ X) : Nonempty (X ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨p, hc, hm, hb⟩ := exists_seminorms X
  by_cases hf : ∀ n, FiniteDimensional ℝ (Level (p n))
  · exact ⟨(equiv_lines_of_finite_levels hi hc hb hf).some.toHomeomorph⟩
  obtain ⟨k, hk⟩ := not_forall.mp hf
  exact homeomorph_of_infinite_level hc hm hb hk

variable {X Y : Type*} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X] [SeparableSpace X]
  [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]
  [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y] [IsCompletelyMetrizableSpace Y]
  [SeparableSpace Y]

/-- The Anderson–Kadec theorem for separable infinite-dimensional Fréchet spaces.
Only topological complete metrizability is needed. -/
theorem frechet_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ X) :
    Nonempty (X ≃ₜ (ℕ → ℝ)) := by
  let := IsTopologicalAddGroup.rightUniformSpace X
  have : IsUniformAddGroup X := isUniformAddGroup_of_addCommGroup
  have : CompleteSpace X := completeSpace_of_completelyMetrizable X
  exact frechet_homeomorph_realPower_of_complete hi

/-- Any two infinite-dimensional separable real Fréchet spaces are homeomorphic. -/
theorem frechet_andersonKadec (hi : ¬ FiniteDimensional ℝ X) (hj : ¬ FiniteDimensional ℝ Y) :
    Nonempty (X ≃ₜ Y) :=
  ⟨(frechet_homeomorph_realPower hi).some.trans (frechet_homeomorph_realPower hj).some.symm⟩

/-- The homeomorphism can be prescribed on any compact subspace. -/
theorem frechet_extending (hi : ¬ FiniteDimensional ℝ X) (hj : ¬ FiniteDimensional ℝ Y)
    {A : Set X} {B : Set Y} (ha : IsCompact A) (u : A ≃ₜ B) :
    ∃ H : X ≃ₜ Y, ∀ x : A, H x = u x :=
  extend_compact_realPower (frechet_homeomorph_realPower hi).some
    (frechet_homeomorph_realPower hj).some ha u

end TopologyByExample.Banach
