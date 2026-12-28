/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Resolved.RswCoding
import TopologyByExample.OpenProblems.Resolved.SeparatedTranslations
import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# A totally separated Polish CDH group of strong infinite dimension

An integer-separated Polish group has a countable dispersion set
(the empty set suffices), and it is countable dense homogeneous by
patching translations on open cosets. Applying this to the group
constructed from the Rubin–Schori–Walsh–Pol space resolves both
dimension questions.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CodedGroups

open PolishSpaces FrontierMined

/-- An infinite-dimensional Polish CDH space with a countable dispersion set. -/
theorem op5509 :
    PolishSpacesRowMUA3x158HasCountableDispersionSetAndCountableDenseHomogeneH675AE5 := by
  obtain ⟨H, h⟩ := exists_strong_group
  have := IsUniformAddGroup.uniformity_countably_generated (α := H.G)
  let := UniformSpace.metricSpace H.G
  have := H.separated
  refine ⟨H.G, inferInstance, inferInstance, H.cdh, ?_,
    totallyDisconnected_hasCountableDispersionSet, inferInstance⟩
  intro hf
  have : CountableDimensionalSpace H.G :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact h countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The same example has covering dimension greater than one. -/
theorem op5486 :
    PolishSpacesRowMUA3x135HasCountableDispersionSetAndCountableDenseHomogeneHD91CF7 := by
  obtain ⟨X, t, hm, hd, hf, hc, hs⟩ := op5509
  exact ⟨X, t, hm, hd, fun _ ↦ hf dimAtMostOne_finiteDimensional, hc, hs⟩

end TopologyByExample.OpenProblems.Resolved.CodedGroups
