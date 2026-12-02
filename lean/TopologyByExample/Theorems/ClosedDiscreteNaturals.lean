/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Maps.Basic

/-!
# Closed copies of the naturals from failure of countable compactness

A T1 space that is not countably compact has an infinite set without an
accumulation point. Every subset of that set is closed. Selecting a countably
infinite subset therefore gives a closed embedding of the discrete naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- Failure of countable compactness in a T1 space supplies a closed discrete
copy of the naturals. -/
theorem exists_isClosedEmbedding_nat_of_not_countablyCompact
    {X : Type*} [TopologicalSpace X] [T1Space X] (hX : ¬CountablyCompactSpace X) :
    ∃ f : ℕ → X, IsClosedEmbedding f := by
  classical
  have hex : ∃ S : Set X, S.Infinite ∧ ∀ x, ¬AccPt x (𝓟 S) := by
    by_contra! hn
    apply hX
    apply isCountablyCompact_univ_iff.1
    apply isCountablyCompact_iff_infinite_subset_has_accPt.2
    intro S _ hS
    obtain ⟨x, hx⟩ := hn S hS
    exact ⟨x, mem_univ x, hx⟩
  obtain ⟨S, hS, hno⟩ := hex
  let : Infinite S := hS.to_subtype
  let e : ℕ ↪ S := Infinite.natEmbedding S
  let f : ℕ → X := fun n ↦ (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hclosed (A : Set X) (hAS : A ⊆ S) : IsClosed A := by
    apply isClosed_iff_accPt.2
    intro x hx
    exact False.elim (hno x (hx.mono (principal_mono.2 hAS)))
  refine ⟨f, .of_continuous_injective_isClosedMap continuous_of_discreteTopology hf ?_⟩
  intro A _
  apply hclosed
  rintro _ ⟨n, _, rfl⟩
  exact (e n).property

end TopologyByExample
