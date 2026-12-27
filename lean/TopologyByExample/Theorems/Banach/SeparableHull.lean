/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Dimension
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Separable subspaces of infinite-dimensional spaces

Adding countably many vectors to a separable set before taking closed
linear span ensures infinite dimension without losing separability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Module

namespace TopologyByExample.Banach

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- A countable set of directions that forces any subspace containing it
to be infinite-dimensional. -/
theorem exists_countable_infiniteDimensional (hi : ¬ FiniteDimensional ℝ E) :
    ∃ D : Set E, D.Countable ∧
      ∀ S : Submodule ℝ E, D ⊆ S → ¬ FiniteDimensional ℝ S := by
  let b := Basis.ofVectorSpace ℝ E
  have : Infinite (Basis.ofVectorSpaceIndex ℝ E) :=
    ⟨fun _ ↦ hi b.finiteDimensional_of_finite⟩
  let i := Infinite.natEmbedding (Basis.ofVectorSpaceIndex ℝ E)
  refine ⟨range (b ∘ i), countable_range _, fun S hs hfin ↦ ?_⟩
  let v (n : ℕ) : S := ⟨b (i n), hs (mem_range_self n)⟩
  have hv : LinearIndependent ℝ v :=
    LinearIndependent.of_comp S.subtype (b.linearIndependent.comp i i.injective)
  exact Module.Finite.not_linearIndependent_of_infinite v hv

variable [TopologicalSpace E] [PseudoMetrizableSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]

/-- In an pseudometrizable infinite-dimensional vector space a
separable set is contained in a closed, separable infinite-dimensional
linear subspace. -/
theorem exists_separable_closed_subspace (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (ha : IsSeparable A) :
    ∃ S : Submodule ℝ E, IsClosed (S : Set E) ∧ SeparableSpace S ∧
      A ⊆ S ∧ ¬ FiniteDimensional ℝ S := by
  obtain ⟨D, hd, hD⟩ := exists_countable_infiniteDimensional hi
  let S := (Submodule.span ℝ (A ∪ D)).topologicalClosure
  have hs : A ∪ D ⊆ S := fun _ hx ↦
    (Submodule.span ℝ (A ∪ D)).le_topologicalClosure (Submodule.subset_span hx)
  exact ⟨S, Submodule.isClosed_topologicalClosure _,
    ((ha.union hd.isSeparable).span (R := ℝ)).closure.separableSpace,
    subset_union_left.trans hs, hD S (subset_union_right.trans hs)⟩

end TopologyByExample.Banach
