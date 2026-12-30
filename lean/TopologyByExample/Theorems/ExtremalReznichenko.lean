/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointBlocks
public import TopologyByExample.Theorems.DenseSets

/-!
# Reznichenko F-spaces with dense isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] [FSpace X]

/-- A Reznichenko F-space with dense isolated points is discrete. -/
theorem discrete (h : ReznichenkoSpace X) (hd : DenseIsolatedPoints X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  exact closure_minimal (s := {x : X | IsOpen ({x} : Set X)}) Subset.rfl
    (h.closed_of_isolated fun _ ha ↦ ha) (hd x)

end

end TopologyByExample.ExtremalFan
