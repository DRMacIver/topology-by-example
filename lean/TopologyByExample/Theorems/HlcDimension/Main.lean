/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Dimension
public import TopologyByExample.Theorems.HlcDimension.SeparationTheorem
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.TypeStar

/-!
# The dimension of hereditarily locally connected spaces

The closed connected neighborhoods in a connected hereditarily locally
connected metrizable space admit countable separators. The dimension
criterion thus gives the upper bound of Levin and Tymchatyn for
separable metrizable spaces of this kind.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] [SeparableSpace X] [ConnectedSpace X]

/-- Every connected separable metrizable hereditarily locally connected
space has covering dimension at most one. -/
theorem Hereditary.dim_le_one (h : Hereditary X) : DimAtMostOneSpace X := by
  let _ := metrizableSpaceMetric X
  have := h.locallyConnected
  exact h.basis.dim_le_one

end TopologyByExample.HlcDimension
