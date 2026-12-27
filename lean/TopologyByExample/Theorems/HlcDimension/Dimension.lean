/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Levels
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# A countable separation criterion for covering dimension one

Combine the small inductive dimension estimate with the finite-cover
criterion for second-countable metric spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [SecondCountableTopology X]
  {𝓑 : Set (Set X)}

/-- A second-countable metrizable space with countable separators between
disjoint basic closed neighborhoods has covering dimension at most one. -/
theorem SeparatorBasis.dim_le_one (h : SeparatorBasis 𝓑) : DimAtMostOneSpace X := by
  let _ := metrizableSpaceMetric X
  have := h.ind_le_one
  exact PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one

end TopologyByExample.HlcDimension
