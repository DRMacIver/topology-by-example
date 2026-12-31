/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Models
public import TopologyByExample.Theorems.BoundaryGerms.Corners
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# A two-dimensional local half-space model everywhere

Both interval factors contribute a one-dimensional half-space
chart. Combining these charts takes care of all four corners.
The local homeomorphism gives the same model at either copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval
open LocalModels

private theorem interval_model (x : I) : ModelAt true x 1 :=
  (interval.out x).change
    (_root_.Homeomorph.uniqueProd (Fin 0 → ℝ) (Ici (0 : ℝ))).symm

theorem surface (z : Square) : ModelAt true z 2 := by
  apply (square.model z _ _).mpr
  exact product (interval_model _) (interval_model _)

theorem fixed : Fixed true Square := ⟨2, surface⟩

end TopologyByExample.BoundaryGerms
