/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteClosedPower
public import TopologyByExample.Spaces.WideDiscreteAlphabets
public import TopologyByExample.Theorems.CubeAndUpperPlane
public import TopologyByExample.Theorems.DiscreteCoverDimension

/-!
# Covering dimension of powers with a closed discrete alphabet

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal PolishSpaces

variable {I X : Type} [TopologicalSpace X]

theorem not_finite_dim [T1Space X] [SecondCountableTopology X]
    (hi : 𝔠 ≤ #I) (h : ¬CompactSpace X) : ¬FiniteDimensionalSpace (I → X) := by
  obtain ⟨g, hg⟩ := continuum hi h
  have : SeparableSpace NaturalsContinuumPower := separable mk_unitInterval.le
  exact fun _ ↦ not_finiteDimensional_of_separable_closedDiscreteContinuum
    NaturalsContinuumPower.closedDiscreteContinuum (finiteDimensionalSpace_of_isClosedEmbedding hg)

theorem not_countable_dim [Infinite I] (h : Nonempty (X ≃ₜ ℝ)) :
    ¬CountableDimensionalSpace (I → X) := by
  have he : IsEmbedding (fun x : I → unitInterval ↦ fun i ↦ (x i : ℝ)) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  exact fun _ ↦ cube_not_countableDimensional I
    (countableDimensionalSpace_of_isEmbedding ((change I h.some).symm.isEmbedding.comp he))

end TopologyByExample.WideDiscrete
