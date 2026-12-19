/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Bases
import Mathlib.Basic.Denumerable
import Mathlib.Tactic.TypeStar

/-!
# Injective sequences with dense range

A preconnected `T₁` space with at least two points has no open singleton
(`not_isOpen_singleton_of_preconnected`), so a countable dense subset of such a space is
infinite, and enumerating it gives an injective sequence with dense range
(`exists_injective_denseRange`). A separable metrizable space is second countable
(`secondCountableTopology_of_metrizable`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample

/-- In a preconnected `T₁` space with at least two points no singleton is open. -/
theorem not_isOpen_singleton_of_preconnected {X : Type*} [TopologicalSpace X] [T1Space X]
    [PreconnectedSpace X] [Nontrivial X] (x : X) : ¬IsOpen ({x} : Set X) := fun ho ↦ by
  rcases isClopen_iff.1 ⟨isClosed_singleton, ho⟩ with h | h
  · exact (singleton_nonempty x).ne_empty h
  · obtain ⟨y, hy⟩ := exists_ne x
    exact hy (by simpa [← h] using mem_univ y)

/-- A preconnected `T₁` separable space with at least two points has an injective sequence
with dense range: a countable dense set is infinite, since a finite dense set is everything and
a finite `T₁` space is discrete. -/
theorem exists_injective_denseRange (K : Type*) [TopologicalSpace K] [T1Space K]
    [SeparableSpace K] [PreconnectedSpace K] [Nontrivial K] :
    ∃ d : ℕ → K, Injective d ∧ DenseRange d := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense K
  have hSi : S.Infinite := by
    intro hfin
    have hS : S = univ := by rw [← hSd.closure_eq, hfin.isClosed.closure_eq]
    obtain ⟨x, -, -⟩ := exists_pair_ne K
    apply not_isOpen_singleton_of_preconnected x
    rw [← compl_compl ({x} : Set K)]
    exact (hfin.subset (by simp [hS])).isClosed.isOpen_compl
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSi.to_subtype
  let := Encodable.ofCountable S
  let := Denumerable.ofEncodableOfInfinite S
  refine ⟨fun n ↦ ((Denumerable.eqv S).symm n : K),
    Subtype.val_injective.comp (Denumerable.eqv S).symm.injective, ?_⟩
  change Dense (range (Subtype.val ∘ (Denumerable.eqv S).symm))
  rwa [(Denumerable.eqv S).symm.surjective.range_comp, Subtype.range_coe]

/-- A separable metrizable space is second countable. -/
theorem secondCountableTopology_of_metrizable (X : Type*) [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] : SecondCountableTopology X := by
  let := metrizableSpaceMetric X
  infer_instance

end TopologyByExample
