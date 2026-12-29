/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Bases
public import TopologyByExample.Theorems.PreconnectedSingletons
import Mathlib.Basic.Denumerable
import Mathlib.Tactic.TypeStar

/-!
# Injective sequences with dense range

In an infinite separable space we can enlarge a countable dense set by the
range of any injection from the natural numbers. Enumerating the union gives
a dense sequence without repetitions. No separation axiom is needed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
The generalization to infinite spaces was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample

/-- Every infinite separable space has an injective sequence with dense range. -/
theorem exists_injective_denseRange_of_infinite (K : Type*) [TopologicalSpace K]
    [SeparableSpace K] [Infinite K] :
    ∃ d : ℕ → K, Injective d ∧ DenseRange d := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense K
  let f := Infinite.natEmbedding K
  let T := S ∪ range f
  have : Countable T := (hSc.union (countable_range f)).to_subtype
  have : Infinite T := ((infinite_range_of_injective f.injective).mono
    (show range f ⊆ T from subset_union_right)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ T) := nonempty_equiv_of_countable
  refine ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective, ?_⟩
  change Dense (range (Subtype.val ∘ e))
  rw [e.surjective.range_comp, Subtype.range_coe]
  exact hSd.mono subset_union_left

/-- A nontrivial preconnected separable T₁ space has an injective dense sequence. -/
theorem exists_injective_denseRange (K : Type*) [TopologicalSpace K] [T1Space K]
    [SeparableSpace K] [PreconnectedSpace K] [Nontrivial K] :
    ∃ d : ℕ → K, Injective d ∧ DenseRange d := by
  have : Infinite K := PreconnectedSpace.infinite
  exact exists_injective_denseRange_of_infinite K

/-- A separable metrizable space is second countable. -/
theorem secondCountableTopology_of_metrizable (X : Type*) [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] : SecondCountableTopology X := by
  let := metrizableSpaceMetric X
  infer_instance

end TopologyByExample
