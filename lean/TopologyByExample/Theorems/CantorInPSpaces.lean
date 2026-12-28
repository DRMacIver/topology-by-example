/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.PSpaces

/-!
# P-spaces and Cantor sets

Any metrizable subspace of a P-space is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.ContainsCantorSet

/-- Cantor space is a first countable T₁ space with no isolated points. -/
public theorem not_pSpace {X : Type*} [TopologicalSpace X] (h : ContainsCantorSet X) :
    ¬ PSpace X := by
  obtain ⟨f, hf⟩ := h
  intro _
  have := PSpace.of_isInducing hf.isInducing
  have : DiscreteTopology (ℕ → Bool) := PSpace.discreteTopology
  exact not_scattered_cantor inferInstance

end TopologyByExample.ContainsCantorSet
