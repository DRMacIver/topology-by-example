/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceLines
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Countable dimension in escaping extensions

The two additional pieces of the extension are discrete subspaces.
They add only two sets to a cover by zero-dimensional subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology PolishSpaces

namespace Data

open Space

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem integer_discrete : IsDiscrete (range (added (M := M))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  exact ⟨_, M.singleton_open n, inter_eq_self_of_subset_left
    (singleton_subset_iff.mpr (mem_range_self _))⟩

theorem discrete_limits : IsDiscrete (range (limit (M := M))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨_, M.tail_open a 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨limit_tail.mpr rfl, mem_range_self _⟩)⟩
  rintro _ ⟨hp, b, rfl⟩
  exact congrArg limit (limit_tail.mp hp)

theorem dimension_iff :
    CountableDimensionalSpace M.Space ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ countableDimensionalSpace_of_isEmbedding M.embedding.isEmbedding, ?_⟩
  intro h
  obtain ⟨Z, hz, ho⟩ := h.out
  let A : ℕ → Set M.Space
    | 0 => range added
    | 1 => range limit
    | n + 2 => old '' Z n
  refine ⟨A, eq_univ_of_forall fun p ↦ mem_iUnion.mpr ?_, fun n ↦ ?_⟩
  · cases p with
    | added n => exact ⟨0, mem_range_self _⟩
    | limit a => exact ⟨1, mem_range_self _⟩
    | old x =>
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hz.symm ▸ mem_univ x : x ∈ ⋃ n, Z n)
      exact ⟨n + 2, x, hn, rfl⟩
  match n with
  | 0 =>
    have : DiscreteTopology (A 0) := isDiscrete_iff_discreteTopology.mp M.integer_discrete
    exact inferInstanceAs (ZeroDimensionalSpace (A 0))
  | 1 =>
    have : DiscreteTopology (A 1) := isDiscrete_iff_discreteTopology.mp M.discrete_limits
    exact inferInstanceAs (ZeroDimensionalSpace (A 1))
  | n + 2 =>
    exact (Homeomorph.zeroDimensionalSpace_iff
      (M.embedding.isEmbedding.homeomorphImage _)).mp (ho n)

end Data

theorem real_dimension : CountableDimensionalSpace ℝ := by
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  exact embeddableInRealLine_countableDimensional

theorem lines_dimension : CountableDimensionalSpace Lines := by
  have : CountableDimensionalSpace Labels := zeroDimensional_countableDimensional
  have := real_dimension
  exact prod_countableDimensional

end TopologyByExample.EscapingTraces
