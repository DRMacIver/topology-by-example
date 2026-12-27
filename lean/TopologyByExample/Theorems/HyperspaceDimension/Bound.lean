/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Pullback
public import TopologyByExample.Theorems.HyperspaceDimension.Dimension
import TopologyByExample.Theorems.HyperspaceDimension.Nested
import TopologyByExample.Theorems.HyperspaceDimension.Descent
import Mathlib.Tactic.TypeStar

/-!
# Finite dimension of the hyperspace forces dimension at most one

The three-sheet construction admits a light projection with nested subcontinua
in its domain. A finite dimension bound on the hyperspace gives extension avoiding
zero upstairs. Descend this property through the sheets, then eliminate triple
intersections in finite open covers. Connectedness of the original space is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

/-- If the subcontinuum hyperspace of a compact metrizable space is finite dimensional,
then the space has covering dimension at most one. -/
theorem dimension {X : Type*} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    {n : ℕ} (h : CoveringDimLe (Hyperspace X) n) : CoveringDimLe X 1 := by
  let := metrizableSpaceMetric X
  exact (Fold.descent (avoidsZero_of_light Fold.nested h Fold.base Fold.light)).dimension

end TopologyByExample.HyperspaceDimension
