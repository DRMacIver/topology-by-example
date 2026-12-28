/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchExamples

/-!
# A separable regular-diagonal counterexample

The sample closure over the countable connected upper lattice has
a square of countable extent but no coarser metrizable topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter TopologicalSpace

/-- The closed sample over the upper lattice. -/
abbrev upperSample := sampled RoyLattice.Upper

/-- One separable, first countable and locally compact example
for both questions about a regular Gδ diagonal. -/
theorem counterexample :
    T35Space upperSample.Space ∧ FirstCountableTopology upperSample.Space ∧
      LocallyCompactSpace upperSample.Space ∧ SeparableSpace upperSample.Space ∧
      (∀ A : Set upperSample.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A)) ∧
      (∀ A : Set (upperSample.Space × upperSample.Space), ¬A.Countable → ∃ x, AccPt x (𝓟 A)) ∧
      (∃ U : ℕ → Set (upperSample.Space × upperSample.Space),
        (∀ n, IsOpen (U n) ∧ diagonal upperSample.Space ⊆ U n) ∧
        (⋂ n, closure (U n)) = diagonal upperSample.Space) ∧
      ¬SubmetrizableSpace upperSample.Space := by
  have := upperSample.clopen_basis
  have hr : upperSample.system.Rich := scheduled_rich _
  exact ⟨inferInstance, inferInstance, upperSample.locally_compact,
    upperSample.separable (sampled_sample _), upperSample.extent hr, upperSample.square hr,
    upperSample.regular, fun h ↦ upper_nonsubmetrizable ((upperSample.submetrizable_iff hr).mp h)⟩

end TopologyByExample.FibrePatches
